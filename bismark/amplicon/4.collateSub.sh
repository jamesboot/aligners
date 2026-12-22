#!/bin/bash

# Runs collation of sample results from cov files output from bismark methylextract
# Author: James Boot, Date: 22/03/2024

# SECTION 1: EDIT HERE

# Job settings (cores, memory, time, array size): see README.md

# SECTION 2: Load R
module load R

# SECTION 3: Run collate function with arguments
Rscript --vanilla collate.R '/data/WHRI-GenomeCentre/shares/Projects/NGS_Projects/DNA_Sequencing/Elliot_Ashleigh/GC-AE-10407/Analysis' \
'_L001_R1_001_bismark_bt2_pe.bismark.cov.gz' \
'collated_results.csv'
