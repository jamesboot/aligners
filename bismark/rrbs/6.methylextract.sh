#!/bin/bash
# Purpose: Extract methylation calls for one sample
# Inputs:  the BAM from step 4 (neb) or step 5 (diagenode)
# Outputs: methylextract_results/<sample>/
# Example: bash 6.methylextract.sh config.txt
# Author: James Boot. Based on original scripts by Ian Donaldson and Anna Terry
# Job settings (cores, memory, time, array size): see README.md

if [ "$#" -ne 1 ]; then echo "Usage: $0 <config.txt>"; exit 1; fi
source "$1" || exit 1
if [ "$KIT" != neb ] && [ "$KIT" != diagenode ]; then echo "KIT must be neb or diagenode"; exit 1; fi

SAMPLE=$(sed -n "${SGE_TASK_ID}p" ${ANALYSISDIR}/sample_name_list.txt)
INPUT=${ANALYSISDIR}/bismark_results/${SAMPLE}/*_pe.bam
if [ "$KIT" == diagenode ]; then INPUT=${ANALYSISDIR}/dedup_results/${SAMPLE}/*.deduplicated.bam; fi
mkdir -p ${ANALYSISDIR}/methylextract_results

module load gcc/7.1.0
module load bowtie2/2.4.1
module load samtools/1.6
module load bismark/0.22.1

echo "Starting bismark methylation extractor for ${SAMPLE}."
bismark_methylation_extractor \
--paired-end \
--bedgraph \
--counts \
--multicore $((NSLOTS / 3)) \
--no_overlap \
--buffer_size 10G \
--cytosine_report \
--genome_folder ${GENOME_DIR} \
--output ${ANALYSISDIR}/methylextract_results/${SAMPLE} \
${INPUT}
