#!/bin/bash

mkdir -p results/star
for s in SRR8571929 SRR8571930 SRR8571931; do
  STAR --runThreadN 8 \
       --genomeDir data/genome/index \
       --readFilesIn results/fastqc_trimmed/${s}_1.trim.fastq.gz results/fastqc_trimmed/${s}_2.trim.fastq.gz \
       --readFilesCommand zcat \
       --outFileNamePrefix results/star/${s}_ \
       --outSAMtype BAM SortedByCoordinate \
       --limitBAMsortRAM 60000000000 \
       --outSAMunmapped Within \
       --outFilterMultimapNmax 20 \
       --outFilterMismatchNoverLmax 0.04 \
       --alignSJDBoverhangMin 1 \
       --alignMatesGapMax 100000 \
       --quantMode GeneCounts
done
