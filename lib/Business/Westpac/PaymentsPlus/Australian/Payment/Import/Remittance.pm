package Business::Westpac::PaymentsPlus::Australian::Payment::Import::Remittance;

use feature qw/ signatures /;

use Moose;
use Types::Standard qw/ Enum /;
with 'Business::Westpac::Role::CSV';
no warnings qw/ experimental::signatures /;

use Carp qw/ croak /;
use Business::Westpac::Types qw/
    add_max_string_attribute
/;

sub record_type { 'R' }

has 'remittance_delivery_type' => (
    is  => 'ro',
    isa => Enum[ qw/
        POST
        POST_RETURN
        POST_OS
        POST_MULTI
        FAX
        EMAIL
        NONE
    / ],
    required => 1,
);

has 'remittance_layout_code' => (
    is       => 'ro',
    isa      => 'PositiveInt',
    required => 0,
);

foreach my $str_attr (
    'PayeeName[35]',
    'AddresseeName[35]',
    ( map { "Street_" . $_ . "[35]" } 1 .. 3 ),
    'City[40]',
    'State[3]',
    'PostCode[9]',
    'Country[2]',
    'Fax[15]',
    'Email[128]',
    'ReturnToAddressIdentifier[1]',
) {
    __PACKAGE__->add_max_string_attribute(
        $str_attr,
        is       => 'ro',
        required => 0,
    );
}

# Pass through data appears on a distinct "Remittance Pass-through record"
# (RP) however it can only appear after a Remittance record (R), i.e. this
# class. Given the RP line currently *only* contains a single field, the
# pass through data, it seems overkill to have an entire distinct class for
# it. So for now it's just an attribute on *this* class.
__PACKAGE__->add_max_string_attribute(
    'PassThroughData[120]',
    is       => 'ro',
    required => 0,
);

sub BUILD {
    my ( $self ) = @_;

    my $rdt = $self->remittance_delivery_type;
    my $error = "is required when remittance_delivery_type is $rdt";

    if (
        $rdt eq 'POST'
        || $rdt eq 'POST_OS'
        || $rdt eq 'POST_MULTI'
    ) {
        $self->_has_street_1 || croak( "street_1 $error" );
        $self->_has_city || croak( "city $error" );

        length( $self->city ) <= 25 || croak(
            "city is limited to 25 chars for remittance_delivery_type of $rdt"
        );

        unless ( $rdt eq 'POST_OS' ) {
            $self->_has_state || croak( "state $error" );
            $self->_has_post_code || croak( "post_code $error" );
        }
    }

    $rdt eq 'FAX' && !$self->_has_fax && croak( "fax $error" );
    $rdt eq 'EMAIL' && !$self->_has_email && croak( "email $error" );
}

sub to_csv ( $self ) {

    my @csv_str = $self->attributes_to_csv(
        qw/
            record_type
            remittance_delivery_type
            payee_name
            addressee_name
            street_1
            street_2
            street_3
            city
            state
            post_code
            country
            fax
            email
            remittance_layout_code
            return_to_address_identifier
        /
    );

    # add the "Remittance Pass-through record" if present
    if ( $self->_has_pass_through_data ) {
        push( @csv_str, $self->values_to_csv(
            "RP",$self->pass_through_data
        ) );
    }

    return @csv_str;
}


__PACKAGE__->meta->make_immutable;
