-- =====================================
-- Player seed data (depends on team from insert_team_data.sql)
-- Run insert_team_data.sql first
-- =====================================

-- Vitality
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'ZywOo')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'ZywOo', 'France', NULL, 1.35, tid FROM team WHERE tname = 'Vitality';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'Spinx')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'Spinx', 'Israel', NULL, 1.05, tid FROM team WHERE tname = 'Vitality';

-- Spirit
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'donk')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'donk', 'Russia', NULL, 1.30, tid FROM team WHERE tname = 'Spirit';

-- Natus Vincere
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 's1mple')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 's1mple', 'Ukraine', NULL, 1.25, tid FROM team WHERE tname = 'Natus Vincere';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'jL')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'jL', 'Lithuania', NULL, 1.07, tid FROM team WHERE tname = 'Natus Vincere';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'B1t')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'B1t', 'Ukraine', NULL, 1.01, tid FROM team WHERE tname = 'Natus Vincere';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'w0nderful')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'w0nderful', 'Ukraine', NULL, 1.00, tid FROM team WHERE tname = 'Natus Vincere';

-- Astralis
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'device')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'device', 'Denmark', NULL, 1.14, tid FROM team WHERE tname = 'Astralis';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'blameF')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'blameF', 'Denmark', NULL, 1.03, tid FROM team WHERE tname = 'Astralis';

-- Falcons
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'Magisk')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'Magisk', 'Denmark', NULL, 1.04, tid FROM team WHERE tname = 'Falcons';

-- MOUZ
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'Jimpphat')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'Jimpphat', 'Finland', NULL, 0.99, tid FROM team WHERE tname = 'MOUZ';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'torzsi')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'torzsi', 'Hungary', NULL, 0.98, tid FROM team WHERE tname = 'MOUZ';

-- FURIA
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'FalleN')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'FalleN', 'Brazil', NULL, 1.02, tid FROM team WHERE tname = 'FURIA';

-- The MongolZ
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'bLitz')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'bLitz', 'Mongolia', NULL, 1.08, tid FROM team WHERE tname = 'The MongolZ';

-- Verify
SELECT p.pid, p.pname, p.player_rating, t.tname
FROM player p
LEFT JOIN team t ON p.tid = t.tid
ORDER BY p.player_rating DESC;
