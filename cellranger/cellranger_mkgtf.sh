#!/bin/bash

# Job settings (cores, memory, time, array size): see README.md

# Load module
module load cellranger

# Define input parameters
GTF_IN=/data/WHRI-GenomeCentre/Genome/Mouse/GRCm39_r111/Mus_musculus.GRCm39.111.gtf
GTF_OUT=/path/to/project/Analysis/customRef/Mm_GRCm39_111_filtered.gtf

# Run mkgtf
cellranger mkgtf \
${GTF_IN} \
${GTF_OUT} \
--attribute=gene_biotype:protein_coding
