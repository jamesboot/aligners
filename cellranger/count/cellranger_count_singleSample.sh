#!/bin/bash 

## Running cellranger for count analysis

# Job settings (cores, memory, time, array size): see README.md

### load the module
module load cellranger
    
## Commands to run count 
# --id is the name of the output folder created by cellranger count
# --fastqs is the directory containing the fastq files produced by cellranger mkfastq
# --transcriptome is the reference to align the data to
# --sample is the sample ID of the fastq files

cellranger count --id=GC-AB-9124-GEX_full \
                 --fastqs=/data/WHRI-GenomeCentre/shares/Projects/NGS_Projects/10x_Chromium/Biddle_Adrian/GC-AB-9124/Analysis/GC-AB-9124_fastq_full/outs/fastq_path/HGJY5BGXH \
                 --transcriptome=/data/WHRI-GenomeCentre/Genome/cellranger_5.0_references/human/refdata-gex-GRCh38-2020-A/ \
                 --sample=GC-AB-9124-GEX
				 
