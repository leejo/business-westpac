package Business::Westpac::PaymentsPlus::Australian::Payment::Import::Payment::Osko;

use feature qw/ signatures /;

use Moose;
extends 'Business::Westpac::PaymentsPlus::Australian::Payment::Import::Payment';
no warnings qw/ experimental::signatures /;

use Business::Westpac::Types qw/
    add_max_string_attribute
/;

sub record_type { 'O' }

foreach my $str_attr (
    'DebtorInformation[35]',
    'end_to_end_id[35]',
    'RemittanceInformation_1[140]',
    'RemittanceInformation_2[140]',
) {
    __PACKAGE__->add_max_string_attribute(
        $str_attr,
        is       => 'ro',
        required => 0,
    );
}

foreach my $str_attr (
    'AccountIdentifier[19]',
    'AccountSchemeName[19]',
    'PayeeAccountName[140]',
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
            debtor_information
            payment_amount
            end_to_end_id
            account_identifier
            account_scheme_name
            payee_account_name
            funding_bsb_number
            funding_account_number
            remittance_information_1
            remittance_information_2
        /
    );
}

__PACKAGE__->meta->make_immutable;
