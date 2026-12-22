#!/bin/bash
# Purpose: Trim adapters and RRBS end-repair bases from every sample
# Inputs:  the lists from step 2
# Outputs: trimgalore_results/, with FastQC reports
# Example: bash 3.trimgalore.sh config.txt
# Author: James Boot. Based on original scripts by Ian Donaldson and Anna Terry
# Job settings (cores, memory, time, array size): see README.md

if [ "$#" -ne 1 ]; then echo "Usage: $0 <config.txt>"; exit 1; fi
source "$1" || exit 1
if [ "$KIT" != neb ] && [ "$KIT" != diagenode ]; then echo "KIT must be neb or diagenode"; exit 1; fi

OUTPUT_DIR=${ANALYSISDIR}/trimgalore_results
FQC_OUTDIR=${OUTPUT_DIR}/post_trim_fastqc
mkdir -p ${FQC_OUTDIR}

module load trimgalore

paste ${ANALYSISDIR}/R1_file_list.txt ${ANALYSISDIR}/R2_file_list.txt | while read -r R1 R2; do
    echo "Running trim_galore on ${R1} and ${R2}"
    trim_galore --quality 30 \
    --length 15 \
    --paired \
    -j ${NSLOTS} \
    --rrbs \
    --non_directional \
    --stringency 1 \
    -e 0.1 \
    --fastqc --fastqc_args "-o ${FQC_OUTDIR} --noextract" \
    --output_dir ${OUTPUT_DIR} \
    ${R1} ${R2} < /dev/null
done
