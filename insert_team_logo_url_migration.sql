-- 统一 logo_url 为 images/team/ 前缀（已有库执行一次）
-- 依赖：team 表 logo_url 原为 images/xxx.png

UPDATE team
SET logo_url = REPLACE(logo_url, 'images/', 'images/team/')
WHERE logo_url LIKE 'images/%'
  AND logo_url NOT LIKE 'images/team/%';

-- Budapest Major 赛事宣传图
UPDATE tournament
SET photo_url = N'images/tournament/StarLadder Budapest Major 2025.webp'
WHERE tournament_name = N'StarLadder Budapest Major 2025';

SELECT tid, tname, logo_url FROM team ORDER BY point DESC;
SELECT tournament_id, tournament_name, photo_url FROM tournament;
