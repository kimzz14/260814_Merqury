kmer=$1
threadN=120

# TODO: 실제 9-cell HiFi read 경로/파일명(확장자 제외)으로 수정
readDir=/path/to/hifi_reads
readIDs=(cell1 cell2 cell3 cell4 cell5 cell6 cell7 cell8 cell9)

if [ -z "${kmer}" ]; then
    echo "Error: The variable 'kmer' is empty."
    exit 1
fi

if [ ! -d "k${kmer}" ]; then
    mkdir "k${kmer}"
fi

for readID in "${readIDs[@]}"; do
    meryl \
        k=${kmer} \
        threads=${threadN} \
        count \
        ${readDir}/${readID}.fastq.gz \
        output k${kmer}/read-${readID}.meryl \
        1> k${kmer}/read-${readID}.meryl.log \
        2> k${kmer}/read-${readID}.meryl.err
done
