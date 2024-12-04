package Business::Westpac::PaymentsPlus::Australian::Payment::Import::Trailer;

use feature qw/ signatures /;

use Moose;
with 'Business::Westpac::Role::CSV';
no warnings qw/ experimental::signatures /;

sub record_type { 'T' }

has [ qw/
    total_payment_count
    total_payment_amount
/ ] => (
    is       => 'ro',
    isa      => 'Num',
    required => 1,
);

sub to_csv ( $self ) {

    return $self->attributes_to_csv(
        qw/
            record_type
            total_payment_count
            total_payment_amount
        /
    );
}

__PACKAGE__->meta->make_immutable;
