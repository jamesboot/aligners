#!/bin/bash
# Purpose: List the FASTQ files and sample names
# Inputs:  FASTQ files with _R1_ and _R2_ (or _R3_) in their names
# Outputs: R1_file_list.txt, R2_file_list.txt and sample_name_list.txt
# Example: bash 2.collectFiles.sh config.txt
# Author: James Boot. Based on original scripts by Ian Donaldson and Anna Terry
# Job settings (cores, memory, time, array size): see README.md

if [ "$#" -ne 1 ]; then echo "Usage: $0 <config.txt>"; exit 1; fi
source "$1" || exit 1
if [ "$KIT" != neb ] && [ "$KIT" != diagenode ]; then echo "KIT must be neb or diagenode"; exit 1; fi

SEARCH_DIR=${FASTQDIR}
SECOND=R2
if [ "$KIT" == diagenode ]; then SEARCH_DIR=${ANALYSISDIR}/umi_extracted; SECOND=R3; fi

find ${SEARCH_DIR} -regex ".*_R1_.*\.fastq.gz"  ! -name "1M-*" | sort > ${ANALYSISDIR}/R1_file_list.txt
find ${SEARCH_DIR} -regex ".*_${SECOND}_.*\.fastq.gz"  ! -name "1M-*" | sort > ${ANALYSISDIR}/R2_file_list.txt
# The sample name is everything before the first underscore
sed 's:.*/::; s:_.*::' ${ANALYSISDIR}/R1_file_list.txt > ${ANALYSISDIR}/sample_name_list.txt

wc -l ${ANALYSISDIR}/*_list.txt
DUPLICATES=$(sort ${ANALYSISDIR}/sample_name_list.txt | uniq -d)
if [ -n "$DUPLICATES" ]; then echo "Warning: these names cover more than one file. Merge lanes or rename first: $DUPLICATES"; fi
