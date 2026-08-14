##################################################################################
# 실행 전 체크리스트 (외부 서버에서)
#   1) 아래 명령으로 최종 염색체 수준 assembly fasta 심볼릭 링크 생성
#        ln -s /실제/경로/final_assembly.fa assembly.fa
#   2) pipe/meryl-count.sh 안의 readDir / readIDs(9개 cell)를 실제 경로/파일명으로 수정
#   3) best_k.sh로 게놈 크기 기반 권장 k 확인 후 아래 KMER 값 조정 (기본값 21)
##################################################################################

source 00.export_path.sh

# 1) 게놈 크기를 넣어 권장 k-mer 크기 확인 (아래 KMER 값을 이 결과에 맞게 조정)
#sh pipe/best_k.sh <genome_size_bp>

KMER=21

# 2) 9-cell HiFi read 각각 meryl DB 생성 (pipe/meryl-count.sh 안의 readDir/readIDs 먼저 수정)
sh pipe/meryl-count.sh ${KMER}

# 3) 9개 DB를 하나로 병합
sh pipe/meryl-union-sum.sh ${KMER}

# 4) 최종 표준유전체(assembly.fa) QV 계산
sh pipe/merqury.sh ${KMER}

#resize plot
#sh pipe/merqury-plot.sh
