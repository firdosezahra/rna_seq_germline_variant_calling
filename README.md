# Germline Variant Calling – ABL1 Gene Analysis

## Overview
This project implements a complete germline variant calling pipeline using RNA-Seq data. The workflow processes raw sequencing data through quality control, alignment, variant calling, filtering, and functional annotation. The final analysis focuses on identifying and interpreting variants in the ABL1 gene, which is clinically relevant in multiple genetic and cancer-related contexts.

## Objectives
- Perform germline variant calling using RNA-Seq data
- Identify inherited variants present in the sample
- Extract and analyze variants in the ABL1 gene
- Annotate variants to assess potential biological impact

## Dataset
- Source: NCBI SRA
- Sample type: Single sample analysis (no tumor-normal comparison)
- Data format: FASTQ → BAM → VCF

## Tools and Environment

### Bioinformatics Tools
- FastQC, MultiQC – Quality control
- Trim Galore / fastp – Read trimming
- STAR / HISAT2 – Alignment
- SAMtools – BAM processing
- GATK HaplotypeCaller – Germline variant calling
- SnpEff, SnpSift – Variant annotation

### Environment
- Linux (Ubuntu / WSL)
- Conda / Mamba

## Pipeline Workflow
1. Quality control using FastQC
2. Adapter and quality trimming
3. Alignment to reference genome
4. BAM processing
   - Sorting
   - Indexing
   - MarkDuplicates
   - AddOrReplaceReadGroups
5. RNA-specific processing using SplitNCigarReads
6. Germline variant calling using GATK HaplotypeCaller
7. Variant filtering
8. Variant annotation using SnpEff
9. Extraction of ABL1 gene variants

## Key Command (HaplotypeCaller)
gatk HaplotypeCaller \
  -R reference.fasta \
  -I sample.bam \
  -O germline.vcf

## Output Structure
results/
├── fastqc_reports/
├── trimmed/
├── alignment/
├── sorted_bam/
├── filtered_vcf/
├── annotated_vcf/
└── ABL1_mutations_summary.tsv

## ABL1 Gene Analysis
Variants were extracted from the annotated VCF file using SnpSift. The resulting file contains genomic positions, reference and alternate alleles, gene names, predicted effects, and impact annotations.

## Results and Interpretation

### Variant Summary
A total of 1556 variants were analyzed, with multiple variants mapping to the ABL1 gene region. Several positions show clustered variants, indicating potential variation hotspots or regions with higher sequencing coverage.

### Variant Types
The dataset contains single nucleotide variants (SNVs), including substitutions such as T→A and A→G. These represent inherited genetic variations.

### Annotation Status
Protein-level annotation fields (such as amino acid changes) are largely missing or unassigned. This suggests that many variants may be:
- Located in non-coding regions
- Poorly annotated due to database limitations
- Of low predicted functional impact

### Biological Relevance
ABL1 encodes a tyrosine kinase protein involved in cell growth and differentiation. While somatic mutations in ABL1 are strongly associated with leukemia, germline variants may contribute to baseline genetic variation or predisposition.

The variants identified in this analysis represent germline variations present in the sample rather than tumor-specific mutations.

## Limitations
- RNA-Seq based variant calling is influenced by gene expression levels and splicing
- Incomplete functional annotation limits interpretation
- No filtering against population databases such as gnomAD
- RNA-based calling may miss variants in lowly expressed genes

## Future Improvements
- Add variant filtering using population databases (gnomAD)
- Include functional prediction tools such as SIFT and PolyPhen
- Perform validation using DNA-based sequencing data
- Extend analysis to multiple samples for population-level insights

## Conclusion
This project demonstrates an end-to-end implementation of a germline variant calling pipeline using RNA-Seq data. The analysis identified multiple variants in the ABL1 gene, providing insight into inherited genetic variation. The workflow serves as a foundation for further functional and comparative genomic analysis.
