\c ldbc
\timing
select * from gpu_pagerank(@graphid, @iteration, @damping);
\q

