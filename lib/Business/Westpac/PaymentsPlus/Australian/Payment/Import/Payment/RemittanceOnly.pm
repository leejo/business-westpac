package Business::Westpac::PaymentsPlus::Australian::Payment::Import::Payment::RemittanceOnly;

use feature qw/ signatures /;

use Moose;
extends 'Business::Westpac::PaymentsPlus::Australian::Payment::Import::Payment';
no warnings qw/ experimental::signatures /;

use Business::Westpac::Types qw/
    add_max_string_attribute
/;

sub record_type { 'RO' }

sub to_csv ( $self ) {

    return $self->attributes_to_csv(
        qw/
            record_type
            recipient_number
            payer_payment_reference
            recipient_reference
            payment_amount
        /
    );
}

__PACKAGE__->meta->make_immutable;
