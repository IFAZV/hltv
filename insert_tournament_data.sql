-- =====================================
-- Tournament seed data
-- type 可选值：Major | S-tier | A-tier | B-tier | C-tier
-- =====================================

-- 1. StarLadder Budapest Major 2025 (已结束, Major)
IF NOT EXISTS (SELECT 1 FROM tournament WHERE tournament_name = N'StarLadder Budapest Major 2025')
    INSERT INTO tournament (tournament_name, start_time, end_time, team_num, location, series, [type], status)
    VALUES (N'StarLadder Budapest Major 2025', '2025-11-24', '2025-12-14', '32', N'Budapest, Hungary', N'Major', N'Major', 2);
-- 确保已有记录也更新为最新值
UPDATE tournament SET start_time = '2025-11-24', team_num = '32', status = 2
WHERE tournament_name = N'StarLadder Budapest Major 2025';

-- Verify
SELECT tournament_id, tournament_name, start_time, end_time, location, series, [type], status
FROM tournament
ORDER BY start_time DESC;
