#!/bin/bash

# Script to create a BWA index file for alignment 
# This script is optimised for the human genome

# Job settings (cores, memory, time, array size): see README.md

# Define input file and output prefix
INPUT=Homo_sapiens.GRCh38.dna.primary_assembly.fa
PREFIX=bwa_hg38

# Load the module 
module load bwa

# Run BWA index
# -p option is the prefix of the output index
# -a option is the algorithm for creating the index - 'bwtsw' must be used for large genomes, 'is' must be used for small genomes
bwa index -p ${PREFIX} -a bwtsw ${INPUT}
