genomeSize=$1

if [ -z "${genomeSize}" ]; then
    echo "Usage: sh pipe/best_k.sh <genome_size_bp>"
    echo "  ex) sh pipe/best_k.sh 900000000    # ~900Mb genome"
    exit 1
fi

# merqury 패키지에 포함된 best_k.sh로 권장 k-mer 크기 계산
$MERQURY/best_k.sh ${genomeSize}
