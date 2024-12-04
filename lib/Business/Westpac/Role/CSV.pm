package Business::Westpac::Role::CSV;

use strict;
use warnings;
use feature qw/ signatures /;

use Moose::Role;
no warnings qw/ experimental::signatures /;
use Text::CSV;

has _csv_encoder => (
    is      => 'ro',
    isa     => 'Text::CSV',
    lazy    => 1,
    default => sub {
        Text::CSV->new({
            binary       => 1,
            quote        => '"',
            always_quote => 1,
        });
    }
);

sub attributes_to_csv (
    $self,
    @attributes,
) {
    return $self->values_to_csv(
        map { $self->$_ } @attributes
    );
}

sub values_to_csv (
    $self,
    @values,
) {
    my $csv = $self->_csv_encoder;
    $csv->combine( @values );
    return $csv->string;
}

1;
