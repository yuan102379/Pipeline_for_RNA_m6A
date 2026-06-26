#!/usr/bin/perl -w
use strict;

#This scripts is wriiten for the calculation of FPKM. 
#					Yuan Tian
#					2022-01-10
#					tianyuan@ouc.edu.cn


my $reads_matrix = "$ARGV[0]";
my %sample_all_reads;
my %hash_gene_length;

open IN, $reads_matrix;
while(<IN>){
	chomp;
	next if($_ =~ /^#/);
	if ($_ =~ /^Geneid/){
		my @array_sample = split /\t/,$_;
		my $sample_length = split /\t/,$_;
		 for(my $i = 0; $i < $sample_length; $i += 1){
                        print "$array_sample[$i]\t";
                }
		print "\n";

		for(my $i = 6; $i < $sample_length; $i += 1){
			$sample_all_reads{$i} = 0;
		}
		next;	
	
	}

	my @array = split /\t/,$_;
	my $array_length = split /\t/,$_;
	$hash_gene_length{$array[0]} = $array[5];
	for(my $a = 6; $a < $array_length ; $a += 1){
		if (exists $sample_all_reads{$a}){

			$sample_all_reads{$a} += $array[$a];
		}

	}	

}


#foreach my $key (keys %sample_all_reads){

#	print "$key\t$sample_all_reads{$key}\n";

#}

#foreach  my $key (keys %hash_gene_length){

#       print "$key\t$hash_gene_length{$key}\n";

#}

close IN;

open FP, $reads_matrix;
while(<FP>){
	chomp;
	next if($_ =~ /^#/);
	next if($_ =~ /^Geneid/);
	my @array_reads_matrix = split /\t/,$_;
	my $length = split /\t/,$_;
	print "$array_reads_matrix[0]\t$array_reads_matrix[1]\t$array_reads_matrix[2]\t$array_reads_matrix[3]\t$array_reads_matrix[4]\t$array_reads_matrix[5]\t";
	for(my $k = 6; $k < $length ; $k += 1){
		my $fpkm = $array_reads_matrix[$k]/$sample_all_reads{$k};
		$fpkm = $fpkm/$hash_gene_length{$array_reads_matrix[0]} ;
		$fpkm = $fpkm * 1000 * 1000000;
		print "$fpkm\t";
	}
	print "\n";

}
close FP;











