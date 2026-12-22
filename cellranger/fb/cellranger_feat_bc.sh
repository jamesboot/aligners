#!/bin/bash 

## Running cellranger count for feature barcode samples

# Job settings (cores, memory, time, array size): see README.md

## Load the module 
module load cellranger
    
## Commands to run count
# --id is the name of the output folder that will be created by count analysis 
# Note: the new version requires the id and sample name to be different
# --transcriptome is the file path to the reference genome
# --feature-ref is the file path to the to the feature_ref.csv
# --libraries is the file path to the libraries.csv
cellranger count --id=VARIATION_OF_SAMPLE_NAME \
                 --transcriptome=/data/WHRI-GenomeCentre/Genome/cellranger_5.0_references/human/refdata-gex-GRCh38-2020-A/ \
		 --feature-ref=/path/to/example_feat_ref.csv \
		 --libraries=/path/to/example_libraries.csv
