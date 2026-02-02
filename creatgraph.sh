source ./config.sh
source ./dataset.sh
> creat.log
echo "===================================== START ========================================" >> creat.log
echo "${DATA_HOME}">> creat.log
echo "${database_name}" >>creat.log
for graph in "${dataset[@]}"; do
    echo "Creat graph: ${graph}" >> creat.log
    graph_name="$graph"
    graph_v_path="${DATA_HOME}/v_${graph}.csv"
    graph_e_path="${DATA_HOME}/e_${graph}.csv"
    echo "${graph_v_path} ${graph_e_paht} " >>creat.log
    vname="v_${graph_name}"
    ename="e_${graph_name}"
    if [ -f "${graph_v_path}" ]; then
    # 替换 SQL 文件中的变量并执行
        #graph_v_path=$(echo "${graph_v_path}" | sed 's/-/_/g')
        #graph_e_path=$(echo "${graph_e_path}" | sed 's/-/_/g')
        graph_name=$(echo "${graph_name}" | sed 's/-/_/g')
        vname=$(echo "${vname}" | sed 's/-/_/g')
        ename=$(echo "${ename}" | sed 's/-/_/g')
        echo "${graph_v_path}"
        sed -e "s|@graph_name|${graph_name}|g" \
        -e "s|@graph_e_path|${graph_e_path}|g" \
        -e "s|@graph_v_path|${graph_v_path}|g" \
        -e "s|@vname|${vname}|g" \
        -e "s|@ename|${ename}|g" "${SQLpath}/creat_graph.sql" > "temp.sql"
        (gsql -d ${database_name} -f temp.sql) >>creat.log
        echo "===================================== Next Graph ========================================" >> creat.log
    fi
done
echo "===================================== END ========================================" >> creat.log