-- 若已按旧脚本建表且含 display_name，执行本脚本删除该列
USE hltv;
GO

IF COL_LENGTH('dbo.[user]', 'display_name') IS NOT NULL
BEGIN
    ALTER TABLE dbo.[user] DROP COLUMN display_name;
END
GO
