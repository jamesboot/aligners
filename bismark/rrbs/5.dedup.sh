#!/bin/bash
# Purpose: Remove PCR duplicates using UMIs (diagenode only)
# Inputs:  the BAM from step 4
# Outputs: dedup_results/<sample>/
# Example: bash 5.dedup.sh config.txt
# Author: James Boot. Based on original scripts by Ian Donaldson and Anna Terry
# Job settings (cores, memory, time, array size): see README.md

if [ "$#" -ne 1 ]; then echo "Usage: $0 <config.txt>"; exit 1; fi
source "$1" || exit 1
if [ "$KIT" != neb ] && [ "$KIT" != diagenode ]; then echo "KIT must be neb or diagenode"; exit 1; fi

if [ "$KIT" != diagenode ]; then echo "Only needed for diagenode"; exit 1; fi

SAMPLE=$(sed -n "${SGE_TASK_ID}p" ${ANALYSISDIR}/sample_name_list.txt)
OUTPUT_DIR=${ANALYSISDIR}/dedup_results/${SAMPLE}
mkdir -p ${OUTPUT_DIR}

module load gcc/7.1.0
module load bowtie2/2.4.1
module load samtools/1.6
module load bismark/0.22.1

# Remove the index sequences and extra bits from the end of the read name, so it ends with the UMI
samtools view -h ${ANALYSISDIR}/bismark_results/${SAMPLE}/*_pe.bam | sed 's/_[1-2]:[A-Z]:[0-9]:[A-Z][A-Z][A-Z][A-Z][A-Z][A-Z][A-Z][A-Z][+][A-Z][A-Z][A-Z][A-Z][A-Z][A-Z][A-Z][A-Z]//g' | samtools view -o ${OUTPUT_DIR}/${SAMPLE}.renamed.bam

deduplicate_bismark -p --barcode --output_dir ${OUTPUT_DIR} ${OUTPUT_DIR}/${SAMPLE}.renamed.bam
