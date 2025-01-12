\c ldbc
BEGIN;
CREATE GRAPH @graph_name(@vname VLABEL,@ename ELABEL);
COPY @ename FROM '@graph_e_path' DELIMITER ',' CSV HEADER;
COPY @vname FROM '@graph_v_path' DELIMITER ',' CSV HEADER;
COMMIT;
\q