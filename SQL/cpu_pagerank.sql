\c ldbc
\timing
select * from cpu_pagerank(@graphid, @iteration, @damping);
\q
