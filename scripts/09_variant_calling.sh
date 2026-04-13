mkdir -p ~/variantcall/result/vcf

for bam in ~/variantcall/result/processed/*_split.bam; do
    sample=$(basename "$bam" _split.bam)
    
    echo "Calling variants for $sample..."
    
    gatk --java-options "-Xmx16G" HaplotypeCaller \
        -R ~/variantcall/reference/Homo_sapiens.GRCh38.dna.chromosome.9.fa \
        -I "$bam" \
        -O ~/variantcall/result/vcf/${sample}.vcf.gz \
        -L 9 \
        --dont-use-soft-clipped-bases \
        --standard-min-confidence-threshold-for-calling 20.0
done
