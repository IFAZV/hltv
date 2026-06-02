-- =====================================
-- StarLadder Budapest Major 2025 — 总决赛 (GF) 选手小局数据
-- Vitality vs FaZe · 地图：Nuke / Dust2 / Inferno / Overpass
-- 依赖：insert_team_data、insert_tournament_data、insert_matches_playoffs_data
--        player_match_stat 表须已精简为 kill, death, kast, adr, swing, rating
-- kast 存整数（百分比四舍五入）；swing 存百分比数值（如 +0.66% → 0.66）
-- =====================================

DECLARE @tid_vit INT = (SELECT tid FROM team WHERE tname = N'Vitality');
DECLARE @tid_faze INT = (SELECT tid FROM team WHERE tname = N'FaZe');
DECLARE @tournament_id INT = (
    SELECT TOP 1 tournament_id FROM tournament
    WHERE tournament_name = N'StarLadder Budapest Major 2025'
);
DECLARE @match_id INT;

IF @tid_vit IS NULL OR @tid_faze IS NULL OR @tournament_id IS NULL
BEGIN
    RAISERROR(N'请先执行 insert_team_data.sql、insert_tournament_data.sql', 16, 1);
    RETURN;
END

SELECT @match_id = m.match_id
FROM [matches] m
WHERE m.tournament_id = @tournament_id
  AND m.match_stage = N'GF'
  AND m.tid1 = @tid_vit
  AND m.tid2 = @tid_faze
  AND m.match_time = '2025-12-09 20:00:00';

IF @match_id IS NULL
BEGIN
    RAISERROR(N'未找到总决赛：请先执行 insert_matches_playoffs_data.sql', 16, 1);
    RETURN;
END

-- ── 1) 补齐决赛十人（insert_player_data 原先仅有 ZywOo / Spinx）──
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = N'mezii')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT N'mezii', N'United Kingdom', NULL, 1.10, @tid_vit;

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = N'ropz')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT N'ropz', N'Estonia', NULL, 1.12, @tid_vit;

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = N'flameZ')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT N'flameZ', N'France', NULL, 1.08, @tid_vit;

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = N'ZywOo')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT N'ZywOo', N'France', NULL, 1.35, @tid_vit;

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = N'apEX')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT N'apEX', N'France', NULL, 0.95, @tid_vit;

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = N'karrigan')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT N'karrigan', N'Denmark', NULL, 0.90, @tid_faze;

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = N'Twistzz')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT N'Twistzz', N'Canada', NULL, 1.05, @tid_faze;

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = N'jcobbb')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT N'jcobbb', N'Poland', NULL, 1.00, @tid_faze;

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = N'frozen')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT N'frozen', N'Latvia', NULL, 1.08, @tid_faze;

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = N'broky')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT N'broky', N'Latvia', NULL, 1.02, @tid_faze;

-- 归属校正（若选手已存在但 tid 不对）
UPDATE player SET tid = @tid_vit  WHERE pname IN (N'mezii', N'ropz', N'flameZ', N'ZywOo', N'apEX');
UPDATE player SET tid = @tid_faze WHERE pname IN (N'karrigan', N'Twistzz', N'jcobbb', N'frozen', N'broky');
UPDATE player SET country = N'United Kingdom' WHERE pname = N'mezii';

-- ── 2) 清空该场已有选手小局 ──
DELETE pms
FROM player_match_stat pms
WHERE pms.match_id = @match_id;

-- ── 3) 小局数据（map_name, pname, kill, death, kast, adr, swing, rating）──
CREATE TABLE #gf_pms (
    map_name   VARCHAR(50) NOT NULL,
    pname      NVARCHAR(80) NOT NULL,
    [kill]     INT NOT NULL,
    death      INT NOT NULL,
    kast       INT NOT NULL,
    adr        FLOAT NOT NULL,
    swing      FLOAT NOT NULL,
    rating     FLOAT NOT NULL
);

INSERT INTO #gf_pms (map_name, pname, [kill], death, kast, adr, swing, rating) VALUES
-- Nuke
(N'Nuke', N'mezii',    12, 13, 68, 52.9,  0.66,  1.05),
(N'Nuke', N'ropz',     14, 16, 68, 85.2, -2.44,  0.97),
(N'Nuke', N'flameZ',   12, 18, 53, 72.9, -1.76,  0.92),
(N'Nuke', N'ZywOo',    11, 13, 68, 67.3, -1.57,  0.83),
(N'Nuke', N'apEX',      7, 14, 58, 56.5, -6.78,  0.59),
(N'Nuke', N'karrigan', 18, 12, 74, 98.8,  2.31,  1.56),
(N'Nuke', N'Twistzz',  18, 10, 74, 93.2,  3.42,  1.50),
(N'Nuke', N'jcobbb',   16, 11, 68, 81.9,  0.69,  1.33),
(N'Nuke', N'frozen',   11, 10, 90, 60.9,  4.94,  1.26),
(N'Nuke', N'broky',    11, 13, 90, 59.1,  0.54,  0.95),
-- Dust2
(N'Dust2', N'mezii',    13,  6, 88,  96.4,  9.76, 1.70),
(N'Dust2', N'ZywOo',    17,  8, 69, 107.2,  4.87, 1.60),
(N'Dust2', N'flameZ',   12,  9, 75,  72.1,  7.47, 1.43),
(N'Dust2', N'ropz',     10,  9, 63,  64.4, -1.03, 0.94),
(N'Dust2', N'apEX',      9, 12, 75,  63.3, -0.65, 0.80),
(N'Dust2', N'frozen',   16, 11, 69,  97.9,  2.68, 1.45),
(N'Dust2', N'broky',    12, 11, 63,  91.1,  1.05, 1.24),
(N'Dust2', N'Twistzz',   6, 14, 56,  63.2, -3.71, 0.78),
(N'Dust2', N'jcobbb',    5, 13, 44,  36.5, -7.92, 0.47),
(N'Dust2', N'karrigan',  3, 13, 44,  18.4,-12.52, 0.27),
-- Inferno
(N'Inferno', N'mezii',    23,  8, 82,  89.0, 11.28, 2.00),
(N'Inferno', N'ropz',     14, 14, 77,  83.6,  3.77, 1.30),
(N'Inferno', N'ZywOo',    16, 12, 82,  56.8,  0.16, 1.06),
(N'Inferno', N'flameZ',   11, 16, 68,  68.6, -1.32, 0.83),
(N'Inferno', N'apEX',      7, 16, 73,  54.7, -5.90, 0.58),
(N'Inferno', N'frozen',   14, 15, 68,  93.2, -0.03, 1.12),
(N'Inferno', N'broky',    18, 15, 77,  69.1, -1.71, 1.10),
(N'Inferno', N'jcobbb',   11, 13, 91,  68.8, -1.38, 0.98),
(N'Inferno', N'karrigan', 12, 17, 77,  54.8, -2.89, 0.90),
(N'Inferno', N'Twistzz',  11, 12, 77,  47.6, -2.46, 0.74),
-- Overpass
(N'Overpass', N'ropz',     22,  7, 93, 144.1, 18.78, 2.89),
(N'Overpass', N'ZywOo',    14,  6, 87,  85.9,  5.49, 1.70),
(N'Overpass', N'apEX',     11,  8, 87,  77.9,  6.18, 1.57),
(N'Overpass', N'flameZ',    9,  9, 73,  54.1,  3.74, 1.17),
(N'Overpass', N'mezii',     6,  6, 80,  49.9, -2.55, 0.98),
(N'Overpass', N'frozen',   12, 11, 73,  75.7, -4.20, 0.90),
(N'Overpass', N'Twistzz',   8, 13, 53,  49.7, -5.76, 0.66),
(N'Overpass', N'karrigan',  6, 12, 53,  62.3, -3.95, 0.62),
(N'Overpass', N'broky',     6, 11, 67,  68.5, -6.00, 0.56),
(N'Overpass', N'jcobbb',    4, 15, 47,  41.4,-11.73, 0.38);

DECLARE @map_name VARCHAR(50);
DECLARE @pname NVARCHAR(80);
DECLARE @kill INT;
DECLARE @death INT;
DECLARE @kast INT;
DECLARE @adr FLOAT;
DECLARE @swing FLOAT;
DECLARE @rating FLOAT;
DECLARE @stat_id INT;
DECLARE @pid INT;

DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
    SELECT map_name, pname, [kill], death, kast, adr, swing, rating
    FROM #gf_pms;

OPEN cur;
FETCH NEXT FROM cur INTO @map_name, @pname, @kill, @death, @kast, @adr, @swing, @rating;

WHILE @@FETCH_STATUS = 0
BEGIN
    SELECT @stat_id = stat_id
    FROM match_stat
    WHERE match_id = @match_id AND map_name = @map_name;

    IF @stat_id IS NULL
    BEGIN
        RAISERROR(N'缺少 match_stat：match_id=%d map=%s（请确认 insert_matches_playoffs_data 已执行）', 16, 1, @match_id, @map_name);
        RETURN;
    END

    SELECT @pid = pid FROM player WHERE pname = @pname;

    IF @pid IS NULL
    BEGIN
        RAISERROR(N'选手不存在：%s', 16, 1, @pname);
        RETURN;
    END

    INSERT INTO player_match_stat (match_id, stat_id, pid, [kill], death, kast, adr, swing, rating)
    VALUES (@match_id, @stat_id, @pid, @kill, @death, @kast, @adr, @swing, @rating);

    FETCH NEXT FROM cur INTO @map_name, @pname, @kill, @death, @kast, @adr, @swing, @rating;
END

CLOSE cur;
DEALLOCATE cur;
DROP TABLE #gf_pms;

-- 校验
SELECT m.match_id, m.match_stage, ms.map_name, p.pname, t.tname,
       pms.[kill], pms.death, pms.kast, pms.adr, pms.swing, pms.rating
FROM player_match_stat pms
JOIN match_stat ms ON ms.stat_id = pms.stat_id
JOIN [matches] m ON m.match_id = pms.match_id
JOIN player p ON p.pid = pms.pid
JOIN team t ON t.tid = p.tid
WHERE pms.match_id = @match_id
ORDER BY ms.stat_id, pms.rating DESC;

SELECT COUNT(*) AS gf_player_stat_count
FROM player_match_stat
WHERE match_id = @match_id;
