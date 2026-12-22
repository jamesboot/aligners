#!/bin/bash

# Job settings (cores, memory, time, array size): see README.md

# Load module
module load star/2.7.0f

# Run STAR in genomeGenerate mode
# When generating a new index the --genomeDir --genomeFastaFiles and --sjdbGTFfile arguements will need updating
STAR --runThreadN ${NSLOTS} \
--runMode genomeGenerate \
--genomeDir /data/WHRI-GenomeCentre/Genome/Human/hg19.GRCh38.104/star \
--genomeFastaFiles /data/WHRI-GenomeCentre/Genome/Human/hg19.GRCh38.104/Homo_sapiens.GRCh38.dna.primary_assembly.fa \
--sjdbGTFfile /data/WHRI-GenomeCentre/Genome/Human/hg19.GRCh38.104/Homo_sapiens.GRCh38.104.gtf \
--sjdbOverhang 100 \
--limitGenomeGenerateRAM=168632718037
