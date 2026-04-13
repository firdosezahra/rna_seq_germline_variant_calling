mamba install -c bioconda snpeff

# Download the database (only needs to be done once)
snpEff download -v GRCh38.99

for vcf in ~/variantcall/result/filtered_vcf/*_filtered.vcf; do
    sample=$(basename "$vcf" _filtered.vcf)
    
    echo "Annotating variants for $sample with increased memory..."
    
    # -Xmx12g tells Java it can use up to 12GB of RAM
    snpEff -Xmx12g ann -v -stats ~/variantcall/result/annotated/${sample}_summary.html \
        GRCh38.99 "$vcf" > ~/variantcall/result/annotated/${sample}_annotated.vcf
done

