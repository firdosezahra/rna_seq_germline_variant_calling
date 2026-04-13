mamba activate var

mkdir -p ~/variantcall/result/post-fastqc

fastqc ~/variantcall/result/trim/*.fq.gz -o ~/variantcall/result/post-fastqc

mkdir -p ~/variantcall/result/post-multiqc

multiqc ~/variantcall/result/post-fastqc -o ~/variantcall/result/post-multiqc
