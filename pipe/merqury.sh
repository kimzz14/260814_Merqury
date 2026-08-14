kmer=$1

if [ -z "${kmer}" ]; then
    echo "Error: The variable 'kmer' is empty."
    exit 1
fi

if [ ! -d "k${kmer}/merqury" ]; then
    mkdir "k${kmer}/merqury"
fi

cd k${kmer}/merqury

# 최종 염색체 수준 표준유전체 1개에 대한 QV 계산 (2-genome 비교 아님)
merqury.sh \
    ../read-all.meryl \
    ../../assembly.fa \
    merqury \
    1> ../merqury.log \
    2> ../merqury.err
