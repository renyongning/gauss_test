\c ldbc
BEGIN;
update e_datagen_7_7_zf set startlabelid='v_datagen_7_7_zf'::regclass::oid;
update e_datagen_7_7_zf set endlabelid='v_datagen_7_7_zf'::regclass::oid;
COMMIT;
BEGIN;
update e_datagen_7_5_fb set startlabelid='v_datagen_7_5_fb'::regclass::oid;
update e_datagen_7_5_fb set endlabelid='v_datagen_7_5_fb'::regclass::oid;
COMMIT;
BEGIN;
update e_kgs set startlabelid='v_kgs'::regclass::oid;
update e_kgs set endlabelid='v_kgs'::regclass::oid;
COMMIT;
\q