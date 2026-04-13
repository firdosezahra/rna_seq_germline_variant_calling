mkdir -p ~/variantcall/result/alignment

for f in ~/variantcall/result/trim/*_trimmed.fq.gz; do
    # Extract sample name (e.g., SRR15274421_BMMC)
    sample=$(basename "$f" _trimmed.fq.gz)
    
    echo "Processing $sample..."
    
    STAR --runThreadN 32 \
    --genomeDir ~/variantcall/reference/star_index_chr9 \
    --readFilesIn "$f" \
    --readFilesCommand zcat \
    --outFileNamePrefix ~/variantcall/result/alignment/${sample}_ \
    --outSAMtype BAM SortedByCoordinate \
    --outSAMattributes Standard
done

