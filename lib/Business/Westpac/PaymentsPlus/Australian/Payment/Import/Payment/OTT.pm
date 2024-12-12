package Business::Westpac::PaymentsPlus::Australian::Payment::Import::Payment::OTT;

use feature qw/ signatures /;

use Moose;
extends 'Business::Westpac::PaymentsPlus::Australian::Payment::Import::Payment';
no warnings qw/ experimental::signatures /;

use Business::Westpac::Types qw/
    add_max_string_attribute
/;

sub record_type { 'OTT' }

foreach my $str_attr (
    'RecipientReference[16]',
    'PaymentCurrency[3]',
    'SwiftCode[11]',
    'AccountNumberIban[40]',
    'PayeeAccountName[128]',
    'PayeeStreet_1[35]',
    'PayeeCity[25]',
    'PayeeCountry[2]',
) {
    __PACKAGE__->add_max_string_attribute(
        $str_attr,
        is       => 'ro',
        required => 1,
    );
}

foreach my $str_attr (
    'IntermediarySwiftCode[11]',
    'PayeeStreet_2[35]',
    'PayeeStreet_3[35]',
    'PayeeState[3]',
    'PayeePostCode[9]',
    'FundingCurrency[3]',
    'DealerReference[16]',
    'OutgoingPaymentInformationLine_1[35]',
    'OutgoingPaymentInformationLine_2[35]',
    'ChargeBearerCode[4]',
) {
    __PACKAGE__->add_max_string_attribute(
        $str_attr,
        is       => 'ro',
        required => 0,
    );
}

has [ qw/
    funding_amount
/ ] => (
    is       => 'ro',
    isa      => 'PositiveNum',
    required => 1,
);

has [ qw/
    exchange_rate
/ ] => (
    is       => 'ro',
    isa      => 'PositiveNum',
    required => 1,
);

sub to_csv ( $self ) {

    return $self->attributes_to_csv(
        qw/
            record_type
            recipient_number
            payer_payment_reference
            payment_amount
            payment_currency
            recipient_reference
            swift_code
            account_number_iban
            intermediary_swift_code
            payee_account_name
            payee_street_1
            payee_street_2
            payee_street_3
            payee_city
            payee_state
            payee_post_code
            payee_country
            funding_amount
            funding_currency
            dealer_reference
            exchange_rate
            funding_bsb_number
            funding_account_number
            outgoing_payment_information_line_1
            outgoing_payment_information_line_2
            charge_bearer_code
        /
    );
}

__PACKAGE__->meta->make_immutable;
