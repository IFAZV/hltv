-- =====================================
-- tournament_team seed data
-- Depends on: insert_team_data.sql, insert_tournament_data.sql
-- status: 1 = active (冠军/亚军), 0 = eliminated
-- placement: CH=冠军 RU=亚军 SF=四强 QF=八强 S1=Stage1淘汰 S2=Stage2淘汰 S3=Stage3淘汰
-- entry_stage: S1=Opening Stage加入 S2=Elimination Stage加入
-- =====================================

-- 为已有表新增 entry_stage 列（若不存在）
IF NOT EXISTS (SELECT 1 FROM sys.columns WHERE object_id = OBJECT_ID('tournament_team') AND name = 'entry_stage')
    ALTER TABLE tournament_team ADD entry_stage VARCHAR(20);

-- =====================================
-- tournament_id = 8 (StarLadder Budapest Major 2025, 32 teams)
-- entry_stage S1 (Opening Stage, 16 teams):
--   FaZe, Legacy, GamerLegion, B8, Lynn Vision, M80, fnatic,
--   Ninjas in Pyjamas, FlyQuest, PARIVISION, NRG, FluxO, Imperial,
--   Rare Atom, RED Canids, The Huns
-- entry_stage S2 (Elimination Stage, 8 teams):
--   Aurora, Natus Vincere, Astralis, 3DMAX, Liquid, Passion UA, TYLOO, MIBR
-- entry_stage S3 (Playoff Stage, 8 teams):
--   FURIA, Vitality, Falcons, MOUZ, The MongolZ, Spirit, G2, paiN
-- =====================================

-- =====================================
-- S1 teams (Opening Stage, 16 teams)
-- =====================================

-- 1. FaZe (entry_stage=S1, placement=RU)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'FaZe' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 1, 'RU', 'S1' FROM team t WHERE t.tname = 'FaZe';

-- 2. Legacy (entry_stage=S1, eliminated - S1)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'Legacy' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S1', 'S1' FROM team t WHERE t.tname = 'Legacy';

-- 3. GamerLegion (entry_stage=S1, eliminated - S1)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'GamerLegion' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S1', 'S1' FROM team t WHERE t.tname = 'GamerLegion';

-- 4. B8 (entry_stage=S1, eliminated - S3)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'B8' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S3', 'S1' FROM team t WHERE t.tname = 'B8';

-- 5. Lynn Vision (entry_stage=S1, eliminated - S1)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'Lynn Vision' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S1', 'S1' FROM team t WHERE t.tname = 'Lynn Vision';

-- 6. M80 (entry_stage=S1, eliminated - S2)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'M80' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S2', 'S1' FROM team t WHERE t.tname = 'M80';

-- 7. fnatic (entry_stage=S1, eliminated - S2)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'fnatic' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S2', 'S1' FROM team t WHERE t.tname = 'fnatic';

-- 8. Ninjas in Pyjamas (entry_stage=S1, eliminated - S2)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'Ninjas in Pyjamas' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S2', 'S1' FROM team t WHERE t.tname = 'Ninjas in Pyjamas';

-- 9. FlyQuest (entry_stage=S1, eliminated - S2)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'FlyQuest' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S2', 'S1' FROM team t WHERE t.tname = 'FlyQuest';

-- 10. PARIVISION (entry_stage=S1, eliminated - S3)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'PARIVISION' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S3', 'S1' FROM team t WHERE t.tname = 'PARIVISION';

-- 11. NRG (entry_stage=S1, eliminated - S1)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'NRG' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S1', 'S1' FROM team t WHERE t.tname = 'NRG';

-- 12. FluxO (entry_stage=S1, eliminated - S1)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'FluxO' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S1', 'S1' FROM team t WHERE t.tname = 'FluxO';

-- 13. Imperial (entry_stage=S1, eliminated - S3)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'Imperial' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S3', 'S1' FROM team t WHERE t.tname = 'Imperial';

-- 14. Rare Atom (entry_stage=S1, eliminated - S1)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'Rare Atom' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S1', 'S1' FROM team t WHERE t.tname = 'Rare Atom';

-- 15. RED Canids (entry_stage=S1, eliminated - S1)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'RED Canids' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S1', 'S1' FROM team t WHERE t.tname = 'RED Canids';

-- 16. The Huns (entry_stage=S1, eliminated - S1)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'The Huns' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S1', 'S1' FROM team t WHERE t.tname = 'The Huns';

-- =====================================
-- S3 teams (Playoff Stage, 8 teams)
-- =====================================

-- 25. FURIA (entry_stage=S3, placement=QF)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'FURIA' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'QF', 'S3' FROM team t WHERE t.tname = 'FURIA';

-- 26. Vitality (entry_stage=S3, placement=CH)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'Vitality' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 1, 'CH', 'S3' FROM team t WHERE t.tname = 'Vitality';

-- 27. Falcons (entry_stage=S3, placement=QF)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'Falcons' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'QF', 'S3' FROM team t WHERE t.tname = 'Falcons';

-- 28. MOUZ (entry_stage=S3, placement=QF)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'MOUZ' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'QF', 'S3' FROM team t WHERE t.tname = 'MOUZ';

-- 29. The MongolZ (entry_stage=S3, placement=QF)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'The MongolZ' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'QF', 'S3' FROM team t WHERE t.tname = 'The MongolZ';

-- 30. Spirit (entry_stage=S3, placement=SF)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'Spirit' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'SF', 'S3' FROM team t WHERE t.tname = 'Spirit';

-- 31. G2 (entry_stage=S3, eliminated - S3)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'G2' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S3', 'S3' FROM team t WHERE t.tname = 'G2';

-- 32. paiN (entry_stage=S3, eliminated - S3)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'paiN' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S3', 'S3' FROM team t WHERE t.tname = 'paiN';


-- =====================================
-- S2 teams (Elimination Stage, 8 teams)
-- =====================================

-- 17. Aurora (entry_stage=S2, eliminated - S2)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'Aurora' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S2', 'S2' FROM team t WHERE t.tname = 'Aurora';

-- 18. Natus Vincere (entry_stage=S2, placement=SF)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'Natus Vincere' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'SF', 'S2' FROM team t WHERE t.tname = 'Natus Vincere';

-- 19. Astralis (entry_stage=S2, eliminated - S2)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'Astralis' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S2', 'S2' FROM team t WHERE t.tname = 'Astralis';

-- 20. 3DMAX (entry_stage=S2, eliminated - S3)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = '3DMAX' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S3', 'S2' FROM team t WHERE t.tname = '3DMAX';

-- 21. Liquid (entry_stage=S2, eliminated - S3)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'Liquid' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S3', 'S2' FROM team t WHERE t.tname = 'Liquid';

-- 22. Passion UA (entry_stage=S2, eliminated - S3)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'Passion UA' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S3', 'S2' FROM team t WHERE t.tname = 'Passion UA';

-- 23. TYLOO (entry_stage=S2, eliminated - S2)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'TYLOO' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S2', 'S2' FROM team t WHERE t.tname = 'TYLOO';

-- 24. MIBR (entry_stage=S2, eliminated - S2)
IF NOT EXISTS (SELECT 1 FROM tournament_team tt JOIN team t ON t.tid = tt.tid WHERE t.tname = 'MIBR' AND tt.tournament_id = 8)
    INSERT INTO tournament_team (tid, tournament_id, status, placement, entry_stage)
    SELECT t.tid, 8, 0, 'S2', 'S2' FROM team t WHERE t.tname = 'MIBR';


-- =====================================
-- Update placement for S2 eliminated teams
-- =====================================
UPDATE tt SET tt.status = 0, tt.placement = 'S2'
FROM tournament_team tt
JOIN team t ON t.tid = tt.tid
WHERE t.tname IN ('FlyQuest', 'Ninjas in Pyjamas', 'fnatic', 'M80') AND tt.tournament_id = 8;

-- =====================================
-- Update placement for S3 eliminated teams
-- =====================================
UPDATE tt SET tt.status = 0, tt.placement = 'S3'
FROM tournament_team tt
JOIN team t ON t.tid = tt.tid
WHERE t.tname IN ('paiN', 'G2', 'B8', 'Liquid', 'PARIVISION', 'Imperial', 'Passion UA', '3DMAX') AND tt.tournament_id = 8;

-- =====================================
-- Update placement for QF eliminated teams
-- =====================================
UPDATE tt SET tt.status = 0, tt.placement = 'QF'
FROM tournament_team tt
JOIN team t ON t.tid = tt.tid
WHERE t.tname IN ('Falcons', 'The MongolZ', 'FURIA', 'MOUZ') AND tt.tournament_id = 8;

-- =====================================
-- Update placement for SF eliminated teams (3rd/3-4th)
-- =====================================
UPDATE tt SET tt.status = 0, tt.placement = 'SF'
FROM tournament_team tt
JOIN team t ON t.tid = tt.tid
WHERE t.tname IN ('Spirit', 'Natus Vincere') AND tt.tournament_id = 8;

-- =====================================
-- Update placement for RU (亚军)
-- =====================================
UPDATE tt SET tt.status = 1, tt.placement = 'RU'
FROM tournament_team tt
JOIN team t ON t.tid = tt.tid
WHERE t.tname = 'FaZe' AND tt.tournament_id = 8;

-- =====================================
-- Update placement for CH (冠军)
-- =====================================
UPDATE tt SET tt.status = 1, tt.placement = 'CH'
FROM tournament_team tt
JOIN team t ON t.tid = tt.tid
WHERE t.tname = 'Vitality' AND tt.tournament_id = 8;

-- =====================================
-- Update placement for S1 eliminated teams
-- =====================================
UPDATE tt SET tt.status = 0, tt.placement = 'S1'
FROM tournament_team tt
JOIN team t ON t.tid = tt.tid
WHERE t.tname IN ('Legacy', 'GamerLegion', 'Lynn Vision', 'NRG', 'FluxO', 'Rare Atom', 'RED Canids', 'The Huns') AND tt.tournament_id = 8;

-- =====================================
-- Set status = 0 for all non-champion/runner-up teams
-- =====================================
UPDATE tt SET tt.status = 0
FROM tournament_team tt
WHERE tt.tournament_id = 8 AND tt.placement NOT IN ('CH', 'RU');


-- Verify
SELECT tt.tournament_id, t.tournament_name, tm.tname, tt.placement, tt.entry_stage, tt.status
FROM tournament_team tt
JOIN tournament t ON t.tournament_id = tt.tournament_id
JOIN team tm ON tm.tid = tt.tid
WHERE tt.tournament_id = 8
ORDER BY 
    CASE tt.placement
        WHEN 'CH' THEN 1
        WHEN 'RU' THEN 2
        WHEN 'SF' THEN 3
        WHEN 'QF' THEN 4
        WHEN 'S1' THEN 5
        WHEN 'S2' THEN 6
        WHEN 'S3' THEN 7
        ELSE 99
    END,
    tm.tname;
