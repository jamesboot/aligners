# Bismark

## Bismark User Guide
http://www.bioinformatics.babraham.ac.uk/projects/bismark/Bismark_User_Guide.pdf

## bismark_genome_preparation.sh
- Script for preparing bismark genome index if required.

## amplicon
- This folder contains scripts for running Bismark on amplicon sequencing projects (paired-end).
1. Prepare `config.txt` and upload to Apocrita project Analysis folder
2. Specify location of `config.txt` in `1.collectFiles.sh`, edit queue options if neccessary and qsub
3. Specify location of `config.txt` in `2.bismark.sh`, edit queue options (array length) if neccessary and qsub
4. Specify location of `config.txt` in `3.methylextract.sh`, edit queue options (array length) if neccessary and qsub
5. Collate all results from all samples:
    - Specify the following parameters in the following order in `4.collateSub.sh`:
    - Analysis directory (full path)
    - The suffix of the .cov.gz files - everything after the sample name
    - The desired name of the output file (must end .csv)


## rrbs
- One set of scripts for RRBS libraries made with the NEB or Diagenode kit. It replaces the separate `neb` and `diagenode` folders, which are still in the git history.

1. Copy `config.txt` into your analysis folder. Set `KIT`, the FASTQ folder, the analysis folder and the genome.
2. Run the steps in order, each with the path to that config file, for example `bash 2.collectFiles.sh /path/to/config.txt`.

| Step | Kit | Runs |
|---|---|---|
| `1.umi_extract.sh` | Diagenode only | once per sample |
| `2.collectFiles.sh` | both | once |
| `3.trimgalore.sh` | both | once, for all samples |
| `4.bismark.sh` | both | once per sample |
| `5.dedup.sh` | Diagenode only | once per sample |
| `6.methylextract.sh` | both | once per sample |

- "Once per sample" steps need `SGE_TASK_ID`; see the main README for how to set it.
- After step 2, check that the three lists are the same length and in the same order.
- Everything before the first underscore in a file name is taken as the sample name, so it must be unique.
- **Diagenode:** step 1 needs an environment with `umi_tools`. Step 5 strips the sequencing index from read names, and expects two 8-base indexes. If yours differ, change the pattern there, or duplicates will be judged on the wrong text.
