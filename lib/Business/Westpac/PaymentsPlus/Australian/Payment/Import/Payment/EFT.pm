package Business::Westpac::PaymentsPlus::Australian::Payment::Import::Payment::EFT;

use feature qw/ signatures /;

use Moose;
extends 'Business::Westpac::PaymentsPlus::Australian::Payment::Import::Payment::RealTime';
no warnings qw/ experimental::signatures /;

use Business::Westpac::Types qw/
    add_max_string_attribute
/;

foreach my $str_attr (
    'RecipientReference[18]',
) {
    __PACKAGE__->add_max_string_attribute(
        $str_attr,
        is       => 'ro',
        required => 1,
    );
}

foreach my $str_attr (
    'RemitterName[16]',
) {
    __PACKAGE__->add_max_string_attribute(
        $str_attr,
        is       => 'ro',
        required => 0,
    );
}

sub record_type { 'E' }

sub to_csv ( $self ) {

    return $self->attributes_to_csv(
        qw/
            record_type
            recipient_number
            payer_payment_reference
            payment_amount
            recipient_reference
            bsb_number
            account_number
            account_name
            funding_bsb_number
            funding_account_number
            remitter_name
        /
    );
}

__PACKAGE__->meta->make_immutable;
