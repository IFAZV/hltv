-- =====================================
-- StarLadder Budapest Major 2025 — Stage 1 (S1) 瑞士轮
-- 依赖：insert_team_data.sql、insert_tournament_data.sql
-- 共 34 场（表内 BO1×20 + BO3×14；按时间顺序）
-- tid1/tid2 = 左队/右队；BO1 大局 1:0/0:1，BO3 为系列赛局分（左:右）
-- match_stage = S1（瑞士轮；季后赛见 QF/SF/GF）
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

-- 清理旧 S1 数据（含小局、选手小局）
DELETE pms
FROM player_match_stat pms
INNER JOIN match_stat ms ON ms.stat_id = pms.stat_id
INNER JOIN [matches] m ON m.match_id = ms.match_id
WHERE m.tournament_id = @tournament_id
  AND (m.match_stage = N'S1' OR m.match_stage LIKE N'S1 %');

DELETE ms
FROM match_stat ms
INNER JOIN [matches] m ON m.match_id = ms.match_id
WHERE m.tournament_id = @tournament_id
  AND (m.match_stage = N'S1' OR m.match_stage LIKE N'S1 %');

DELETE FROM [matches]
WHERE tournament_id = @tournament_id
  AND (match_stage = N'S1' OR match_stage LIKE N'S1 %');

CREATE TABLE #s1 (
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

-- seq, time, round, left, right, p1, p2, winner, bo, maps...
INSERT INTO #s1 (seq, match_time, match_round, left_name, right_name, team1_point, team2_point, winner_name, bo_n,
    map1_name, map1_r1, map1_r2, map2_name, map2_r1, map2_r2, map3_name, map3_r1, map3_r2) VALUES
-- Round 1
( 1, '2025-11-24 20:00:00', N'Round 1', N'B8', N'M80', 11, 13, N'M80', 1, N'Mirage', 11, 13, NULL, NULL, NULL, NULL, NULL, NULL),
( 2, '2025-11-24 20:00:00', N'Round 1', N'Imperial', N'Rare Atom', 13, 11, N'Imperial', 1, N'Dust2', 13, 11, NULL, NULL, NULL, NULL, NULL, NULL),
( 3, '2025-11-24 21:10:00', N'Round 1', N'Legacy', N'FlyQuest', 10, 13, N'FlyQuest', 1, N'Train', 10, 13, NULL, NULL, NULL, NULL, NULL, NULL),
( 4, '2025-11-24 21:10:00', N'Round 1', N'PARIVISION', N'The Huns', 13, 8, N'PARIVISION', 1, N'Mirage', 13, 8, NULL, NULL, NULL, NULL, NULL, NULL),
( 5, '2025-11-24 22:15:00', N'Round 1', N'Ninjas in Pyjamas', N'NRG', 7, 13, N'NRG', 1, N'Overpass', 7, 13, NULL, NULL, NULL, NULL, NULL, NULL),
( 6, '2025-11-24 22:20:00', N'Round 1', N'GamerLegion', N'FluxO', 10, 13, N'FluxO', 1, N'Nuke', 10, 13, NULL, NULL, NULL, NULL, NULL, NULL),
( 7, '2025-11-24 23:15:00', N'Round 1', N'FaZe', N'Lynn Vision', 13, 5, N'FaZe', 1, N'Nuke', 13, 5, NULL, NULL, NULL, NULL, NULL, NULL),
( 8, '2025-11-25 00:30:00', N'Round 1', N'fnatic', N'RED Canids', 16, 14, N'fnatic', 1, N'Ancient', 16, 14, NULL, NULL, NULL, NULL, NULL, NULL),
-- Round 2
( 9, '2025-11-25 03:00:00', N'Round 2', N'Legacy', N'Rare Atom', 13, 6, N'Legacy', 1, N'Dust2', 13, 6, NULL, NULL, NULL, NULL, NULL, NULL),
(10, '2025-11-25 03:15:00', N'Round 2', N'Imperial', N'FlyQuest', 6, 13, N'FlyQuest', 1, N'Inferno', 6, 13, NULL, NULL, NULL, NULL, NULL, NULL),
(11, '2025-11-25 04:00:00', N'Round 2', N'B8', N'The Huns', 13, 11, N'B8', 1, N'Ancient', 13, 11, NULL, NULL, NULL, NULL, NULL, NULL),
(12, '2025-11-25 04:35:00', N'Round 2', N'PARIVISION', N'M80', 9, 13, N'M80', 1, N'Mirage', 9, 13, NULL, NULL, NULL, NULL, NULL, NULL),
(13, '2025-11-25 05:05:00', N'Round 2', N'GamerLegion', N'RED Canids', 6, 13, N'RED Canids', 1, N'Train', 6, 13, NULL, NULL, NULL, NULL, NULL, NULL),
(14, '2025-11-25 06:15:00', N'Round 2', N'Ninjas in Pyjamas', N'Lynn Vision', 13, 2, N'Ninjas in Pyjamas', 1, N'Train', 13, 2, NULL, NULL, NULL, NULL, NULL, NULL),
(15, '2025-11-25 06:25:00', N'Round 2', N'fnatic', N'FluxO', 9, 13, N'FluxO', 1, N'Train', 9, 13, NULL, NULL, NULL, NULL, NULL, NULL),
(16, '2025-11-25 07:30:00', N'Round 2', N'FaZe', N'NRG', 10, 13, N'NRG', 1, N'Dust2', 10, 13, NULL, NULL, NULL, NULL, NULL, NULL),
-- Round 3
(17, '2025-11-25 22:00:00', N'Round 3 (2:0组)', N'FlyQuest', N'FluxO', 2, 0, N'FlyQuest', 3, N'Overpass', 13, 1, N'Inferno', 13, 3, NULL, NULL, NULL),
(18, '2025-11-25 22:00:00', N'Round 3 (2:0组)', N'M80', N'NRG', 2, 0, N'M80', 3, N'Dust2', 13, 7, N'Mirage', 13, 2, NULL, NULL, NULL),
(19, '2025-11-25 22:00:00', N'Round 3 (1:1组)', N'Legacy', N'RED Canids', 13, 6, N'Legacy', 1, N'Nuke', 13, 6, NULL, NULL, NULL, NULL, NULL, NULL),
(20, '2025-11-25 22:00:00', N'Round 3 (1:1组)', N'B8', N'PARIVISION', 13, 11, N'B8', 1, N'Inferno', 13, 11, NULL, NULL, NULL, NULL, NULL, NULL),
(21, '2025-11-25 23:05:00', N'Round 3 (0:2组)', N'GamerLegion', N'Rare Atom', 2, 0, N'GamerLegion', 3, N'Inferno', 13, 7, N'Overpass', 13, 5, NULL, NULL, NULL),
(22, '2025-11-25 23:10:00', N'Round 3 (1:1组)', N'FaZe', N'Ninjas in Pyjamas', 8, 13, N'Ninjas in Pyjamas', 1, N'Overpass', 8, 13, NULL, NULL, NULL, NULL, NULL, NULL),
(23, '2025-11-25 23:10:00', N'Round 3 (1:1组)', N'fnatic', N'Imperial', 13, 3, N'fnatic', 1, N'Train', 13, 3, NULL, NULL, NULL, NULL, NULL, NULL),
(24, '2025-11-26 00:20:00', N'Round 3 (0:2组)', N'The Huns', N'Lynn Vision', 2, 0, N'The Huns', 3, N'Ancient', 13, 7, N'Dust2', 13, 8, NULL, NULL, NULL),
-- Round 4
(25, '2025-11-26 02:05:00', N'Round 4 (2:1组)', N'M80', N'NRG', 2, 0, N'M80', 3, N'Dust2', 13, 7, N'Mirage', 13, 2, NULL, NULL, NULL),
(26, '2025-11-26 22:00:00', N'Round 4 (2:1组)', N'FluxO', N'Ninjas in Pyjamas', 0, 2, N'Ninjas in Pyjamas', 3, N'Nuke', 5, 13, N'Train', 5, 13, NULL, NULL, NULL),
(27, '2025-11-26 22:00:00', N'Round 4 (2:1组)', N'B8', N'Legacy', 2, 0, N'B8', 3, N'Dust2', 16, 12, N'Mirage', 13, 5, NULL, NULL, NULL),
(28, '2025-11-26 23:55:00', N'Round 4 (1:2组)', N'RED Canids', N'FaZe', 1, 2, N'FaZe', 3, N'Mirage', 7, 13, N'Nuke', 17, 19, N'Inferno', 5, 13),
(29, '2025-11-27 00:15:00', N'Round 4 (2:1组)', N'NRG', N'fnatic', 1, 2, N'fnatic', 3, N'Mirage', 3, 13, N'Inferno', 10, 13, N'Dust2', 9, 13),
(30, '2025-11-27 03:20:00', N'Round 4 (1:2组)', N'Imperial', N'The Huns', 2, 0, N'Imperial', 3, N'Nuke', 13, 8, N'Mirage', 16, 12, NULL, NULL, NULL),
(31, '2025-11-27 03:35:00', N'Round 4 (1:2组)', N'PARIVISION', N'GamerLegion', 2, 0, N'PARIVISION', 3, N'Overpass', 16, 14, N'Ancient', 16, 12, NULL, NULL, NULL),
-- Round 5
(32, '2025-11-27 22:00:00', N'Round 5 (2:2组)', N'FluxO', N'FaZe', 1, 2, N'FaZe', 3, N'Inferno', 6, 13, N'Nuke', 7, 13, N'Mirage', 10, 13),
(33, '2025-11-28 01:05:00', N'Round 5 (2:2组)', N'NRG', N'Imperial', 0, 2, N'Imperial', 3, N'Nuke', 8, 13, N'Train', 5, 13, NULL, NULL, NULL),
(34, '2025-11-28 03:15:00', N'Round 5 (2:2组)', N'PARIVISION', N'Legacy', 2, 1, N'PARIVISION', 3, N'Ancient', 13, 9, N'Inferno', 5, 13, N'Dust2', 19, 16);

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
    FROM #s1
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
            @match_time, @bo_n, N'S1', 2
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
DROP TABLE #s1;

-- 校验
SELECT m.match_id, m.match_time, m.match_stage, m.bo_n,
       m.team1_point, m.team2_point, m.status,
       t1.tname AS left_team, t2.tname AS right_team, tw.tname AS winner
FROM [matches] m
JOIN team t1 ON t1.tid = m.tid1
JOIN team t2 ON t2.tid = m.tid2
JOIN team tw ON tw.tid = m.winner_tid
WHERE m.tournament_id = @tournament_id AND m.match_stage = N'S1'
ORDER BY m.match_time, m.match_id;

SELECT COUNT(*) AS s1_match_count
FROM [matches]
WHERE tournament_id = @tournament_id AND match_stage = N'S1';
