mamba install -c bioconda gatk4 -y

mkdir -p ~/variantcall/result/processed

for bam in ~/variantcall/result/alignment/*.bam; do
    sample=$(basename "$bam" _Aligned.sortedByCoord.out.bam)
    
    echo "Processing $sample: Adding Read Groups & Marking Duplicates..."
    
    # Add Read Groups
    gatk AddOrReplaceReadGroups \
        -I "$bam" \
        -O ~/variantcall/result/processed/${sample}_rg.bam \
        -RGID 4 -RGLB lib1 -RGPL ILLUMINA -RGPU unit1 -RGSM "$sample"
    
    # Mark Duplicates
    gatk MarkDuplicates \
        -I ~/variantcall/result/processed/${sample}_rg.bam \
        -O ~/variantcall/result/processed/${sample}_dedup.bam \
        -M ~/variantcall/result/processed/${sample}_metrics.txt \
        --CREATE_INDEX true
done


gatk CreateSequenceDictionary \
-R ~/variantcall/reference/Homo_sapiens.GRCh38.dna.chromosome.9.fa \
-O ~/variantcall/reference/Homo_sapiens.GRCh38.dna.chromosome.9.dict

for bam in ~/variantcall/result/processed/*_dedup.bam; do
    sample=$(basename "$bam" _dedup.bam)
    
    echo "Running SplitNCigarReads for $sample..."
    
    gatk SplitNCigarReads \
        -R ~/variantcall/reference/Homo_sapiens.GRCh38.dna.chromosome.9.fa \
        -I "$bam" \
        -O ~/variantcall/result/processed/${sample}_split.bam
done

for bam in ~/variantcall/result/processed/*_split.bam; do
    samtools index -@ 32 "$bam"
done
