##################################################################################
#
# 외부 고성능 서버에서 최초 1회 실행:
#
# conda create -n merqury_v1.4.1 -y
# source activate merqury_v1.4.1
# conda install -c bioconda -c conda-forge merqury -y
#   -> bioconda::meryl (v1.4.2), bioconda::merqury (v1.4.1) 설치됨
#
# 설치 확인:
# meryl --version
# merqury.sh 2>&1 | head -1
#
##################################################################################

source activate merqury_v1.4.1
