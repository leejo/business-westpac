package Business::Westpac::PaymentsPlus::Australian::Payment::Import::FileHeader;

use feature qw/ signatures /;

use Moose;
with 'Business::Westpac::Role::CSV';
no warnings qw/ experimental::signatures /;

use Business::Westpac::Types qw/
    add_max_string_attribute
/;

sub record_type { 'H' }
sub currency    { 'AUD' }
sub version     { '6' }

foreach my $str_attr (
    'CustomerCode[10]',
    'CustomerName[40]',
    'CustomerFileReference[20]',
) {
    __PACKAGE__->add_max_string_attribute(
        $str_attr,
        is       => 'ro',
        required => 1,
    );
}

has 'scheduled_date' => (
    is       => 'ro',
    isa      => 'WestpacDate',
    required => 1,
    coerce   => 1,
    handles  => {
        csv_date => [ strftime => '%d%m%C%y' ],
    },
);

sub to_csv ( $self ) {

    return $self->attributes_to_csv(
        qw/
            record_type
            customer_code
            customer_name
            customer_file_reference
            csv_date
            currency
            version
        /
    );
}

__PACKAGE__->meta->make_immutable;
