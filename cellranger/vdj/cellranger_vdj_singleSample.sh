#!/bin/bash 

# Script was written by James Boot 
# This script run VDJ analysis on one 10X single cell sample

#### SECTION 1 - Set queue options
# Job settings (cores, memory, time, array size): see README.md
####

#### SECTION 2 - Load the module 
module load cellranger
    
#### SECTION 3 - Commands to run count 
# Set --id to the name of the output file to be created. Note: the new version requires the id and sample name to be different.
# Set --fastqs to the location of the fastq files. 
# Set --reference to the location of the genome reference files. 
# Set --sample to the sample name 

cellranger vdj --id=EP3D-wetfail-count-3chem \
                 --fastqs=/path/to/project/Analysis/cellranger_3.0.1_scripts/PROJECT/outs/fastq_path/HWK3LBGX9/ \
                 --reference=/data/WHRI-GenomeCentre/Genome/cellranger_5.0_references/human/vdj_ref/refdata-cellranger-vdj-GRCh38-alts-ensembl-5.0.0/ \
                 --sample=EP3D-repeat
