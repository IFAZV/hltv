-- =====================================
-- StarLadder Budapest Major 2025 — 传奇组 Stage 3 (S3) 瑞士轮
-- 依赖：insert_team_data.sql、insert_tournament_data.sql
-- 共 33 场（表内 BO1×20 + BO3×13；按时间顺序）
-- tid1/tid2 = 左队/右队；BO1 大局 1:0/0:1，BO3 为系列赛局分（左:右）
-- match_stage = S3（传奇组瑞士轮）
-- 含 match_stat 小局比分（BO1 单图；BO3 最多三图）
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
  AND (m.match_stage = N'S3' OR m.match_stage LIKE N'S3 %');

DELETE ms
FROM match_stat ms
INNER JOIN [matches] m ON m.match_id = ms.match_id
WHERE m.tournament_id = @tournament_id
  AND (m.match_stage = N'S3' OR m.match_stage LIKE N'S3 %');

DELETE FROM [matches]
WHERE tournament_id = @tournament_id
  AND (match_stage = N'S3' OR match_stage LIKE N'S3 %');

CREATE TABLE #s3 (
    seq           INT NOT NULL,
    match_time    DATETIME NOT NULL,
    match_round   NVARCHAR(50) NOT NULL,
    left_name     NVARCHAR(80) NOT NULL,
    right_name    NVARCHAR(80) NOT NULL,
    team1_point   INT NOT NULL,
    team2_point   INT NOT NULL,
    winner_name   NVARCHAR(80) NOT NULL,
    bo_n          INT NOT NULL,
    map1_name     VARCHAR(50) NULL,
    map1_r1       INT NULL,
    map1_r2       INT NULL,
    map2_name     VARCHAR(50) NULL,
    map2_r1       INT NULL,
    map2_r2       INT NULL,
    map3_name     VARCHAR(50) NULL,
    map3_r1       INT NULL,
    map3_r2       INT NULL
);

INSERT INTO #s3 (seq, match_time, match_round, left_name, right_name, team1_point, team2_point, winner_name, bo_n,
    map1_name, map1_r1, map1_r2, map2_name, map2_r1, map2_r2, map3_name, map3_r1, map3_r2) VALUES
-- Round 1（BO1）
( 1, '2025-12-03 20:00:00', N'Round 1', N'MOUZ', N'PARIVISION', 16, 14, N'MOUZ', 1, N'Overpass', 16, 14, NULL, NULL, NULL, NULL, NULL, NULL),
( 2, '2025-12-03 20:00:00', N'Round 1', N'Imperial', N'The MongolZ', 16, 14, N'Imperial', 1, N'Dust2', 16, 14, NULL, NULL, NULL, NULL, NULL, NULL),
( 3, '2025-12-03 20:30:00', N'Round 1', N'Passion UA', N'G2', 8, 13, N'G2', 1, N'Mirage', 8, 13, NULL, NULL, NULL, NULL, NULL, NULL),
( 4, '2025-12-03 20:30:00', N'Round 1', N'Spirit', N'Liquid', 13, 8, N'Spirit', 1, N'Train', 13, 8, NULL, NULL, NULL, NULL, NULL, NULL),
( 5, '2025-12-03 21:05:00', N'Round 1', N'paiN', N'3DMAX', 13, 10, N'paiN', 1, N'Nuke', 13, 10, NULL, NULL, NULL, NULL, NULL, NULL),
( 6, '2025-12-03 21:10:00', N'Round 1', N'Vitality', N'FaZe', 7, 13, N'FaZe', 1, N'Nuke', 7, 13, NULL, NULL, NULL, NULL, NULL, NULL),
( 7, '2025-12-03 21:25:00', N'Round 1', N'B8', N'Falcons', 13, 10, N'B8', 1, N'Ancient', 13, 10, NULL, NULL, NULL, NULL, NULL, NULL),
( 8, '2025-12-03 21:25:00', N'Round 1', N'FURIA', N'Natus Vincere', 13, 2, N'FURIA', 1, N'Nuke', 13, 2, NULL, NULL, NULL, NULL, NULL, NULL),
-- Round 2（BO1）
( 9, '2025-12-03 21:30:00', N'Round 2', N'paiN', N'G2', 7, 13, N'G2', 1, N'Dust2', 7, 13, NULL, NULL, NULL, NULL, NULL, NULL),
(10, '2025-12-03 21:35:00', N'Round 2', N'FURIA', N'Imperial', 13, 5, N'FURIA', 1, N'Dust2', 13, 5, NULL, NULL, NULL, NULL, NULL, NULL),
(11, '2025-12-03 21:45:00', N'Round 2', N'FaZe', N'Spirit', 5, 13, N'Spirit', 1, N'Dust2', 5, 13, NULL, NULL, NULL, NULL, NULL, NULL),
(12, '2025-12-03 22:00:00', N'Round 2', N'MOUZ', N'B8', 13, 6, N'MOUZ', 1, N'Overpass', 13, 6, NULL, NULL, NULL, NULL, NULL, NULL),
(13, '2025-12-03 22:00:00', N'Round 2', N'3DMAX', N'Vitality', 4, 13, N'Vitality', 1, N'Nuke', 4, 13, NULL, NULL, NULL, NULL, NULL, NULL),
(14, '2025-12-03 22:05:00', N'Round 2', N'Passion UA', N'Falcons', 5, 13, N'Falcons', 1, N'Nuke', 5, 13, NULL, NULL, NULL, NULL, NULL, NULL),
(15, '2025-12-03 22:10:00', N'Round 2', N'Liquid', N'The MongolZ', 9, 13, N'The MongolZ', 1, N'Inferno', 9, 13, NULL, NULL, NULL, NULL, NULL, NULL),
(16, '2025-12-03 22:10:00', N'Round 2', N'PARIVISION', N'Natus Vincere', 6, 13, N'Natus Vincere', 1, N'Ancient', 6, 13, NULL, NULL, NULL, NULL, NULL, NULL),
-- Round 3
(17, '2025-12-04 16:30:00', N'Round 3 (2:0组)', N'MOUZ', N'Spirit', 1, 2, N'Spirit', 3, N'Mirage', 5, 13, N'Train', 13, 10, N'Overpass', 11, 13),
(18, '2025-12-04 16:30:00', N'Round 3 (2:0组)', N'FURIA', N'G2', 2, 0, N'FURIA', 3, N'Inferno', 13, 6, N'Overpass', 13, 10, NULL, NULL, NULL),
(19, '2025-12-04 16:30:00', N'Round 3 (1:1组)', N'FaZe', N'The MongolZ', 7, 13, N'The MongolZ', 1, N'Mirage', 7, 13, NULL, NULL, NULL, NULL, NULL, NULL),
(20, '2025-12-04 16:30:00', N'Round 3 (1:1组)', N'B8', N'Vitality', 2, 13, N'Vitality', 1, N'Inferno', 2, 13, NULL, NULL, NULL, NULL, NULL, NULL),
(21, '2025-12-04 16:35:00', N'Round 3 (1:1组)', N'Imperial', N'Falcons', 1, 13, N'Falcons', 1, N'Mirage', 1, 13, NULL, NULL, NULL, NULL, NULL, NULL),
(22, '2025-12-04 16:35:00', N'Round 3 (1:1组)', N'paiN', N'Natus Vincere', 8, 13, N'Natus Vincere', 1, N'Dust2', 8, 13, NULL, NULL, NULL, NULL, NULL, NULL),
(23, '2025-12-04 17:00:00', N'Round 3 (0:2组)', N'Passion UA', N'Liquid', 2, 0, N'Passion UA', 3, N'Train', 13, 11, N'Mirage', 13, 10, NULL, NULL, NULL),
(24, '2025-12-04 17:15:00', N'Round 3 (0:2组)', N'PARIVISION', N'3DMAX', 1, 2, N'3DMAX', 3, N'Dust2', 16, 12, N'Inferno', 8, 13, N'Ancient', 8, 13),
-- Round 4
(25, '2025-12-05 17:00:00', N'Round 4 (2:1组)', N'Natus Vincere', N'Vitality', 0, 2, N'Vitality', 3, N'Inferno', 11, 13, N'Train', 11, 13, NULL, NULL, NULL),
(26, '2025-12-05 17:15:00', N'Round 4 (2:1组)', N'MOUZ', N'Falcons', 2, 1, N'MOUZ', 3, N'Mirage', 11, 13, N'Inferno', 13, 6, N'Nuke', 13, 10),
(27, '2025-12-05 17:30:00', N'Round 4 (2:1组)', N'G2', N'The MongolZ', 0, 2, N'The MongolZ', 3, N'Ancient', 4, 13, N'Dust2', 6, 13, NULL, NULL, NULL),
(28, '2025-12-05 18:00:00', N'Round 4 (1:2组)', N'B8', N'paiN', 2, 0, N'B8', 3, N'Dust2', 19, 16, N'Ancient', 16, 12, NULL, NULL, NULL),
(29, '2025-12-05 18:30:00', N'Round 4 (1:2组)', N'Passion UA', N'Imperial', 2, 0, N'Passion UA', 3, N'Inferno', 13, 8, N'Dust2', 13, 10, NULL, NULL, NULL),
(30, '2025-12-05 19:15:00', N'Round 4 (1:2组)', N'3DMAX', N'FaZe', 0, 2, N'FaZe', 3, N'Dust2', 6, 13, N'Inferno', 5, 13, NULL, NULL, NULL),
-- Round 5
(31, '2025-12-06 13:00:00', N'Round 5 (2:2组)', N'B8', N'Natus Vincere', 0, 2, N'Natus Vincere', 3, N'Ancient', 4, 13, N'Train', 14, 16, NULL, NULL, NULL),
(32, '2025-12-06 14:00:00', N'Round 5 (2:2组)', N'FaZe', N'Passion UA', 2, 0, N'FaZe', 3, N'Overpass', 13, 11, N'Mirage', 13, 11, NULL, NULL, NULL),
(33, '2025-12-06 15:00:00', N'Round 5 (2:2组)', N'G2', N'Falcons', 1, 2, N'Falcons', 3, N'Ancient', 13, 9, N'Inferno', 4, 13, N'Dust2', 10, 13);

DECLARE @left_name NVARCHAR(80);
DECLARE @right_name NVARCHAR(80);
DECLARE @winner_name NVARCHAR(80);
DECLARE @team1_point INT;
DECLARE @team2_point INT;
DECLARE @bo_n INT;
DECLARE @match_time DATETIME;
DECLARE @match_round NVARCHAR(50);
DECLARE @map1_name VARCHAR(50);
DECLARE @map1_r1 INT;
DECLARE @map1_r2 INT;
DECLARE @map2_name VARCHAR(50);
DECLARE @map2_r1 INT;
DECLARE @map2_r2 INT;
DECLARE @map3_name VARCHAR(50);
DECLARE @map3_r1 INT;
DECLARE @map3_r2 INT;

DECLARE @tid1 INT;
DECLARE @tid2 INT;
DECLARE @winner_tid INT;
DECLARE @match_id INT;
DECLARE @map_win_tid INT;

DECLARE cur CURSOR LOCAL FAST_FORWARD FOR
    SELECT match_time, match_round, left_name, right_name, team1_point, team2_point, winner_name, bo_n,
           map1_name, map1_r1, map1_r2, map2_name, map2_r1, map2_r2, map3_name, map3_r1, map3_r2
    FROM #s3
    ORDER BY seq;

OPEN cur;
FETCH NEXT FROM cur INTO
    @match_time, @match_round, @left_name, @right_name, @team1_point, @team2_point, @winner_name, @bo_n,
    @map1_name, @map1_r1, @map1_r2, @map2_name, @map2_r1, @map2_r2, @map3_name, @map3_r1, @map3_r2;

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

    IF @bo_n = 1
    BEGIN
        IF @winner_name = @left_name
            SELECT @team1_point = 1, @team2_point = 0;
        ELSE
            SELECT @team1_point = 0, @team2_point = 1;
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
            @match_time, @bo_n, N'S3', 2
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

    FETCH NEXT FROM cur INTO
        @match_time, @match_round, @left_name, @right_name, @team1_point, @team2_point, @winner_name, @bo_n,
        @map1_name, @map1_r1, @map1_r2, @map2_name, @map2_r1, @map2_r2, @map3_name, @map3_r1, @map3_r2;
END

CLOSE cur;
DEALLOCATE cur;
DROP TABLE #s3;

-- 校验
SELECT m.match_id, m.match_time, m.match_stage, m.bo_n,
       m.team1_point, m.team2_point, m.status,
       t1.tname AS left_team, t2.tname AS right_team, tw.tname AS winner
FROM [matches] m
JOIN team t1 ON t1.tid = m.tid1
JOIN team t2 ON t2.tid = m.tid2
JOIN team tw ON tw.tid = m.winner_tid
WHERE m.tournament_id = @tournament_id AND m.match_stage = N'S3'
ORDER BY m.match_time, m.match_id;

SELECT COUNT(*) AS s3_match_count
FROM [matches]
WHERE tournament_id = @tournament_id AND match_stage = N'S3';

SELECT m.match_id, t1.tname AS left_team, t2.tname AS right_team,
       ms.map_name, ms.team1_round, ms.team2_round, tw.tname AS map_winner
FROM match_stat ms
JOIN [matches] m ON m.match_id = ms.match_id
JOIN team t1 ON t1.tid = m.tid1
JOIN team t2 ON t2.tid = m.tid2
LEFT JOIN team tw ON tw.tid = ms.winning_tid
WHERE m.tournament_id = @tournament_id AND m.match_stage = N'S3'
ORDER BY m.match_time, m.match_id, ms.stat_id;

SELECT COUNT(*) AS s3_mapstat_count
FROM match_stat ms
JOIN [matches] m ON m.match_id = ms.match_id
WHERE m.tournament_id = @tournament_id AND m.match_stage = N'S3';
