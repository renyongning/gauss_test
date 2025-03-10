>./load.log
gsql -d ldbc -f /home/renyn/gauss_test/SQL/change_label.sql >./load.log 2>&1
gsql -d ldbc -f /home/renyn/gauss_test/SQL/loadgraph.sql >./load.log 2>&1

