#!/bin/bash 

# Script for running cellranger multi for analysing multiplexed samples

#### SECTION 1 - Set queue options

## for setting up the que and running the code instant use the following que options 
# Job settings (cores, memory, time, array size): see README.md

#### SECTION 2 - Load the module
module load cellranger

#### SECTION 3
# Run cellranger multi 
cellranger multi --id=sample-id-here \
--csv=/path/to/csv/config/file.csv
