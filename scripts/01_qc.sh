#Project ID : GSE180965

mkdir -p ~/variantcall/dataset
cd ~/variantcall/dataset

# Run this inside ~/variantcall/dataset
for gsm in $(cat gsm_list.txt); do
    echo "Processing $gsm..."
    # Get the SRR ID
    SRR=$(srapath $gsm 2>/dev/null | grep -o 'SRR[0-9]*' | head -n 1)
    
    if [ -n "$SRR" ]; then
        echo "Downloading $SRR..."
        aws s3 cp s3://sra-pub-run-odp/sra/$SRR/$SRR . --no-sign-request
    else
        echo "Could not find SRR for $gsm"
    fi
done

mkdir -p ~/variantcall/input

# Convert all downloaded SRR files to FASTQ
for f in SRR*; do
    echo "Processing $f..."
    fasterq-dump --split-files "$f" -O ~/variantcall/input
done


# Rename PBMC samples (SRR152745xx series)
for f in SRR152745*; do
    mv "$f" "${f%.fastq.gz}_PBMC.fastq.gz"
done

# Rename BMMC samples (SRR152744xx series)
for f in SRR152744*; do
    mv "$f" "${f%.fastq.gz}_BMMC.fastq.gz"
done

#create a mamba environment 
mamba create -n var 
mamba activate var

#FastQC
mamba install -c bioconda fastqc -y
mkdir -p ~/variantcall/result/fastqc
fastqc ~/variantcall/input/*.fastq.gz -o ~/variantcall/result/fastqc

#MultiQC
mamba install -c bioconda multiqc -y
mkdir -p ~/variantcall/result/multiqc
multiqc ~/variantcall/result/fastqc -o ~/variantcall/result/multiqc

