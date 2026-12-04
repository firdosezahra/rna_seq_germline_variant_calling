# RNA-seq Germline Variant Calling: ABL1 Gene Analysis

End-to-end germline variant calling from RNA-seq data, with annotation and extraction of variants in the **ABL1** gene. The repository contains the analysis workflow and a Nextflow (DSL2) implementation of the core variant-calling steps.

## Objectives
- Call germline variants from RNA-seq data using GATK best practices
- Annotate variants to assess predicted functional impact
- Extract and interpret variants in the ABL1 gene

## Dataset
- Source: NCBI SRA
- Single-sample analysis (no tumour-normal comparison)
- Data flow: FASTQ → BAM → VCF

## Tools
| Step | Tool |
|---|---|
| Quality control | FastQC, MultiQC |
| Trimming | Trim Galore / fastp |
| Alignment | STAR / HISAT2 |
| BAM processing | SAMtools, Picard / GATK |
| Variant calling | GATK HaplotypeCaller |
| Annotation | SnpEff, SnpSift |

Environment: Linux (Ubuntu / WSL), Conda / Mamba.

## Workflow
1. Quality control (FastQC, MultiQC)
2. Adapter and quality trimming
3. Alignment to the reference genome
4. BAM processing: sorting, indexing, MarkDuplicates, AddOrReplaceReadGroups
5. SplitNCigarReads (RNA-specific handling of spliced reads)
6. Variant calling with GATK HaplotypeCaller
7. Variant filtering
8. Annotation with SnpEff
9. ABL1 variant extraction with SnpSift

## Nextflow Pipeline
`main.nf` implements the core of this workflow in Nextflow DSL2:

STAR (2-pass) → MarkDuplicates → SplitNCigarReads → HaplotypeCaller → VariantFiltration

**Requirements:** Nextflow, Conda or Docker, a STAR index, and a reference FASTA with `.fai` and `.dict` files.

**Run:**
```bash
nextflow run main.nf -profile conda \
  --reads "data/*_{1,2}.fastq.gz" \
  --star_index ref/star_index \
  --fasta ref/genome.fa \
  --outdir results
```

**Status:** QC, trimming, and SnpEff annotation were performed in the manual analysis and are not yet included in the Nextflow script. The Nextflow workflow has not yet been validated on a full dataset.

## Repository Structure
```
├── main.nf                  # Nextflow pipeline
├── nextflow.config          # Conda / Docker profiles
├── envs/
│   └── rnaseq_variants.yml  # Conda environment
└── README.md
```

## Results

### Variant summary
1,556 variants were analysed, with multiple variants mapping to the ABL1 gene region. Several positions show clustered variants, which may reflect variation hotspots or regions of higher coverage.

### Variant types
The variants are single nucleotide variants (SNVs), for example T→A and A→G substitutions, representing inherited variation in the sample.

### Annotation
Protein-level annotations (amino acid changes) are largely missing or unassigned. This suggests many variants are in non-coding regions, poorly annotated, or of low predicted impact.

### Biological relevance
ABL1 encodes a tyrosine kinase involved in cell growth and differentiation. Somatic ABL1 alterations are strongly linked to leukaemia, whereas the variants here are germline and reflect baseline genetic variation in the sample, not tumour-specific mutations.

## Limitations
- RNA-seq variant calling depends on gene expression levels and splicing
- Variants in lowly expressed genes may be missed
- Incomplete functional annotation limits interpretation
- No filtering against population databases (e.g. gnomAD)

## Future Improvements
- Filter against gnomAD allele frequencies
- Add functional prediction (SIFT, PolyPhen)
- Validate against DNA-based sequencing data
- Extend to multiple samples
- Add QC, trimming, and annotation steps to the Nextflow pipeline

## Conclusion
This project demonstrates an end-to-end germline variant calling workflow from RNA-seq data, identifying variants in ABL1 and providing a foundation for population-level filtering, functional prediction, and multi-sample analysis.
