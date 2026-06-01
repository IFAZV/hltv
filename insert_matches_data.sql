-- =====================================
-- Matches seed data (requires team, tournament, player seeds)
-- match_stage: S1|S2|S3 瑞士轮, QF|SF|GF 季后赛（见 insert_matches_stage_codes_migration.sql）
-- S1/S2/S3/playoffs 见 insert_matches_s1/s2/s3_data.sql、insert_matches_playoffs_data.sql
-- =====================================

DECLARE @tid_vit INT = (SELECT tid FROM team WHERE tname = N'Vitality');
DECLARE @tid_navi INT = (SELECT tid FROM team WHERE tname = N'Natus Vincere');
DECLARE @tid_spirit INT = (SELECT tid FROM team WHERE tname = N'Spirit');
DECLARE @tid_falcons INT = (SELECT tid FROM team WHERE tname = N'Falcons');
DECLARE @tournament_id INT = (
    SELECT TOP 1 tournament_id FROM tournament
    WHERE tournament_name = N'StarLadder Budapest Major 2025'
);

IF @tid_vit IS NULL OR @tid_navi IS NULL OR @tournament_id IS NULL
BEGIN
    RAISERROR(N'请先执行 insert_team_data.sql、insert_tournament_data.sql', 16, 1);
    RETURN;
END

DECLARE @match_id INT;

-- 1) 已结束 BO3：Vitality 2-1 Natus Vincere
IF NOT EXISTS (
    SELECT 1 FROM [matches]
    WHERE tournament_id = @tournament_id
      AND tid1 = @tid_vit AND tid2 = @tid_navi
      AND match_stage = N'SF'
)
BEGIN
    INSERT INTO [matches] (
        tournament_id, tid1, tid2, team1_point, team2_point, winner_tid,
        match_time, bo_n, match_stage, status
    )
    VALUES (
        @tournament_id, @tid_vit, @tid_navi, 2, 1, @tid_vit,
        '2025-12-12 18:00:00', 3, N'SF', 2
    );
END

SELECT @match_id = match_id FROM [matches]
WHERE tournament_id = @tournament_id
  AND tid1 = @tid_vit AND tid2 = @tid_navi
  AND match_stage = N'SF';

-- Map 1: Mirage
DECLARE @stat_id INT;
IF NOT EXISTS (SELECT 1 FROM match_stat WHERE match_id = @match_id AND map_name = N'Mirage')
BEGIN
    INSERT INTO match_stat (match_id, map_name, team1_round, team2_round, winning_tid)
    VALUES (@match_id, N'Mirage', 13, 9, @tid_vit);
END
SELECT @stat_id = stat_id FROM match_stat WHERE match_id = @match_id AND map_name = N'Mirage';

IF NOT EXISTS (SELECT 1 FROM player_match_stat WHERE stat_id = @stat_id AND pid = (SELECT pid FROM player WHERE pname = N'ZywOo'))
    INSERT INTO player_match_stat (match_id, stat_id, pid, [kill], death, kast, adr, swing, rating)
    SELECT @match_id, @stat_id, pid, 24, 17, 78, 88.5, 4.2, 1.38
    FROM player WHERE pname = N'ZywOo';

IF NOT EXISTS (SELECT 1 FROM player_match_stat WHERE stat_id = @stat_id AND pid = (SELECT pid FROM player WHERE pname = N'jL'))
    INSERT INTO player_match_stat (match_id, stat_id, pid, [kill], death, kast, adr, swing, rating)
    SELECT @match_id, @stat_id, pid, 18, 19, 65, 72.0, -1.5, 0.92
    FROM player WHERE pname = N'jL';

-- Map 2: Inferno
IF NOT EXISTS (SELECT 1 FROM match_stat WHERE match_id = @match_id AND map_name = N'Inferno')
BEGIN
    INSERT INTO match_stat (match_id, map_name, team1_round, team2_round, winning_tid)
    VALUES (@match_id, N'Inferno', 10, 13, @tid_navi);
END
SELECT @stat_id = stat_id FROM match_stat WHERE match_id = @match_id AND map_name = N'Inferno';

IF NOT EXISTS (SELECT 1 FROM player_match_stat WHERE stat_id = @stat_id AND pid = (SELECT pid FROM player WHERE pname = N'ZywOo'))
    INSERT INTO player_match_stat (match_id, stat_id, pid, [kill], death, kast, adr, swing, rating)
    SELECT @match_id, @stat_id, pid, 20, 19, 70, 79.0, 1.0, 1.05
    FROM player WHERE pname = N'ZywOo';

IF NOT EXISTS (SELECT 1 FROM player_match_stat WHERE stat_id = @stat_id AND pid = (SELECT pid FROM player WHERE pname = N's1mple'))
    INSERT INTO player_match_stat (match_id, stat_id, pid, [kill], death, kast, adr, swing, rating)
    SELECT @match_id, @stat_id, pid, 26, 20, 75, 85.0, 3.5, 1.25
    FROM player WHERE pname = N's1mple';

-- Map 3: Ancient
IF NOT EXISTS (SELECT 1 FROM match_stat WHERE match_id = @match_id AND map_name = N'Ancient')
BEGIN
    INSERT INTO match_stat (match_id, map_name, team1_round, team2_round, winning_tid)
    VALUES (@match_id, N'Ancient', 13, 11, @tid_vit);
END
SELECT @stat_id = stat_id FROM match_stat WHERE match_id = @match_id AND map_name = N'Ancient';

IF NOT EXISTS (SELECT 1 FROM player_match_stat WHERE stat_id = @stat_id AND pid = (SELECT pid FROM player WHERE pname = N'ZywOo'))
    INSERT INTO player_match_stat (match_id, stat_id, pid, [kill], death, kast, adr, swing, rating)
    SELECT @match_id, @stat_id, pid, 28, 18, 82, 92.0, 5.8, 1.48
    FROM player WHERE pname = N'ZywOo';

IF NOT EXISTS (SELECT 1 FROM player_match_stat WHERE stat_id = @stat_id AND pid = (SELECT pid FROM player WHERE pname = N'jL'))
    INSERT INTO player_match_stat (match_id, stat_id, pid, [kill], death, kast, adr, swing, rating)
    SELECT @match_id, @stat_id, pid, 16, 18, 60, 68.0, -2.0, 0.85
    FROM player WHERE pname = N'jL';

-- 2) 未开始：Spirit vs Falcons
IF @tid_spirit IS NOT NULL AND @tid_falcons IS NOT NULL
   AND NOT EXISTS (
        SELECT 1 FROM [matches]
        WHERE tournament_id = @tournament_id
          AND tid1 = @tid_spirit AND tid2 = @tid_falcons
          AND match_stage = N'QF'
   )
BEGIN
    INSERT INTO [matches] (
        tournament_id, tid1, tid2, team1_point, team2_point, winner_tid,
        match_time, bo_n, match_stage, status
    )
    VALUES (
        @tournament_id, @tid_spirit, @tid_falcons, 0, 0, NULL,
        '2026-06-15 14:00:00', 3, N'QF', 0
    );
END

SELECT match_id, tournament_id, tid1, tid2, team1_point, team2_point, match_stage, status
FROM [matches]
ORDER BY match_time DESC;
