#reference files source: [https://asia.ensembl.org/Homo_sapiens/Info/Index

mkdir -p ~/variantcall/reference

wget -P ~/variantcall/reference/ https://ftp.ensembl.org/pub/release-115/fasta/homo_sapiens/dna/Homo_sapiens.GRCh38.dna.chromosome.9.fa.gz

gunzip ~/variantcall/reference/Homo_sapiens.GRCh38.dna.chromosome.9.fa.gz

wget -P ~/variantcall/reference/ https://ftp.ensembl.org/pub/release-115/gtf/homo_sapiens/Homo_sapiens.GRCh38.115.gtf.gz

gunzip ~/variantcall/reference/Homo_sapiens.GRCh38.115.gtf.gz
