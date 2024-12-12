package Business::Westpac::PaymentsPlus::Australian::Payment::Import::Payment::BPAY;

use feature qw/ signatures /;

use Moose;
extends 'Business::Westpac::PaymentsPlus::Australian::Payment::Import::Payment';
no warnings qw/ experimental::signatures /;

use Business::Westpac::Types qw/
    add_max_string_attribute
/;

sub record_type { 'B' }

foreach my $str_attr (
    'BpayBillerNumber[10]',
    'RecipientReference[20]',
) {
    __PACKAGE__->add_max_string_attribute(
        $str_attr,
        is       => 'ro',
        required => 1,
    );
}

sub to_csv ( $self ) {

    return $self->attributes_to_csv(
        qw/
            record_type
            recipient_number
            payer_payment_reference
            payment_amount
            bpay_biller_number
            recipient_reference
            funding_bsb_number
            funding_account_number
        /
    );
}

__PACKAGE__->meta->make_immutable;
