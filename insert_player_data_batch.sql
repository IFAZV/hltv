-- =====================================
-- Player batch insert (from HLTV Rating 3.0 table)
-- Depends on: insert_team_data.sql (run first)
-- Photo: run update_player_photo_url.sql after this (5人全队有图才写入)
-- =====================================

-- =====================
-- Spirit (5 players) ✓
-- =====================
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'donk')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'donk', 'Russia', NULL, 1.39, tid FROM team WHERE tname = 'Spirit';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'sh1ro')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'sh1ro', 'Russia', NULL, 1.14, tid FROM team WHERE tname = 'Spirit';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'tN1R')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'tN1R', 'Belarus', NULL, 1.01, tid FROM team WHERE tname = 'Spirit';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'magixx')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'magixx', 'Russia', NULL, 1.00, tid FROM team WHERE tname = 'Spirit';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'zont1x')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'zont1x', 'Ukraine', NULL, 0.92, tid FROM team WHERE tname = 'Spirit';

-- =====================
-- Vitality (5 players) ✓
-- =====================
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'ZywOo')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'ZywOo', 'France', NULL, 1.34, tid FROM team WHERE tname = 'Vitality';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'ropz')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'ropz', 'Estonia', NULL, 1.19, tid FROM team WHERE tname = 'Vitality';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'flameZ')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'flameZ', 'Israel', NULL, 1.17, tid FROM team WHERE tname = 'Vitality';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'mezii')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'mezii', 'United Kingdom', NULL, 1.04, tid FROM team WHERE tname = 'Vitality';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'apEX')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'apEX', 'France', NULL, 0.98, tid FROM team WHERE tname = 'Vitality';

UPDATE player SET country = N'United Kingdom' WHERE pname = N'mezii';

-- =====================
-- Falcons (5 players) ✓
-- =====================
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'm0NESY')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'm0NESY', 'Russia', NULL, 1.24, tid FROM team WHERE tname = 'Falcons';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'kyousuke')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'kyousuke', 'Russia', NULL, 1.14, tid FROM team WHERE tname = 'Falcons';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'TeSeS')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'TeSeS', 'Denmark', NULL, 1.06, tid FROM team WHERE tname = 'Falcons';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'NiKo')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'NiKo', 'Bosnia and Herzegovina', NULL, 1.05, tid FROM team WHERE tname = 'Falcons';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'kyxsan')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'kyxsan', 'North Macedonia', NULL, 0.95, tid FROM team WHERE tname = 'Falcons';

-- =====================
-- Natus Vincere (5 players) ✓
-- =====================
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'makazze')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'makazze', 'Kosovo', NULL, 1.20, tid FROM team WHERE tname = 'Natus Vincere';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'w0nderful')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'w0nderful', 'Ukraine', NULL, 1.17, tid FROM team WHERE tname = 'Natus Vincere';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'b1t')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'b1t', 'Ukraine', NULL, 1.12, tid FROM team WHERE tname = 'Natus Vincere';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'iM')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'iM', 'Romania', NULL, 1.07, tid FROM team WHERE tname = 'Natus Vincere';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'Aleksib')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'Aleksib', 'Finland', NULL, 0.91, tid FROM team WHERE tname = 'Natus Vincere';

-- =====================
-- FURIA (5 players) ✓
-- =====================
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'KSCERATO')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'KSCERATO', 'Brazil', NULL, 1.19, tid FROM team WHERE tname = 'FURIA';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'molodoy')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'molodoy', 'Kazakhstan', NULL, 1.11, tid FROM team WHERE tname = 'FURIA';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'YEKINDAR')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'YEKINDAR', 'Latvia', NULL, 1.05, tid FROM team WHERE tname = 'FURIA';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'yuurih')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'yuurih', 'Brazil', NULL, 0.98, tid FROM team WHERE tname = 'FURIA';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'FalleN')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'FalleN', 'Brazil', NULL, 0.92, tid FROM team WHERE tname = 'FURIA';

-- =====================
-- MOUZ (5 players) ✓
-- =====================
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'xertioN')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'xertioN', 'Israel', NULL, 1.17, tid FROM team WHERE tname = 'MOUZ';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'Spinx')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'Spinx', 'Israel', NULL, 1.07, tid FROM team WHERE tname = 'MOUZ';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'torzsi')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'torzsi', 'Hungary', NULL, 0.96, tid FROM team WHERE tname = 'MOUZ';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'Brollan')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'Brollan', 'Sweden', NULL, 0.97, tid FROM team WHERE tname = 'MOUZ';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'Jimpphat')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'Jimpphat', 'Finland', NULL, 1.07, tid FROM team WHERE tname = 'MOUZ';

-- =====================
-- Astralis (5 players) ✓
-- =====================
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'Staehr')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'Staehr', 'Denmark', NULL, 1.16, tid FROM team WHERE tname = 'Astralis';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'jabbi')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'jabbi', 'Denmark', NULL, 1.11, tid FROM team WHERE tname = 'Astralis';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'phzy')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'phzy', 'Sweden', NULL, 1.06, tid FROM team WHERE tname = 'Astralis';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'ryu')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'ryu', 'Lithuania', NULL, 0.94, tid FROM team WHERE tname = 'Astralis';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'HooXi')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'HooXi', 'Denmark', NULL, 0.88, tid FROM team WHERE tname = 'Astralis';

-- =====================
-- Legacy (5 players) ✓
-- =====================
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'latto')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'latto', 'Brazil', NULL, 1.16, tid FROM team WHERE tname = 'Legacy';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'dumau')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'dumau', 'Brazil', NULL, 1.13, tid FROM team WHERE tname = 'Legacy';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'saadzin')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'saadzin', 'Brazil', NULL, 1.05, tid FROM team WHERE tname = 'Legacy';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'n1ssim')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'n1ssim', 'Brazil', NULL, 1.03, tid FROM team WHERE tname = 'Legacy';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'arT')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'arT', 'Brazil', NULL, 0.92, tid FROM team WHERE tname = 'Legacy';

-- =====================
-- G2 (5 players) ✓
-- =====================
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'HeavyGod')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'HeavyGod', 'Israel', NULL, 1.15, tid FROM team WHERE tname = 'G2';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'MATYS')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'MATYS', 'Slovakia', NULL, 1.07, tid FROM team WHERE tname = 'G2';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'SunPayus')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'SunPayus', 'Spain', NULL, 1.07, tid FROM team WHERE tname = 'G2';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'NertZ')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'NertZ', 'Israel', NULL, 1.00, tid FROM team WHERE tname = 'G2';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'huNter-')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'huNter-', 'Bosnia and Herzegovina', NULL, 0.93, tid FROM team WHERE tname = 'G2';

-- =====================
-- FaZe (5 players, 含模糊匹配) ✓
-- =====================
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'frozen')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'frozen', 'Slovakia', NULL, 1.12, tid FROM team WHERE tname = 'FaZe';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'Twistzz')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'Twistzz', 'Canada', NULL, 0.99, tid FROM team WHERE tname = 'FaZe';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'broky')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'broky', 'Latvia', NULL, 0.94, tid FROM team WHERE tname = 'FaZe';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'jcobbb')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'jcobbb', 'Poland', NULL, 0.91, tid FROM team WHERE tname = 'FaZe';

-- karrigan: 模糊匹配 "Faze" → "FaZe"（原表中队名为 "Faze"，数据库为 "FaZe"）
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'karrigan')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'karrigan', 'Denmark', NULL, 0.76, tid FROM team WHERE tname = 'FaZe';

-- =====================
-- Aurora (5 players) ✓
-- =====================
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'Wicadia')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'Wicadia', 'Turkey', NULL, 1.10, tid FROM team WHERE tname = 'Aurora';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'XANTARES')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'XANTARES', 'Turkey', NULL, 1.08, tid FROM team WHERE tname = 'Aurora';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'woxic')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'woxic', 'Turkey', NULL, 1.04, tid FROM team WHERE tname = 'Aurora';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'soulfly')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'soulfly', 'Turkey', NULL, 1.00, tid FROM team WHERE tname = 'Aurora';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'MAJ3R')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'MAJ3R', 'Turkey', NULL, 0.91, tid FROM team WHERE tname = 'Aurora';

-- =====================
-- 3DMAX (5 players) ✓
-- =====================
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'misutaaa')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'misutaaa', 'France', NULL, 1.10, tid FROM team WHERE tname = '3DMAX';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'Lucky')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'Lucky', 'France', NULL, 1.00, tid FROM team WHERE tname = '3DMAX';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'Ex3rcice')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'Ex3rcice', 'France', NULL, 0.98, tid FROM team WHERE tname = '3DMAX';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'Maka')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'Maka', 'France', NULL, 0.95, tid FROM team WHERE tname = '3DMAX';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'Graviti')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'Graviti', 'France', NULL, 0.90, tid FROM team WHERE tname = '3DMAX';

-- =====================
-- B8 (5 players) ✓
-- =====================
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'npl')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'npl', 'Ukraine', NULL, 1.09, tid FROM team WHERE tname = 'B8';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'kensizor')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'kensizor', 'Ukraine', NULL, 0.93, tid FROM team WHERE tname = 'B8';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'esenthial')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'esenthial', 'Ukraine', NULL, 0.93, tid FROM team WHERE tname = 'B8';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'alex666')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'alex666', 'Ukraine', NULL, 0.92, tid FROM team WHERE tname = 'B8';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 's1zzi')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 's1zzi', 'Ukraine', NULL, 0.92, tid FROM team WHERE tname = 'B8';

-- =====================
-- FUT (5 players) ✓
-- =====================
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'lauNX')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'lauNX', 'Romania', NULL, 1.09, tid FROM team WHERE tname = 'FUT';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'dziugss')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'dziugss', 'Lithuania', NULL, 1.06, tid FROM team WHERE tname = 'FUT';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'Krabeni')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'Krabeni', 'Kosovo', NULL, 1.06, tid FROM team WHERE tname = 'FUT';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'dem0n')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'dem0n', 'Ukraine', NULL, 1.04, tid FROM team WHERE tname = 'FUT';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'cmtry')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'cmtry', 'Ukraine', NULL, 0.97, tid FROM team WHERE tname = 'FUT';

-- =====================
-- The MongolZ (5 players) ✓
-- =====================
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = '910')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT '910', 'Mongolia', NULL, 1.08, tid FROM team WHERE tname = 'The MongolZ';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'mzinho')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'mzinho', 'Mongolia', NULL, 1.03, tid FROM team WHERE tname = 'The MongolZ';

-- 阵容更正：cobrazera → controlez（Unudelger Baasanjargal）
IF EXISTS (SELECT 1 FROM player WHERE pname = N'cobrazera')
    DELETE FROM player WHERE pname = N'cobrazera';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'controlez')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'controlez', 'Mongolia', NULL, 0.98, tid FROM team WHERE tname = 'The MongolZ';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'bLitz')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'bLitz', 'Mongolia', NULL, 0.95, tid FROM team WHERE tname = 'The MongolZ';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'Techno')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'Techno', 'Mongolia', NULL, 0.94, tid FROM team WHERE tname = 'The MongolZ';

-- =====================
-- paiN (4 players) ✗ 不足5人
-- =====================
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'piriajr')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'piriajr', 'Brazil', NULL, 1.06, tid FROM team WHERE tname = 'paiN';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'snow')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'snow', 'Brazil', NULL, 0.99, tid FROM team WHERE tname = 'paiN';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'vsm')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'vsm', 'Brazil', NULL, 0.93, tid FROM team WHERE tname = 'paiN';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'biguzera')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'biguzera', 'Brazil', NULL, 0.90, tid FROM team WHERE tname = 'paiN';

-- =====================
-- PARIVISION (5 players) ✓
-- =====================
IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'zweih')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'zweih', 'Russia', NULL, 1.03, tid FROM team WHERE tname = 'PARIVISION';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'Jame')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'Jame', 'Russia', NULL, 1.03, tid FROM team WHERE tname = 'PARIVISION';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'xiELO')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'xiELO', 'Russia', NULL, 0.92, tid FROM team WHERE tname = 'PARIVISION';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'BELCHONOKK')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'BELCHONOKK', 'Russia', NULL, 0.91, tid FROM team WHERE tname = 'PARIVISION';

IF NOT EXISTS (SELECT 1 FROM player WHERE pname = 'nota')
    INSERT INTO player (pname, country, photo_url, player_rating, tid)
    SELECT 'nota', 'Russia', NULL, 0.87, tid FROM team WHERE tname = 'PARIVISION';

-- =====================================
-- 以下队伍不存在于 team 表中，选手被忽略
-- HEROIC: xfl0ud, nilo, susp, Chr1zN, yxngstxr (5人)
-- 9z: luchov, HUASOPEEK, dgt, meyern, max (5人)
-- =====================================

-- Verify
SELECT p.pid, p.pname, p.player_rating, p.country, t.tname
FROM player p
LEFT JOIN team t ON p.tid = t.tid
ORDER BY t.tname, p.player_rating DESC;
