# aligners

Scripts for running any type of alignment

## Running the QMUL scripts

35 scripts here were written for QMUL's HPC (Apocrita), which used the SGE scheduler. Their SGE headers have been removed, and the settings they asked for are in the table below. Module names and `/data/...` paths are still QMUL's, so change those before running.

Some scripts read variables that SGE used to set. Without them they will fail or do the wrong thing, so set the ones listed for that script:

| Variable | Meaning |
|---|---|
| `NSLOTS` | number of cores |
| `SGE_TASK_ID` | which sample (line of the input list) to run |

To run one on a SLURM cluster without editing it:

```bash
sbatch --partition=ncpu --cpus-per-task=4 --mem=32G --time=24:00:00 --array=1-21 \
  --wrap 'export NSLOTS=$SLURM_CPUS_PER_TASK SGE_TASK_ID=$SLURM_ARRAY_TASK_ID; bash STAR_alignment.sh'
```

Memory is the total for the job: SGE asked for it per core, SLURM's `--mem` does not. A time of 240 hours was a ceiling, not an estimate. Array sizes match the original project, so change them to your number of samples.

| Script | Cores | Total memory | Time limit | Array | Needs |
|---|---|---|---|---|---|
| STAR_alignment.sh | 4 | 32G | 10:00:00 | 1-21 | `NSLOTS`, `SGE_TASK_ID` |
| STAR_index.sh | 8 | 256G (high-memory queue) | 06:00:00 | - | `NSLOTS` |
| bismark/amplicon/1.collectFiles.sh | 1 | 1G | - | - | - |
| bismark/amplicon/2.bismark.sh | 6 | 48G | 240:00:00 | 1-14 | `NSLOTS`, `SGE_TASK_ID` |
| bismark/amplicon/3.methylextract.sh | 9 | 67.5G | 240:00:00 | 1-14 | `NSLOTS`, `SGE_TASK_ID` |
| bismark/amplicon/4.collateSub.sh | 1 | 8G | 01:00:00 | - | - |
| bismark/bismark_genome_preparation.sh | 2 | 20G | 240:00:00 | - | - |
| bismark/diagenode/UMITools.sh | 4 | 32G | 240:00:00 | 1-48 | `SGE_TASK_ID` |
| bismark/diagenode/bismark.sh | 6 | 48G | 240:00:00 | 1-48 | `NSLOTS`, `SGE_TASK_ID` |
| bismark/diagenode/collectFiles.sh | 1 | 1G | - | - | - |
| bismark/diagenode/dedup.sh | 4 | 32G | 240:00:00 | 1-48 | `SGE_TASK_ID` |
| bismark/diagenode/methylextract.sh | 9 | 67.5G | 240:00:00 | 1-48 | `NSLOTS`, `SGE_TASK_ID` |
| bismark/diagenode/trimgalore.sh | 6 | 48G | 240:00:00 | - | `NSLOTS` |
| bismark/neb/bismark.sh | 6 | 48G | 240:00:00 | 1-4 | `NSLOTS`, `SGE_TASK_ID` |
| bismark/neb/collectFiles.sh | 1 | 1G | - | - | - |
| bismark/neb/methylextract.sh | 9 | 67.5G | 240:00:00 | 1-4 | `NSLOTS`, `SGE_TASK_ID` |
| bismark/neb/trimgalore.sh | 6 | 48G | 240:00:00 | - | - |
| bwa_index.sh | 8 | 128G | 240:00:00 | - | - |
| bwa_mem.sh | 8 | 128G | 240:00:00 | 1-20 | `NSLOTS`, `SGE_TASK_ID` |
| bwa_ont.sh | 6 | 180G (high-memory queue) | 240:00:00 | 1-96 | `SGE_TASK_ID` |
| cellranger/agg/cellranger_aggr.sh | 10 | 100G | 96:00:00 | - | - |
| cellranger/arc/cellranger-arc_count.sh | 4 | 40G | 40:00:00 | - | - |
| cellranger/arc/cellranger-arc_mkfastq.sh | 4 | 40G | 40:00:00 | - | - |
| cellranger/cellranger_mkfastq.sh | 4 | 40G | 40:00:00 | - | - |
| cellranger/cellranger_mkgtf.sh | 2 | 4G | 01:00:00 | - | - |
| cellranger/cellranger_mkref.sh | 8 | 128G (high-memory queue) | 24:00:00 | - | - |
| cellranger/count/cellranger_count_multipleSamples.sh | 4 | 32G | 240:00:00 | 1-4 | `NSLOTS`, `SGE_TASK_ID` |
| cellranger/count/cellranger_count_singleSample.sh | 4 | 32G | 24:00:00 | - | - |
| cellranger/fb/cellranger_feat_bc.sh | 8 | 80G | 100:00:00 | - | - |
| cellranger/multi/cellranger_multi_multisamples.sh | 4 | 32G | 40:00:00 | 1-2 | `SGE_TASK_ID` |
| cellranger/multi/cellranger_multi_singlesample.sh | 4 | 32G | 40:00:00 | - | - |
| cellranger/vdj/cellranger_vdj_multiplesamples.sh | 4 | 32G | 100:00:00 | 1-3 | `NSLOTS`, `SGE_TASK_ID` |
| cellranger/vdj/cellranger_vdj_singleSample.sh | 10 | 100G | 70:00:00 | - | - |
| kallisto_alignment.sh | 4 | 32G | 24:00:00 | 1-48 | `NSLOTS`, `SGE_TASK_ID` |
| kallisto_index.sh | 8 | 256G (high-memory queue) | 06:00:00 | - | - |
