
---

# RNA-seq Differential Expression Pipeline

This project implements a reproducible **RNA-seq analysis pipeline** for identifying differentially expressed genes (DEGs) between conditions (e.g., cancer vs. normal tissue).
The pipeline supports **raw SRA/FASTQ input** and performs:

1. Quality control (FastQC, MultiQC)
2. Adapter trimming (fastp)
3. Alignment to human genome (STAR or HISAT2)
4. Gene quantification (featureCounts)
5. Differential expression analysis (DESeq2)

---

## 📂 Project Structure

```
rnaseq-project/
├── 01_download_sra.sh        # Download SRA files (from NCBI/GEO)
├── 02_sra2fastQ.sh           # Convert SRA → FASTQ (paired-end)
├── 03_read_QC.sh             # Raw read QC (FastQC + MultiQC)
├── 04_trim_fastQC.sh         # Adapter/quality trimming + QC
├── 05_build_STAR_index.sh    # Build STAR genome index
├── 05a_HISAT2.sh             # Alternative: HISAT2 genome index
├── 06_align_samples.sh       # Align trimmed reads (STAR or HISAT2)
│
├── data/
│   ├── raw_fastq/            # Original .sra files
│   ├── fastq/                # FASTQ files
│   ├── genome/               # Reference genome (FASTA + GTF)
│   └── genome/index/         # Genome index (STAR or HISAT2)
│
├── results/
│   ├── fastqc/               # FastQC + MultiQC reports
│   ├── trimmed/              # Trimmed reads + reports
│   ├── star/                 # STAR alignment outputs
│   ├── hisat2/               # HISAT2 alignment outputs
│   ├── counts/               # Gene counts (featureCounts)
│   └── deseq2/               # Differential expression results
│
├── logs/                     # Log files for each step
├── samples.csv               # Metadata: sample_id,condition
├── sra_list.txt              # List of SRA accessions
├── _STARtmp/                 # Temporary STAR build files (ignore in Git)
└── README.md                 # Project documentation

```

---

## 🧬 Input Data

Public RNA-seq dataset: **GSE40419 (lung adenocarcinoma vs. normal lung tissue)**

* Raw reads downloaded from NCBI SRA (e.g., `SRR8571929`, `SRR8571930`, `SRR8571931`).
* Metadata file `samples.csv` specifies conditions:

```csv
sample_id,condition
SRR8571929,tumor
SRR8571930,tumor
SRR8571931,normal
```

---

## ⚙️ Installation

Create the conda environment with all dependencies:

```bash
conda env create -f environment.yml
conda activate rnaseq
```

Tools used:

* [FastQC](https://www.bioinformatics.babraham.ac.uk/projects/fastqc/)
* [MultiQC](https://multiqc.info/)
* [fastp](https://github.com/OpenGene/fastp)
* [STAR](https://github.com/alexdobin/STAR) (or HISAT2 for low-RAM setups)
* [featureCounts](http://bioinf.wehi.edu.au/featureCounts/)
* [R + DESeq2](https://bioconductor.org/packages/release/bioc/html/DESeq2.html)

---


## 🚀 Workflow Overview

1. **Download SRA files**

   ```bash
   bash 01_download_sra.sh
   ```

2. **Convert SRA → FASTQ**

   ```bash
   bash 02_sra2fastQ.sh
   ```

3. **Raw read QC**

   ```bash
   bash 03_read_QC.sh
   ```

4. **Trim adapters + QC**

   ```bash
   bash 04_trim_fastQC.sh
   ```

5. **Build genome index**

   * STAR (needs >32 GB RAM):

     ```bash
     bash 05_build_STAR_index.sh
     ```
   * HISAT2 (lighter):

     ```bash
     bash 05a_HISAT2.sh
     ```

6. **Align samples**

   ```bash
   bash 06_align_samples.sh
   ```

7. **Quantification (featureCounts)**

   ```bash
   featureCounts -T 8 -p -a data/genome/gencode.v38.annotation.gtf \
     -o results/counts/featureCounts.txt results/star/*.bam
   ```

8. **Differential expression (DESeq2 in R)**

   ```bash
   Rscript scripts/run_deseq2.R results/counts/featureCounts.txt samples.csv results/deseq2
   ```

---

## 📊 Output

* **QC reports**: FastQC, MultiQC, fastp
* **Alignments**: Sorted BAM + STAR/HISAT2 logs
* **Counts**: `featureCounts.txt` (gene counts matrix)
* **DE results** (in `results/deseq2/`):

  * DEG table (`DE_results.csv`)
  * PCA plot (`PCA.png`)
  * Volcano plot (`volcano.png`)
  * Heatmap (`top20_heatmap.png`)

---

## 📌 Notes

* Reference: **GENCODE v38 (GRCh38)** FASTA + GTF
* If using STAR: recommend **prebuilt index** if RAM < 32 GB
* Mixed read lengths are supported (use appropriate `sjdbOverhang` when building STAR index)
* Temporary STAR build files (`_STARtmp/`) should be **ignored in Git**

---

## 🔮 Next Steps

* Convert scripts into a **Nextflow pipeline**
* Add **unit tests** with a toy dataset
* Add CI/CD workflow to auto-test pipeline on GitHub Actions
