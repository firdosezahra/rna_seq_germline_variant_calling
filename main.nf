nextflow.enable.dsl = 2

params.reads     = "data/*_{1,2}.fastq.gz"
params.star_index = "ref/star_index"
params.fasta     = "ref/genome.fa"        // needs .fai and .dict alongside
params.known_sites = "ref/dbsnp.vcf.gz"   // optional, for annotation
params.outdir    = "results"

process STAR_ALIGN {
    tag "$sample"
    cpus 8
    publishDir "${params.outdir}/star", mode: 'copy'

    input:
    tuple val(sample), path(reads)
    path index

    output:
    tuple val(sample), path("${sample}.Aligned.sortedByCoord.out.bam")

    script:
    """
    STAR --runThreadN ${task.cpus} \
         --genomeDir ${index} \
         --readFilesIn ${reads[0]} ${reads[1]} \
         --readFilesCommand zcat \
         --twopassMode Basic \
         --outSAMtype BAM SortedByCoordinate \
         --outSAMattrRGline ID:${sample} SM:${sample} PL:ILLUMINA LB:${sample} \
         --outFileNamePrefix ${sample}.
    """
}

process MARK_DUPLICATES {
    tag "$sample"
    publishDir "${params.outdir}/markdup", mode: 'copy'

    input:
    tuple val(sample), path(bam)

    output:
    tuple val(sample), path("${sample}.markdup.bam"), path("${sample}.markdup.bai")

    script:
    """
    gatk MarkDuplicates -I ${bam} -O ${sample}.markdup.bam \
        -M ${sample}.metrics.txt --CREATE_INDEX true
    """
}

process SPLIT_N_CIGAR {
    tag "$sample"

    input:
    tuple val(sample), path(bam), path(bai)
    path fasta
    path fai
    path dict

    output:
    tuple val(sample), path("${sample}.split.bam"), path("${sample}.split.bai")

    script:
    """
    gatk SplitNCigarReads -R ${fasta} -I ${bam} -O ${sample}.split.bam
    """
}

process HAPLOTYPECALLER {
    tag "$sample"
    cpus 4
    publishDir "${params.outdir}/vcf", mode: 'copy'

    input:
    tuple val(sample), path(bam), path(bai)
    path fasta
    path fai
    path dict

    output:
    tuple val(sample), path("${sample}.raw.vcf.gz"), path("${sample}.raw.vcf.gz.tbi")

    script:
    """
    gatk HaplotypeCaller -R ${fasta} -I ${bam} \
        --dont-use-soft-clipped-bases true \
        --standard-min-confidence-threshold-for-calling 20 \
        -O ${sample}.raw.vcf.gz
    """
}

process FILTER_VARIANTS {
    tag "$sample"
    publishDir "${params.outdir}/vcf", mode: 'copy'

    input:
    tuple val(sample), path(vcf), path(tbi)
    path fasta
    path fai
    path dict

    output:
    tuple val(sample), path("${sample}.filtered.vcf.gz"), path("${sample}.filtered.vcf.gz.tbi")

    script:
    """
    gatk VariantFiltration -R ${fasta} -V ${vcf} \
        --window 35 --cluster 3 \
        --filter-name "FS" --filter-expression "FS > 30.0" \
        --filter-name "QD" --filter-expression "QD < 2.0" \
        -O ${sample}.filtered.vcf.gz
    """
}

workflow {
    reads_ch = Channel.fromFilePairs(params.reads, checkIfExists: true)
    index    = file(params.star_index)
    fasta    = file(params.fasta)
    fai      = file("${params.fasta}.fai")
    dict     = file(params.fasta.replaceAll(/\.fa(sta)?$/, '.dict'))

    aligned  = STAR_ALIGN(reads_ch, index)
    marked   = MARK_DUPLICATES(aligned)
    split    = SPLIT_N_CIGAR(marked, fasta, fai, dict)
    called   = HAPLOTYPECALLER(split, fasta, fai, dict)
    FILTER_VARIANTS(called, fasta, fai, dict)
}
