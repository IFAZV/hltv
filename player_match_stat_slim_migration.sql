-- =====================================
-- player_match_stat 精简：仅保留 kill, death, kast, adr, swing, rating
-- 已有库执行一次（SQL Server）
-- 新建库请直接用 hltv-sqlserver.sql
-- =====================================

IF COL_LENGTH('player_match_stat', 'kd') IS NOT NULL
    ALTER TABLE player_match_stat DROP COLUMN kd;

IF COL_LENGTH('player_match_stat', 'mks') IS NOT NULL
    ALTER TABLE player_match_stat DROP COLUMN mks;

IF COL_LENGTH('player_match_stat', 'one_vs_x') IS NOT NULL
    ALTER TABLE player_match_stat DROP COLUMN one_vs_x;

IF COL_LENGTH('player_match_stat', 'headshot') IS NOT NULL
    ALTER TABLE player_match_stat DROP COLUMN headshot;

IF COL_LENGTH('player_match_stat', 'assist') IS NOT NULL
    ALTER TABLE player_match_stat DROP COLUMN assist;

SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'player_match_stat'
ORDER BY ORDINAL_POSITION;
