\c ldbc
BEGIN;
update e_dota_league set startlabelid='v_dota_league'::regclass::oid;
COMMIT;
\q