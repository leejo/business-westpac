#!/opt/tools/bin/perl

use strict;
use warnings;

use Test::Most;
use Test::Warnings;

my $class = 'Business::Westpac::PaymentsPlus::Australian::Payment::Import::File';

use_ok( $class );

my %header_attr = (
    customer_code => 'TESTPAYER',
    customer_name => 'TESTPAYER NAME',
    customer_file_reference => 'TESTFILE001',
    scheduled_date => '26082016',
);

isa_ok( my $File = $class->new,$class );

chomp( my @expected = <DATA> );
cmp_deeply(
    [ $File->to_csv ],
    [ @expected ],
    '->to_csv'
);

done_testing();

__DATA__
"H","TESTPAYER","TESTPAYER","TESTFILE001","26082016","AUD","6"
"E",,"REF00001","36.04","REF00001","062-000","000002","Payee 02","032-000","000007","Remitter Name"
"R","EMAIL","Payee 01","Addressee 01","Level 1","Wallsend Plaza",,"Wallsend","NSW","2287","AU",,"test@test.com","1","1"
"I","1000000001","1000000001","26082016","01092016","36.04","36.04","Desc 1","0","Ded Desc 1"
"O",,"Debtor Information 01","100.00","EndToEndID01","062000000002","BBAN","Payee 02","032-000","000007","Remittance Information 1","Remittance Information 2"
"C",,"REF00002","718.65","100008","032-000","000007"
"R","POST","Payee 02","Addressee 02","Level 1","Wallsend Plaza",,"Wallsend","NSW","2287","AU",,,"1","1"
"I","2000000001","2000000001","26082016","01092016","359.32","359.32","Desc 2","0","Ded Desc 2"
"I","2000000002","2000000002","26082016","01092016","359.33","359.33","Desc 3","0","Ded Desc 3"
"B",,"REF00003","191.57","401234","1234500012","032-000","000007"
"B",,"REF00004","69.95","401234","1234500013","032-000","000007"
"RT",,"REF00005","123.23","REF00005","062-000","000002","Payee 5","032-000","000007"
"R","EMAIL","Payee 05","Addressee 05","Level 1","Wallsend Plaza",,"Wallsend","NSW","2287","AU",,"test@test.com","2","1"
"RO",,"REF00006","REF00006","16.35"
"R","EMAIL","Payee 06","Addressee 06","Level 1","Wallsend Plaza",,"Wallsend","NSW","2287","AU",,"test@test.com","2","1"
"OTT",,"REF00007","759.63","USD","REF00007","WBC12345XXX","032000000026",,"Payee 07","Level 1","Wallsend Plaza",,"Wallsend","NSW","2287","AU","995.58","AUD","0123456789","0.7630","032-000","000007","REF00071","REF00072", ""
"R","EMAIL","Payee 07","Addressee 07","Level 1","Wallsend Plaza",,"Wallsend","NSW","2287","AU",,"test@test.com","2","1"
"T","8","2015.42"
