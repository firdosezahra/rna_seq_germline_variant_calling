mamba create -n trim python=3.12 trim-galore fastqc -c bioconda -c conda-forge -y

mamba activate trim

mkdir -p ~/variantcall/result/trim

for f1 in ~/variantcall/input/*.fastq.gz; do trim_galore --fastqc --gzip --cores 8 --output_dir ~/variantcall/result/trim/ "$f1"; done

