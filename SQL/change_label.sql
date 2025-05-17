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
update e_datagen_7_8_zf set startlabelid='v_datagen_7_8_zf'::regclass::oid;
update e_datagen_7_8_zf set endlabelid='v_datagen_7_8_zf'::regclass::oid;
COMMIT;
BEGIN;
update e_dota_league set startlabelid='v_dota_league'::regclass::oid;
update e_dota_league set endlabelid='v_dota_league'::regclass::oid;
COMMIT;
\q