#!/usr/bin/perl
use strict;
use warnings;

# Check if filename is provided as argument
if (@ARGV != 1) {
    print "Usage: $0 <filename>\n";
    exit 1;
}

my $filename = $ARGV[0];

# Check if file exists
unless (-e $filename) {
    print "Error: File '$filename' does not exist.\n";
    exit 1;
}

# Open the file for reading
open(my $fh, '<', $filename) or die "Could not open file '$filename': $!";

# Hash to store word frequencies
my %word_freq = ();

# Read file line by line
while (my $line = <$fh>) {
    # Convert to lowercase and extract words (alphanumeric characters)
    $line = lc($line);
    while ($line =~ /(\w+)/g) {
        $word_freq{$1}++;
    }
}

# Close the file
close($fh);

# Print word frequencies in descending order
print "Word frequencies in '$filename':\n";
print "-" x 40 . "\n";

# Sort by frequency (descending) then alphabetically for ties
for my $word (sort { $word_freq{$b} <=> $word_freq{$a} || $a cmp $b } keys %word_freq) {
    printf "%-20s : %d\n", $word, $word_freq{$word};
}

print "\nTotal unique words: " . scalar(keys %word_freq) . "\n";
print "Total words: " . sum(values %word_freq) . "\n";

# Helper function to sum values
sub sum {
    my $total = 0;
    $total += $_ for @_;
    return $total;
}