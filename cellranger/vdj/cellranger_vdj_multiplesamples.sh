#!/bin/bash 
# This script was written by James Boot j.boot@qmul.ac.uk. 
# This script run vdj analysis for multiple samples from cellranger

## THIS SCRIPT IS STILL UNDER DEVELOPMENT AND NEEDS TESTING

#### SECTION 1 - Set queue options

# Job settings (cores, memory, time, array size): see README.md

#### SECTION 2 - Load the module 

module load cellranger

#### SECTION 3 - Specify the parameters file and arguements to be used later
# parameters.txt is a text file which has mulitple lines - each sample is on a different line - needs to be prepared by user
# On each iteration of the array the script will use a different line i.e. iteration 1 = line 1, iteration 2 = line 2 etc.
# Each line contains multiple pieces of information for each sample separated by a colon
# First part of the line is the sample name (SAMPLE), then a colon, then the list of fastq directories (FASTQ_DIR) seperated by a comma
# Set REF to the file path where Reference genome files are located

INPUT_ARGS=$(sed -n "${SGE_TASK_ID}p" parameters.txt)
SAMPLE=$(echo $INPUT_ARGS | cut -d : -f 1)
FASTQ_DIR=$(echo $INPUT_ARGS | cut -d : -f 2)
REF=/data/WHRI-GenomeCentre/Genome/cellranger_5.0_references/human/vdj_ref/refdata-cellranger-vdj-GRCh38-alts-ensembl-5.0.0

#### SECTION 4    
# Commands to run VDJ
# Only thing to check here is: 
# --localmem= change to the same amount of memory requested in SECTION 1

cellranger vdj --id=${SAMPLE} \
                 --fastqs=${FASTQ_DIR} \
                 --reference=${REF} \
                 --sample=${SAMPLE} \
                 --jobmode=local \
                 --localcores=${NSLOTS} \
                 --localmem=8
