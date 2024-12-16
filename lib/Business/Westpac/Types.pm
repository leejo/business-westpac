package Business::Westpac::Types;

use strict;
use warnings;
use feature qw/ signatures /;

use Moose::Util::TypeConstraints;
no warnings qw/ experimental::signatures /;

use DateTime::Format::DateParse; ## no critic
use Mojo::Util qw/ decamelize /;
use Exporter::Easy (
    OK => [ qw/
        add_max_string_attribute
    / ],
);

class_type 'DateTime';

subtype 'WestpacDate'
      => as 'DateTime';

coerce 'WestpacDate'
    => from 'Str'
    => via {
        my $date_str = $_;

        return $date_str if ref( $date_str );

        my ( $dd,$mm,$yyyy ) = ( $date_str =~ /^(\d{2})(\d{2})(\d{4})$/ );
        return DateTime::Format::DateParse->parse_datetime( "$yyyy-$mm-$dd" );
};

subtype 'PositiveInt'
	=> as 'Int'
	=> where { $_ > 0 }
	=> message { "The number provided, $_, was not positive" }
;

subtype 'PositiveNum'
	=> as 'Num'
	=> where { $_ > 0 }
	=> message { "The number provided, $_, was not positive" }
;

subtype 'BSBNumber'
    => as 'Str',
    => where { $_ =~ /^\d{3}-\d{3}$/ }
	=> message { "The BSB provided, $_, does not match \\d{3}-\\d{3}" }
;

sub add_max_string_attribute (
    $package,
    $name_spec,
    %attr_spec,
) {
    my ( $subtype_name,$max_length ) = ( $name_spec =~ /^(\w+)\[(\d+)\]$/ );
    my $attr_name = decamelize( $subtype_name );

    subtype $subtype_name
        => as 'Maybe[Str]'
        => where {
            ! defined( $_ )
            or length( $_ ) <= $max_length
        }
        => message {
            "The string provided for $attr_name"
           . " was outside 1..$max_length chars"
        }
    ;

    $package->meta->add_attribute( $attr_name,
        isa => $subtype_name,
        predicate => "_has_$attr_name",
        %attr_spec,
    );
}

1;
