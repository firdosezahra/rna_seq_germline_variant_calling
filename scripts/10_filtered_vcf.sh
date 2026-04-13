mkdir -p ~/variantcall/result/filtered_vcf

for vcf in ~/variantcall/result/vcf/*.vcf.gz; do
    sample=$(basename "$vcf" .vcf.gz)
    
    echo "Filtering variants for $sample..."
    
    gatk VariantFiltration \
        -R ~/variantcall/reference/Homo_sapiens.GRCh38.dna.chromosome.9.fa \
        -V "$vcf" \
        -O ~/variantcall/result/filtered_vcf/${sample}_filtered.vcf \
        --window 35 --cluster 3 \
        --filter-name "FS" --filter-expression "FS > 30.0" \
        --filter-name "QD" --filter-expression "QD < 2.0"
done
