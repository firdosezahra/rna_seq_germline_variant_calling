mkdir -p ~/variantcall/reference/star_index_chr9

mamba insatll -c bioconda star -y

STAR --runThreadN 32 \
--runMode genomeGenerate \
--genomeDir ~/variantcall/reference/star_index_chr9 \
--genomeFastaFiles ~/variantcall/reference/Homo_sapiens.GRCh38.dna.chromosome.9.fa \
--sjdbGTFfile ~/variantcall/reference/Homo_sapiens.GRCh38.115.gtf \
--sjdbOverhang 124 \
--genomeSAindexNbases 12
