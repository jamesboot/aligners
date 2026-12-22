#!/bin/bash

# Job settings (cores, memory, time, array size): see README.md

# Do not edit this unless the parameters file name needs changing 
INPUT_ARGS=$(sed -n "${SGE_TASK_ID}p" parametersfile.txt)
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
--genomeDir /path/to/index \
--readFilesIn ${READS1} ${READS2} \
--outFileNamePrefix ${SUBDIR} \
--runThreadN ${NSLOTS}						
