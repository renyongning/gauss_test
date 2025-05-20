source ./config.sh
source ./dataset.sh
>./test.log
#运行select * from mm_graph;得到图名称以及对应的图编号,填入graphid
#运行select * from mm_label; 得到vnode编号，填入edgeid(这里edgeid应该为v表内容)
declare -A graphid=(["dota_league"]=98564)
declare -A edgeid=(["dota_league"]=98572)
for graphname in "${!graphid[@]}";do
    graph_id=${graphid[${graphname}]}
    edge_id=${edgeid[${graphname}]}
    echo test graph ${graphname}>>./test.log
    echo graphid:${graph_id} >>./test.log
    graph_name="${graphname}"
    #开始导入
    if ($auto_load);then
        gs_ctl start -D $HOME/gauss/data -l $HOME/gauss/log/gausslog2 >> ./test.log 2>&1 #启动进程
    fi
    echo "----start load graph----" >> ./test.log
    echo $(date)>>./test.log
    if ($auto_load);then
        gsql -d ldbc -c "select * from load_graph(${graph_id});" >> ./test.log 2>&1
    fi
    #开始测试
    source read_properties.sh >> ./test.log
    #测试cpu_bfs
    echo "-----cpu_bfs-----">>./test.log
    echo $(date)>>./test.log
    sed -e "s|@graphid|${graphid[${graphname}]}|g" \
    -e "s|@eid|${edgeid[${graphname}]}|g" \
    -e "s|@start|${bfs_id}|g" "${SQLpath}/cpu_bfs.sql" > "temp.sql"
    (gsql -d ${database_name} -f temp.sql) > "${outputpath}/cpu_bfs_${graphname}" 2>&1 #获得测试结果
    #测试cdlp
    echo "----cdlp-----" >>./test.log
    echo $(date)>>./test.log
    sed -e "s|@graphid|${graphid[${graphname}]}|g" \
    -e "s|@iteration|${cdlp_max_it}|g" "${SQLpath}/cpu_cdlp.sql" > "temp.sql"
    (gsql -d ${database_name} -f temp.sql) > "${outputpath}/cpu_cdlp_${graphname}" 2>&1 #获得测试结果
    #测试pagerank
    echo "----pagerank-----" >>./test.log
    echo $(date)>>./test.log
    sed -e "s|@graphid|${graphid[${graphname}]}|g" \
    -e "s|@iteration|${pr_it}|g" \
    -e "s|@damping|${pr_df}|g" "${SQLpath}/cpu_pagerank.sql" > "temp.sql"
    (gsql -d ${database_name} -f temp.sql) > "${outputpath}/cpu_pagerank_${graphname}" 2>&1 #获得测试结果
    #测试wcc
    echo "----wcc-----" >>./test.log
    echo $(date)>>./test.log
    sed -e "s|@graphid|${graphid[${graphname}]}|g" "${SQLpath}/cpu_wcc.sql" > "temp.sql"
    (gsql -d ${database_name} -f temp.sql) > "${outputpath}/cpu_wcc_${graphname}" 2>&1 #获得测试结果

    #测试sssp
    if $weighted; then {
    echo "----sssp-----" >>./test.log
    echo $(date)>>./test.log
    sed -e "s|@start|${sssp_id}|g" \
    -e "s|@eid|${edgeid[${graphname}]}|g" \
    -e "s|@graphid|${graphid[${graphname}]}|g" "${SQLpath}/cpu_sssp.sql" > "temp.sql"
    (gsql -d ${database_name} -f temp.sql) > "${outputpath}/cpu_sssp_${graphname}" 2>&1 #获得测试结果
    } else {
        echo "Doesn't support SSSP algorithm." >>./test.log
        echo $(date)>>./test.log
    }
    fi
    #测试gpu_bfs
    echo "-----gpu_bfs-----">>./test.log
    echo $(date)>>./test.log
    sed -e "s|@graphid|${graphid[${graphname}]}|g" \
    -e "s|@eid|${edgeid[${graphname}]}|g" \
    -e "s|@start|${bfs_id}|g" "${SQLpath}/gpu_bfs.sql" > "temp.sql"
    (gsql -d ${database_name} -f temp.sql) > "${outputpath}/gpu_bfs_${graphname}" 2>&1 #获得测试结果
    #测试cdlp
    echo "----gpu_cdlp-----" >>./test.log
    echo $(date)>>./test.log
    sed -e "s|@graphid|${graphid[${graphname}]}|g" \
    -e "s|@iteration|${cdlp_max_it}|g" \
    -e "s|@direct|${directed}|g" "${SQLpath}/gpu_cdlp.sql" > "temp.sql"
    (gsql -d ${database_name} -f temp.sql) > "${outputpath}/gpu_cdlp_${graphname}" 2>&1 #获得测试结果
    #测试pagerank
    echo "----gpu_pagerank-----" >>./test.log
    echo $(date)>>./test.log
    sed -e "s|@graphid|${graphid[${graphname}]}|g" \
    -e "s|@iteration|${pr_it}|g" \
    -e "s|@damping|${pr_df}|g" "${SQLpath}/gpu_pagerank.sql" > "temp.sql"
    (gsql -d ${database_name} -f temp.sql) > "${outputpath}/gpu_pagerank_${graphname}" 2>&1 #获得测试结果
    #测试wcc
    echo "----gpu_wcc-----" >>./test.log
    echo $(date)>>./test.log
    sed -e "s|@graphid|${graphid[${graphname}]}|g" "${SQLpath}/gpu_wcc.sql" > "temp.sql"
    (gsql -d ${database_name} -f temp.sql) > "${outputpath}/gpu_wcc_${graphname}" 2>&1 #获得测试结果
    
    
    #测试sssp
    if $weighted; then {
    echo "----gpu_sssp-----" >>./test.log
    echo $(date)>>./test.log
    sed -e "s|@start|${sssp_id}|g" \
    -e "s|@eid|${edgeid[${graphname}]}|g" \
    -e "s|@graphid|${graphid[${graphname}]}|g" "${SQLpath}/gpu_sssp.sql" > "temp.sql"
    (gsql -d ${database_name} -f temp.sql) > "${outputpath}/gpu_sssp_${graphname}" 2>&1 #获得测试结果
    } else {
        echo "Doesn't support SSSP algorithm." >>./test.log
        echo $(date)>>./test.log
    }
    fi
    if ($auto_load);then
        #杀死进程
        pid=$(ps -ef|grep /home/renyn/gauss| awk 'NR==1 {print $2}')
        kill ${pid}
        sleep 60
    fi
done
echo "end" >>./test.log
