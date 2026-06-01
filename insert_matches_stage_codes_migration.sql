-- 统一 match_stage 为英文简码（与 S1/S2/S3 同风格）
-- S1 S2 S3 = 瑞士轮 Stage 1-3 | QF = 四分之一决赛 | SF = 半决赛 | GF = 总决赛(BO5)
-- 执行一次即可；重跑各 stage insert 脚本前可先执行本文件

UPDATE [matches] SET match_stage = N'S1' WHERE match_stage LIKE N'S1 %';
UPDATE [matches] SET match_stage = N'S2' WHERE match_stage LIKE N'S2 %';
UPDATE [matches] SET match_stage = N'S3' WHERE match_stage LIKE N'S3 %';
UPDATE [matches] SET match_stage = N'QF' WHERE match_stage = N'四分之一决赛';
UPDATE [matches] SET match_stage = N'SF' WHERE match_stage = N'半决赛';
UPDATE [matches] SET match_stage = N'GF' WHERE match_stage = N'总决';

SELECT match_stage, COUNT(*) AS cnt
FROM [matches]
GROUP BY match_stage
ORDER BY match_stage;
