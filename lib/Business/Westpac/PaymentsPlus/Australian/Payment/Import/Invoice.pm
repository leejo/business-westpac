package Business::Westpac::PaymentsPlus::Australian::Payment::Import::Invoice;

use feature qw/ signatures /;

use Moose;
use Types::Standard qw/ Enum /;
with 'Business::Westpac::Role::CSV';
no warnings qw/ experimental::signatures /;

use Carp qw/ croak /;
use Business::Westpac::Types qw/
    add_max_string_attribute
/;

sub record_type { 'I' }

foreach my $str_attr (
    'PayersInvoiceNumber[20]',
    'RecipientInvoiceNumber[20]',
    'InvoiceDescription[80]',
    'DeductionDescription[80]',
) {
    __PACKAGE__->add_max_string_attribute(
        $str_attr,
        is       => 'ro',
        required => 0,
    );
}

has 'issued_date' => (
    is       => 'ro',
    isa      => 'WestpacDate',
    required => 0,
    coerce   => 1,
    handles  => {
        issued_csv_date => [ strftime => '%d%m%C%y' ],
    },
);

has 'due_date' => (
    is       => 'ro',
    isa      => 'WestpacDate',
    required => 0,
    coerce   => 1,
    handles  => {
        due_csv_date => [ strftime => '%d%m%C%y' ],
    },
);

has [ qw/
    invoice_amount
    invoice_amount_paid
    deduction_amount
/ ] => (
    is       => 'ro',
    isa      => 'Num',
    required => 0,
    default  => sub { 0 },
);

# Pass through data appears on a distinct "Invoice Pass-through record"
# (IP) however it can only appear after a Invoice record (I), i.e. this
# class. Given the IP line currently *only* contains a single field, the
# pass through data, it seems overkill to have an entire distinct class for
# it. So for now it's just an attribute on *this* class.
__PACKAGE__->add_max_string_attribute(
    'PassThroughData[120]',
    is       => 'ro',
    required => 0,
);

sub BUILD {
    my ( $self ) = @_;
}

sub to_csv ( $self ) {

    my @csv_str = $self->attributes_to_csv(
        qw/
            record_type
            payers_invoice_number
            recipient_invoice_number
            issued_csv_date
            due_csv_date
            invoice_amount
            invoice_amount_paid
            invoice_description
            deduction_amount
            deduction_description
        /
    );

    # add the "Invoice Pass-through record" if present
    if ( $self->_has_pass_through_data ) {
        push( @csv_str, $self->values_to_csv(
            "IP",$self->pass_through_data
        ) );
    }

    return @csv_str;
}


__PACKAGE__->meta->make_immutable;
