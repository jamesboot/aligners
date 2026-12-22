#!/bin/bash
# Purpose: Build a STAR index for any genome
# Inputs:  genome FASTA, GTF, output folder, and read length minus 1 (default 100)
# Outputs: STAR index in the output folder
# Example: bash STAR_index.sh genome.fa genes.gtf star_index/ 100
# T2T:     bash STAR_index.sh chm13v2.0.fa catLiftOffGenesV1.gtf T2T/star/ 49

# Job settings (cores, memory, time, array size): see README.md

if [ "$#" -lt 3 ]; then echo "Usage: $0 <genome.fa> <genes.gtf> <index_folder> [overhang]"; exit 1; fi

# Load module
module load star/2.7.0f

# Run STAR in genomeGenerate mode
STAR --runThreadN ${NSLOTS} \
--runMode genomeGenerate \
--genomeDir "$3" \
--genomeFastaFiles "$1" \
--sjdbGTFfile "$2" \
--sjdbOverhang "${4:-100}" \
--limitGenomeGenerateRAM=168632718037
