## 使用脚本测试opengauss ldbc算子流程
### 配置数据集：
1.将数据集转化成ldbc需要的格式命名为"v_{graphname}.csv","e_graphname.csv"
2.修改config.sh
```
DATA_HOME="/home/humx/data" #数据目录
outputpath="${HOME}/testoutput" #结果输出目录
SQLpath="${HOME}/gauss_test/SQL" #指令目录
database_name="ldbc" #存放图数据的数据库
```
3.修改dataset.sh为想要使用的图名，要与文件名中的graphname相同
### 创建数据集
运行creategraph.sh
修改并执行SQL/changelabel.sql中的指令
```
./creatgraph.sh > ./creat.log 2.&1 &
gsql -d ldbc -f ./SQL/change_label.sql > ./creat.log 2>&1 &
```
### 导入内存
在数据库中运行select * from load_graph(@graphid);命令
### 运行测试
```
declare -A graphid=(["dota_league"]=32771)
declare -A edgeid=(["dota_league"]=32787)
```
图和v表（注意edge因该时labkind为v的表对应）的oid改为本地的oid
运行./teshgraph.sh