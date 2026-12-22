#!/bin/bash
# Job settings (cores, memory, time, array size): see README.md

# We need to load the anaconda2 package in order to load the kallisto package
module load anaconda2

# Load the Kallisto package
source activate /data/WHRI-GenomeCentre/Kallisto_tool/

# Run kallisto in index mode, use the ensembl cDNA reference *.cdna.all.fa.gz, kallisto can handle gzipped files
kallisto index -i /data/WHRI-GenomeCentre/Genome/Human/hg19.GRCh38.104/kallisto/GRch38_v104_genome.idx /data/WHRI-GenomeCentre/Genome/Human/hg19.GRCh38.104/Homo_sapiens.GRCh38.cdna.all.fa.gz
