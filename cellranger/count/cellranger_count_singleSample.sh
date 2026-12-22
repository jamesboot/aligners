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

cellranger count --id=PROJECT-GEX_full \
                 --fastqs=/path/to/project/Analysis/PROJECT_fastq_full/outs/fastq_path/HGJY5BGXH \
                 --transcriptome=/data/WHRI-GenomeCentre/Genome/cellranger_5.0_references/human/refdata-gex-GRCh38-2020-A/ \
                 --sample=PROJECT-GEX
				 
