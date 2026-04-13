mamba install -c bioconda samtools -y

for bam in ~/variantcall/result/alignment/*.bam; do samtools index -@ 32 "$bam"; done

samtools faidx ~/variantcall/reference/Homo_sapiens.GRCh38.dna.chromosome.9.fa

