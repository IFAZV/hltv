-- =====================================
-- StarLadder Budapest Major 2025 — 季后赛 Playoffs
-- 依赖：insert_team_data.sql、insert_tournament_data.sql
-- 共 7 场（BO3×6，BO5×1）
-- tid1/tid2 = 左队/右队；BO3/BO5 为系列赛局分（左:右）
-- match_stage = QF / SF / GF
-- 含 match_stat 小局比分（地图回合分，来源 HLTV / Liquipedia 赛果）
-- Windows sqlcmd 建议: chcp 65001 & sqlcmd ... -f 65001 -i insert_matches_playoffs_data.sql
-- =====================================

DECLARE @tournament_id INT = (
    SELECT TOP 1 tournament_id FROM tournament
    WHERE tournament_name = N'StarLadder Budapest Major 2025'
);

IF @tournament_id IS NULL
BEGIN
    RAISERROR(N'请先执行 insert_tournament_data.sql', 16, 1);
    RETURN;
END

IF EXISTS (
    SELECT 1 FROM sys.columns
    WHERE object_id = OBJECT_ID(N'[matches]') AND name = N'match_time' AND is_nullable = 0
)
BEGIN
    ALTER TABLE [matches] ALTER COLUMN match_time DATETIME NULL;
END
GO

DECLARE @tournament_id INT = (
    SELECT TOP 1 tournament_id FROM tournament
    WHERE tournament_name = N'StarLadder Budapest Major 2025'
);

DELETE pms
FROM player_match_stat pms
INNER JOIN match_stat ms ON ms.stat_id = pms.stat_id
INNER JOIN [matches] m ON m.match_id = ms.match_id
WHERE m.tournament_id = @tournament_id
  AND m.match_stage IN (N'QF', N'SF', N'GF')
  AND m.match_time >= '2025-12-07' AND m.match_time < '2025-12-10';

DELETE ms
FROM match_stat ms
INNER JOIN [matches] m ON m.match_id = ms.match_id
WHERE m.tournament_id = @tournament_id
  AND m.match_stage IN (N'QF', N'SF', N'GF')
  AND m.match_time >= '2025-12-07' AND m.match_time < '2025-12-10';

DELETE FROM [matches]
WHERE tournament_id = @tournament_id
  AND match_stage IN (N'QF', N'SF', N'GF')
  AND match_time >= '2025-12-07' AND match_time < '2025-12-10';

CREATE TABLE #po (
    seq           INT NOT NULL,
    match_time    DATETIME NOT NULL,
    left_name     NVARCHAR(80) NOT NULL,
    right_name    NVARCHAR(80) NOT NULL,
    team1_point   INT NOT NULL,
    team2_point   INT NOT NULL,
    winner_name   NVARCHAR(80) NOT NULL,
    bo_n          INT NOT NULL,
    match_stage   NVARCHAR(10) NOT NULL,
    map1_name     VARCHAR(50) NULL,
    map1_r1       INT NULL,
    map1_r2       INT NULL,
    map2_name     VARCHAR(50) NULL,
    map2_r1       INT NULL,
    map2_r2       INT NULL,
    map3_name     VARCHAR(50) NULL,
    map3_r1       INT NULL,
    map3_r2       INT NULL,
    map4_name     VARCHAR(50) NULL,
    map4_r1       INT NULL,
    map4_r2       INT NULL
);

INSERT INTO #po (seq, match_time, left_name, right_name, team1_point, team2_point, winner_name, bo_n, match_stage,
    map1_name, map1_r1, map1_r2, map2_name, map2_r1, map2_r2, map3_name, map3_r1, map3_r2, map4_name, map4_r1, map4_r2) VALUES
-- QF
(1, '2025-12-07 20:00:00', N'Spirit', N'Falcons', 2, 0, N'Spirit', 3, N'QF',
    N'Nuke', 13, 4, N'Dust2', 16, 12, NULL, NULL, NULL, NULL, NULL, NULL),
(2, '2025-12-07 20:30:00', N'Vitality', N'The MongolZ', 2, 0, N'Vitality', 3, N'QF',
    N'Mirage', 13, 5, N'Dust2', 13, 4, NULL, NULL, NULL, NULL, NULL, NULL),
(3, '2025-12-07 21:30:00', N'FURIA', N'Natus Vincere', 1, 2, N'Natus Vincere', 3, N'QF',
    N'Mirage', 5, 13, N'Inferno', 16, 13, N'Train', 3, 13, NULL, NULL, NULL),
(4, '2025-12-07 22:00:00', N'MOUZ', N'FaZe', 0, 2, N'FaZe', 3, N'QF',
    N'Nuke', 11, 13, N'Inferno', 2, 13, NULL, NULL, NULL, NULL, NULL, NULL),
-- SF
(5, '2025-12-08 20:00:00', N'Spirit', N'Vitality', 0, 2, N'Vitality', 3, N'SF',
    N'Mirage', 17, 19, N'Dust2', 8, 13, NULL, NULL, NULL, NULL, NULL, NULL),
(6, '2025-12-08 21:00:00', N'Natus Vincere', N'FaZe', 1, 2, N'FaZe', 3, N'SF',
    N'Ancient', 13, 5, N'Nuke', 11, 13, N'Inferno', 8, 13, NULL, NULL, NULL),
-- GF (BO5)
(7, '2025-12-09 20:00:00', N'Vitality', N'FaZe', 3, 1, N'Vitality', 5, N'GF',
    N'Nuke', 6, 13, N'Dust2', 13, 3, N'Inferno', 13, 9, N'Overpass', 13, 2);

DECLARE @left_name NVARCHAR(80);
DECLARE @right_name NVARCHAR(80);
DECLARE @winner_name NVARCHAR(80);
DECLARE @team1_point INT;
DECLARE @team2_point INT;
DECLARE @bo_n INT;
DECLARE @match_time DATETIME;
DECLARE @match_stage NVARCHAR(10);
DECLARE @map1_name VARCHAR(50);
DECLARE @map1_r1 INT;
DECLARE @map1_r2 INT;
DECLARE @map2_name VARCHAR(50);
DECLARE @map2_r1 INT;
DECLARE @map2_r2 INT;
DECLARE @map3_name VARCHAR(50);
DECLARE @map3_r1 INT;
DECLARE @map3_r2 INT;
DECLARE @map4_name VARCHAR(50);
DECLARE @map4_r1 INT;
DECLARE @map4_r2 INT;

DECLARE @tid1 INT;
DECLARE @tid2 INT;
DECLARE @winner_tid INT;
DECLARE @match_id INT;
DECLARE @map_win_tid INT;

DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
    SELECT match_time, left_name, right_name, team1_point, team2_point, winner_name, bo_n, match_stage,
           map1_name, map1_r1, map1_r2, map2_name, map2_r1, map2_r2, map3_name, map3_r1, map3_r2,
           map4_name, map4_r1, map4_r2
    FROM #po
    ORDER BY seq;

OPEN cur;
FETCH NEXT FROM cur INTO
    @match_time, @left_name, @right_name, @team1_point, @team2_point, @winner_name, @bo_n, @match_stage,
    @map1_name, @map1_r1, @map1_r2, @map2_name, @map2_r1, @map2_r2, @map3_name, @map3_r1, @map3_r2,
    @map4_name, @map4_r1, @map4_r2;

WHILE @@FETCH_STATUS = 0
BEGIN
    SELECT @tid1 = tid FROM team WHERE tname = @left_name;
    SELECT @tid2 = tid FROM team WHERE tname = @right_name;
    SELECT @winner_tid = tid FROM team WHERE tname = @winner_name;

    IF @tid1 IS NULL OR @tid2 IS NULL OR @winner_tid IS NULL
    BEGIN
        RAISERROR(N'队伍不存在：%s / %s / 胜者 %s', 16, 1, @left_name, @right_name, @winner_name);
        RETURN;
    END

    IF @winner_tid NOT IN (@tid1, @tid2)
    BEGIN
        RAISERROR(N'胜者不在对阵双方：%s vs %s，胜者 %s', 16, 1, @left_name, @right_name, @winner_name);
        RETURN;
    END

    IF NOT EXISTS (
        SELECT 1 FROM [matches]
        WHERE tournament_id = @tournament_id
          AND tid1 = @tid1 AND tid2 = @tid2
          AND match_time = @match_time
    )
    BEGIN
        INSERT INTO [matches] (
            tournament_id, tid1, tid2, team1_point, team2_point, winner_tid,
            match_time, bo_n, match_stage, status
        )
        VALUES (
            @tournament_id, @tid1, @tid2, @team1_point, @team2_point, @winner_tid,
            @match_time, @bo_n, @match_stage, 2
        );
    END

    SELECT @match_id = match_id
    FROM [matches]
    WHERE tournament_id = @tournament_id
      AND tid1 = @tid1 AND tid2 = @tid2
      AND match_time = @match_time;

    IF @map1_name IS NOT NULL
       AND NOT EXISTS (SELECT 1 FROM match_stat WHERE match_id = @match_id AND map_name = @map1_name)
    BEGIN
        SET @map_win_tid = CASE WHEN @map1_r1 > @map1_r2 THEN @tid1 WHEN @map1_r1 < @map1_r2 THEN @tid2 ELSE NULL END;
        INSERT INTO match_stat (match_id, map_name, team1_round, team2_round, winning_tid)
        VALUES (@match_id, @map1_name, @map1_r1, @map1_r2, @map_win_tid);
    END

    IF @map2_name IS NOT NULL
       AND NOT EXISTS (SELECT 1 FROM match_stat WHERE match_id = @match_id AND map_name = @map2_name)
    BEGIN
        SET @map_win_tid = CASE WHEN @map2_r1 > @map2_r2 THEN @tid1 WHEN @map2_r1 < @map2_r2 THEN @tid2 ELSE NULL END;
        INSERT INTO match_stat (match_id, map_name, team1_round, team2_round, winning_tid)
        VALUES (@match_id, @map2_name, @map2_r1, @map2_r2, @map_win_tid);
    END

    IF @map3_name IS NOT NULL
       AND NOT EXISTS (SELECT 1 FROM match_stat WHERE match_id = @match_id AND map_name = @map3_name)
    BEGIN
        SET @map_win_tid = CASE WHEN @map3_r1 > @map3_r2 THEN @tid1 WHEN @map3_r1 < @map3_r2 THEN @tid2 ELSE NULL END;
        INSERT INTO match_stat (match_id, map_name, team1_round, team2_round, winning_tid)
        VALUES (@match_id, @map3_name, @map3_r1, @map3_r2, @map_win_tid);
    END

    IF @map4_name IS NOT NULL
       AND NOT EXISTS (SELECT 1 FROM match_stat WHERE match_id = @match_id AND map_name = @map4_name)
    BEGIN
        SET @map_win_tid = CASE WHEN @map4_r1 > @map4_r2 THEN @tid1 WHEN @map4_r1 < @map4_r2 THEN @tid2 ELSE NULL END;
        INSERT INTO match_stat (match_id, map_name, team1_round, team2_round, winning_tid)
        VALUES (@match_id, @map4_name, @map4_r1, @map4_r2, @map_win_tid);
    END

    FETCH NEXT FROM cur INTO
        @match_time, @left_name, @right_name, @team1_point, @team2_point, @winner_name, @bo_n, @match_stage,
        @map1_name, @map1_r1, @map1_r2, @map2_name, @map2_r1, @map2_r2, @map3_name, @map3_r1, @map3_r2,
        @map4_name, @map4_r1, @map4_r2;
END

CLOSE cur;
DEALLOCATE cur;
DROP TABLE #po;

-- 校验
SELECT m.match_id, m.match_time, m.match_stage, m.bo_n,
       m.team1_point, m.team2_point,
       t1.tname AS left_team, t2.tname AS right_team, tw.tname AS winner
FROM [matches] m
JOIN team t1 ON t1.tid = m.tid1
JOIN team t2 ON t2.tid = m.tid2
JOIN team tw ON tw.tid = m.winner_tid
WHERE m.tournament_id = @tournament_id
  AND m.match_stage IN (N'QF', N'SF', N'GF')
  AND m.match_time >= '2025-12-07' AND m.match_time < '2025-12-10'
ORDER BY m.match_time;

SELECT COUNT(*) AS playoffs_match_count
FROM [matches]
WHERE tournament_id = @tournament_id
  AND match_stage IN (N'QF', N'SF', N'GF')
  AND match_time >= '2025-12-07' AND match_time < '2025-12-10';

SELECT m.match_id, m.match_stage, t1.tname AS left_team, t2.tname AS right_team,
       ms.map_name, ms.team1_round, ms.team2_round, tw.tname AS map_winner
FROM match_stat ms
JOIN [matches] m ON m.match_id = ms.match_id
JOIN team t1 ON t1.tid = m.tid1
JOIN team t2 ON t2.tid = m.tid2
LEFT JOIN team tw ON tw.tid = ms.winning_tid
WHERE m.tournament_id = @tournament_id
  AND m.match_stage IN (N'QF', N'SF', N'GF')
  AND m.match_time >= '2025-12-07' AND m.match_time < '2025-12-10'
ORDER BY m.match_time, m.match_id, ms.stat_id;

SELECT COUNT(*) AS playoffs_mapstat_count
FROM match_stat ms
JOIN [matches] m ON m.match_id = ms.match_id
WHERE m.tournament_id = @tournament_id
  AND m.match_stage IN (N'QF', N'SF', N'GF')
  AND m.match_time >= '2025-12-07' AND m.match_time < '2025-12-10';
