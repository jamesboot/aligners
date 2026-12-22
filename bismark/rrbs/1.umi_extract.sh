#!/bin/bash
# Purpose: Move Diagenode UMIs from read 2 into the read names (diagenode only)
# Inputs:  <sample>_R1, _R2 and _R3.fastq.gz in FASTQDIR
# Outputs: umi_extracted/<sample>_R1_UMI.fastq.gz and _R3_UMI.fastq.gz
# Example: bash 1.umi_extract.sh config.txt
# Author: James Boot
# Job settings (cores, memory, time, array size): see README.md

if [ "$#" -ne 1 ]; then echo "Usage: $0 <config.txt>"; exit 1; fi
source "$1" || exit 1
if [ "$KIT" != neb ] && [ "$KIT" != diagenode ]; then echo "KIT must be neb or diagenode"; exit 1; fi

if [ "$KIT" != diagenode ]; then echo "Only needed for diagenode"; exit 1; fi

# One sample per array task, in alphabetical order
SAMPLE=$(ls "${FASTQDIR}"/*_R2.fastq.gz | sort | sed -n "${SGE_TASK_ID}p" | sed 's:.*/::; s:_R2.fastq.gz$::')
OUTPUT_DIR=${ANALYSISDIR}/umi_extracted
mkdir -p ${OUTPUT_DIR}

# Change this to your own umi_tools environment
module load anaconda3
conda activate umitools

for READ in R1 R3; do
    umi_tools extract --bc-pattern=NNNNNNNNN --stdin=${FASTQDIR}/${SAMPLE}_R2.fastq.gz --read2-in=${FASTQDIR}/${SAMPLE}_${READ}.fastq.gz --stdout=${OUTPUT_DIR}/${SAMPLE}_${READ}_UMI.fastq.gz --read2-stdout --umi-separator=':'
done
