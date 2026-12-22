#!/bin/bash
# Purpose: Align paired reads with STAR and count reads per gene, one sample per array task
# Inputs:  STAR index folder, and a text file of R1:R2:output_prefix lines (default parametersfile.txt)
# Outputs: sorted BAM and ReadsPerGene.out.tab for each sample
# Example: bash STAR_alignment.sh star_index/ parametersfile.txt
# T2T:     the same, with the T2T index

# Job settings (cores, memory, time, array size): see README.md

if [ "$#" -lt 1 ]; then echo "Usage: $0 <index_folder> [parametersfile.txt]"; exit 1; fi

INPUT_ARGS=$(sed -n "${SGE_TASK_ID}p" "${2:-parametersfile.txt}")
READS1=$(echo ${INPUT_ARGS} | cut -d : -f 1)
READS2=$(echo ${INPUT_ARGS} | cut -d : -f 2)
SUBDIR=$(echo ${INPUT_ARGS} | cut -d : -f 3)

# Load module
module load star/2.7.0f

# Run STAR with --quantMode GeneCounts so that gene level counts are automatically output - then htseq does not need to be run
STAR --outSAMstrandField intronMotif \
--quantMode GeneCounts \
--outSAMtype BAM SortedByCoordinate \
--readFilesCommand zcat \
--genomeDir "$1" \
--readFilesIn ${READS1} ${READS2} \
--outFileNamePrefix ${SUBDIR} \
--runThreadN ${NSLOTS}						
