\c ldbc
BEGIN;
select * from load_graph(@graphid);
COMMIT;
\q