## 使用脚本测试 ldbc算子流程
### 图算子准备
cd contrib/ldbc<br>
make<br>
maken install<br>
进入数据库<br>
create extension ldbc;
### 配置数据集：
1.将数据集转化成ldbc需要的格式命名为"v_{graphname}.csv","e_graphname.csv",格式如下
- e_graphname.csv
```
startid,startlabelid,endid,endlabelid,properties
0,1,1,1,"{""weight"": ""1""}"
1,1,0,1,"{""weight"": ""1""}"
0,1,2,1,"{""weight"": ""0.142857""}"
2,1,0,1,"{""weight"": ""0.142857""}"
0,1,3,1,"{""weight"": ""0.166667""}"
3,1,0,1,"{""weight"": ""0.166667""}"
0,1,5,1,"{""weight"": ""0.0526316""}"
5,1,0,1,"{""weight"": ""0.0526316""}"
0,1,6,1,"{""weight"": ""1""}"
```
其中startlabelid和endlabelid全部为0或1
- v_graphname.csv
```
id,properties
0,null
1,null
2,null
3,null
4,null
5,null
6,null
7,null
8,null
```
脚本参考data_process.py
2.修改config.sh
```
DATA_HOME="/home/humx/data" #数据目录
outputpath="${HOME}/testoutput" #结果输出目录
SQLpath="${HOME}/helmdb_test/SQL" #指令目录
database_name="ldbc" #存放图数据的数据库
auto_load=false #是否需要自动导入内存
```
3.修改dataset.sh为想要使用的图名，要与文件名中的graphname相同
```
dataset=("datagen-7_7-zf" "datagen-7_5-fb" "datagen-7_8-zf" "dota-league")
```
### 创建数据集
修改并执行SQL/changelabel.sql中的指令,例如：
```
BEGIN;
update e_datagen_7_7_zf set startlabelid='v_datagen_7_7_zf'::regclass::oid;
update e_datagen_7_7_zf set endlabelid='v_datagen_7_7_zf'::regclass::oid;
COMMIT;
```
运行
```
./creatgraph.sh > ./creat.log 2.&1 &
gsql -d ldbc -f ./SQL/change_label.sql > ./creat.log 2>&1 &
```
### 查看数据集状态
select * from mm_gaph;
select * from mm_label;
### 运行测试
#### 脚本自动导入内存
- 运行前不需要打开数据库
- 修改testgraph.sh中的两个字典为graphname:graphid和graphname:vnodeid,注意graphnam中 '-' 要换为'_',如：
```
#运行select * from mm_graph;得到图名称以及对应的图编号,填入graphid
#运行select * from mm_label; 得到vnode编号，填入edgeid(这里edgeid应该为v表内容)
declare -A graphid=(["dota_league"]=32771)
declare -A edgeid=(["dota_league"]=32787)
```
- 修改config.sh中的auto_load为true
- 运行./teshgraph.sh
#### 手动开启数据库并导入内存
- 使用gs_ctl start -D $HOME/gauss/data -l $HOME/gauss/log/gausslog2启动helmdb
- gsql -d {databasename} -c "select * from load_graph(graphoid);"
- 修改testgraph.sh中的两个字典为graphname:graphid和graphname:vnodeid,注意graphnam中 '-' 要换为'_',如：
```
#运行select * from mm_graph;得到图名称以及对应的图编号,填入graphid
#运行select * from mm_label; 得到vnode编号，填入edgeid(这里edgeid应该为v表内容)
declare -A graphid=(["dota_league"]=32771)
declare -A edgeid=(["dota_league"]=32787)
```
- 修改config.sh中的auto_load为false
- 运行./teshgraph.sh
