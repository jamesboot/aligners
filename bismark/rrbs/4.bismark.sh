#!/bin/bash
# Purpose: Align one sample with bismark
# Inputs:  trimmed reads from step 3
# Outputs: bismark_results/<sample>/
# Example: bash 4.bismark.sh config.txt
# Author: James Boot. Based on original scripts by Ian Donaldson and Anna Terry
# Job settings (cores, memory, time, array size): see README.md

if [ "$#" -ne 1 ]; then echo "Usage: $0 <config.txt>"; exit 1; fi
source "$1" || exit 1
if [ "$KIT" != neb ] && [ "$KIT" != diagenode ]; then echo "KIT must be neb or diagenode"; exit 1; fi

SAMPLE=$(sed -n "${SGE_TASK_ID}p" ${ANALYSISDIR}/sample_name_list.txt)
R1=$(sed -n "${SGE_TASK_ID}p" ${ANALYSISDIR}/R1_file_list.txt)
R2=$(sed -n "${SGE_TASK_ID}p" ${ANALYSISDIR}/R2_file_list.txt)
INPUT1=${ANALYSISDIR}/trimgalore_results/$(basename ${R1} .fastq.gz)_val_1.fq.gz
INPUT2=${ANALYSISDIR}/trimgalore_results/$(basename ${R2} .fastq.gz)_val_2.fq.gz
OUTPUT_DIR=${ANALYSISDIR}/bismark_results/${SAMPLE}
mkdir -p ${OUTPUT_DIR}

EXTRA=""
if [ "$KIT" == diagenode ]; then EXTRA="--pbat"; fi

module load gcc/7.1.0
module load bowtie2/2.4.1
module load samtools/1.6
module load bismark/0.22.1

# Don't use --multicore here. Bismark runs two aligners at once, so -p is half the cores.
echo "Starting bismark for ${SAMPLE}: ${INPUT1} ${INPUT2}"
bismark \
--bowtie2 \
--output_dir ${OUTPUT_DIR} \
--temp_dir ${OUTPUT_DIR} \
--prefix ${SAMPLE} \
${GENOME_DIR} \
-1 ${INPUT1} \
-2 ${INPUT2} \
-p $((NSLOTS / 2)) ${EXTRA}
