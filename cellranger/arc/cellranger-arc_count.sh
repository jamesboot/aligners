#!/bin/bash 


# Job settings (cores, memory, time, array size): see README.md

### load the module ## 
module load cellranger-arc


cellranger-arc count --id=Sample-ID \
                   --reference=/data/WHRI-GenomeCentre/Genome/cellranger_5.0_references/atac/human/refdata-cellranger-arc-GRCh38-2020-A-2.0.0 \
                   --libraries=/path/to/libraries.csv
                    
                    
