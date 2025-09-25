#!/bin/bash
# Build STAR genome index
# This script builds a STAR genome index using the provided reference genome and annotation files.  

# Based on trimmed reads, 
# SRR8571929/930: ~250bp reads 
# SRR8571931: ~75bp reads
#so we use 249 here (for ~250 bp reads). 
#STAR can then align both the 250 bp and 75 bp samples without needing separate indexes.

mkdir -p data/genome/index
# Memmory problem. 15GB RAM (free -h) available which is below the ~30GB 
# STAR --runThreadN 8 \
#      --runMode genomeGenerate \
#      --genomeDir data/genome/index \
#      --genomeFastaFiles data/genome/GRCh38.primary_assembly.genome.fa \
#      --sjdbGTFfile data/genome/gencode.v38.annotation.gtf \
#      --sjdbOverhang 100

#Key changes to reduce memory usage:
# --genomeSAsparseD 3: Reduces memory usage
# --genomeChrBinNbits 16: Further reduces memory usage
# STAR --runThreadN 4 \
#      --runMode genomeGenerate \
#      --genomeDir data/genome/index \
#      --genomeFastaFiles data/genome/GRCh38.primary_assembly.genome.fa \
#      --sjdbGTFfile data/genome/gencode.v38.annotation.gtf \
#      --sjdbOverhang 100 \
#      --genomeSAsparseD 3 \
#      --genomeChrBinNbits 15

# Still Failed due to memory issue.
# download a pre-built index
cd data/genome/index
# wget -r -np -nd -A "*" http://labshare.cshl.edu/shares/gingeraslab/www-data/dobin/STAR/STARgenomes/GENCODE/Gencode_human/release_38/GRCh38.p13.genome_sjdbOverhang100/


wget -r -np -nd -A "*" http://labshare.cshl.edu/shares/gingeraslab/www-data/dobin/STAR/STARgenomes/ENSEMBL/homo_sapiens/
cd ../../../..