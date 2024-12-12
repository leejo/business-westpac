package Business::Westpac::PaymentsPlus::Australian::Payment::Import::Payment::Cheque;

use feature qw/ signatures /;

use Moose;
extends 'Business::Westpac::PaymentsPlus::Australian::Payment::Import::Payment';
no warnings qw/ experimental::signatures /;

use Business::Westpac::Types qw/
    add_max_string_attribute
/;

sub record_type { 'C' }

foreach my $str_attr (
    'RecipientReference[7]',
) {
    __PACKAGE__->add_max_string_attribute(
        $str_attr,
        is       => 'ro',
        required => 0,
    );
}

sub to_csv ( $self ) {

    return $self->attributes_to_csv(
        qw/
            record_type
            recipient_number
            payer_payment_reference
            payment_amount
            recipient_reference
            funding_bsb_number
            funding_account_number
        /
    );
}

__PACKAGE__->meta->make_immutable;
