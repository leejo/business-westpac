package Business::Westpac::PaymentsPlus::Australian::Payment::Import::File;

=head1 NAME

Business::Westpac::PaymentsPlus::Australian::Payment::Import::File

=head1 SYNOPSIS

    my $ImportFile =
        Business::Westpac::PaymentsPlus::Australian::Payment::Import::File->new;

    $ImportFile->header_record(
        
    );

=head1 DESCRIPTION

This class implements the format as defined by Westpac at https://paymentsplus.westpac.com.au/docs/file-formats/australian-payment-import-csv

This class follows the structure and validation rules in the spec,
and delegates most of this to the subclasses (SEE ALSO below)

=cut

use feature qw/ signatures /;

use Moose;
no warnings qw/ experimental::signatures /;

sub to_csv ( $self ) {

}

__PACKAGE__->meta->make_immutable;

=head1 SEE ALSO

Business::Westpac::PaymentsPlus::Australian::Payment::Import...

=over 4

::FileHeader

::Payment

::Payment::EFT

::Payment::Okso

::Payment::Cheque

::Payment::RealTime

::Payment::Overseas

::Remittance

::Remittance::Only

::Remittance::PassThrough

::Invoice

::Invoice::PassThrough

=back

=cut
