package Business::Westpac::PaymentsPlus::Australian::Payment::Import::Payment::RealTime;

use feature qw/ signatures /;

use Moose;
extends 'Business::Westpac::PaymentsPlus::Australian::Payment::Import::Payment::Cheque';
no warnings qw/ experimental::signatures /;

use Business::Westpac::Types qw/
    add_max_string_attribute
/;

foreach my $str_attr (
    'RecipientReference[16]',
    'AccountNumber[15]',
    'AccountName[35]',
) {
    __PACKAGE__->add_max_string_attribute(
        $str_attr,
        is       => 'ro',
        required => 1,
    );
}

sub record_type { 'RT' }

has [ qw/
    bsb_number
/ ] => (
    is       => 'ro',
    isa      => 'BSBNumber',
    required => 1,
);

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
        /
    );
}

__PACKAGE__->meta->make_immutable;
