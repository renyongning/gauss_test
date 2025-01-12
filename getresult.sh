#汇总结果
source ./config.sh
source ./dataset.sh
>"${outputpath}/all_result"
cd "${outputpath}"
#得到bfs结果
echo "-----get bfs result----">>"${outputpath}/all_result"
for file in `ls *_bfs_*`; do
    time=$(grep "gsql:temp.sql:3: NOTICE:  CPU BFS cost time:" ${file} | cut -d ':' -f 6)
    echo "file:${file}----time:${time}">>"${outputpath}/all_result"
done
#得到cdlp
echo "-----get cdlp result----">>"${outputpath}/all_result"
for file in `ls *_cdlp_*`; do
    time=$(grep "gsql:temp.sql:3: NOTICE:  CPU CDLP cost time:" ${file} | cut -d ':' -f 6)
    echo "file:${file}----time:${time}">>"${outputpath}/all_result"
done
#得到pagerank
echo "-----get pagerank result----">>"${outputpath}/all_result"
for file in `ls *_pagerank_*`; do
    time=$(grep "gsql:temp.sql:3: NOTICE:  CPU PAGERANK cost time:" ${file} | cut -d ':' -f 6)
    echo "file:${file}----time:${time}">>"${outputpath}/all_result"
done
#得到sssp
echo "-----get sssp result----">>"${outputpath}/all_result"
for file in `ls *_sssp_*`; do
    time=$(grep "gsql:temp.sql:3: NOTICE:  CPU SSSP cost time:" ${file} | cut -d ':' -f 6)
    echo "file:${file}----time:${time}">>"${outputpath}/all_result"
done
#得到wcc
echo "-----get wcc result----">>"${outputpath}/all_result"
for file in `ls *_wcc_*`; do
    time=$(grep "gsql:temp.sql:3: NOTICE:  CPU WCC cost time:" ${file} | cut -d ':' -f 6)
    echo "file:${file}----time:${time}">>"${outputpath}/all_result"
done