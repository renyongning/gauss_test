\c ldbc
BEGIN;
update e_datagen_7_8_zf set startlabelid='v_datagen_7_8_zf'::regclass::oid;
update e_datagen_7_8_zf set endlabelid='v_datagen_7_8_zf'::regclass::oid;
COMMIT;
\q