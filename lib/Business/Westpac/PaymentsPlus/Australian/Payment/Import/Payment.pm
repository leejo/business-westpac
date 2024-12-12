package Business::Westpac::PaymentsPlus::Australian::Payment::Import::Payment;

use feature qw/ signatures /;

use Moose;
with 'Business::Westpac::Role::CSV';
no warnings qw/ experimental::signatures /;

use Carp qw/ croak /;
use Business::Westpac::Types qw/
    add_max_string_attribute
/;

sub record_type { croak( "You must override record_type" ); }

foreach my $str_attr (
    'RecipientNumber[20]',
    'FundingAccountNumber[9]',
    'PayerPaymentReference[15]',
    'RecipientReference[18]',
) {
    __PACKAGE__->add_max_string_attribute(
        $str_attr,
        is       => 'ro',
        required => 0,
    );
}

has [ qw/
    funding_bsb_number
/ ] => (
    is       => 'ro',
    isa      => 'BSBNumber',
    required => 0,
);

has [ qw/
    payment_amount
/ ] => (
    is       => 'ro',
    isa      => 'PositiveNum',
    required => 1,
);

__PACKAGE__->meta->make_immutable;
