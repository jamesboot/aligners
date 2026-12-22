#!/bin/bash

# Job settings (cores, memory, time, array size): see README.md

# Edit here:
# DIR should be the directory containing fastq files (merge runs or lanes before if needed)
SAMPLE=$(sed -n "${SGE_TASK_ID}p" samples.txt)
DIR=/data/WHRI-GenomeCentre/shares/Projects/NGS_Projects/DNA_Sequencing/Sharples_Adam/GC-AS-10657/Analysis/2.MergeRuns

# Load module
module load anaconda3

# Load environment - User edit here to add your environment!
conda activate umitools 

# Run extract on samples that we sequenced 2 times
umi_tools extract --bc-pattern=NNNNNNNNN --stdin=${DIR}/${SAMPLE}_R2.fastq.gz --read2-in=${DIR}/${SAMPLE}_R1.fastq.gz --stdout=${SAMPLE}_R1_UMI.fastq.gz --read2-stdout --umi-separator=':'
umi_tools extract --bc-pattern=NNNNNNNNN --stdin=${DIR}/${SAMPLE}_R2.fastq.gz --read2-in=${DIR}/${SAMPLE}_R3.fastq.gz --stdout=${SAMPLE}_R3_UMI.fastq.gz --read2-stdout --umi-separator=':'