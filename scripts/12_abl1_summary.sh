mamba install -c bioconda snpsift

# Create a header for your combined results
echo -e "Sample\tChr\tPos\tRef\tAlt\tGene\tEffect\tImpact\tAA_Change" > ~/variantcall/result/ABL1_mutations_summary.tsv

# Loop through annotated files and extract ABL1 data
for vcf in ~/variantcall/result/annotated/*_annotated.vcf; do
    sample=$(basename "$vcf" _annotated.vcf)
    
    # Use SnpSift to extract specific fields
    SnpSift extractFields "$vcf" "CHROM" "POS" "REF" "ALT" "ANN[*].GENE" "ANN[*].EFFECT" "ANN[*].IMPACT" "ANN[*].HGVS_P" \
    | grep "ABL1" | sed "s/^/$sample\t/" >> ~/variantcall/result/ABL1_mutations_summary.tsv
done
