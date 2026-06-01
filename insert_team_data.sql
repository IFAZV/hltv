-- =====================================
-- Team Data Update/Insert Script
-- Insert new records or update logo_url (with points)
-- =====================================

-- 1. Vitality: 1000 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'Vitality')
    INSERT INTO team (tname, point, logo_url) VALUES ('Vitality', 1000, 'images/team/Vitality.png');
ELSE
    UPDATE team SET point = 1000, logo_url = 'images/team/Vitality.png' WHERE tname = 'Vitality';

-- 2. Natus Vincere: 709 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'Natus Vincere')
    INSERT INTO team (tname, point, logo_url) VALUES ('Natus Vincere', 709, 'images/team/Natus_Vincere.png');
ELSE
    UPDATE team SET point = 709, logo_url = 'images/team/Natus_Vincere.png' WHERE tname = 'Natus Vincere';

-- 3. Spirit: 517 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'Spirit')
    INSERT INTO team (tname, point, logo_url) VALUES ('Spirit', 517, 'images/team/Spirit.png');
ELSE
    UPDATE team SET point = 517, logo_url = 'images/team/Spirit.png' WHERE tname = 'Spirit';

-- 4. Falcons: 508 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'Falcons')
    INSERT INTO team (tname, point, logo_url) VALUES ('Falcons', 508, 'images/team/Falcons.png');
ELSE
    UPDATE team SET point = 508, logo_url = 'images/team/Falcons.png' WHERE tname = 'Falcons';

-- 5. FURIA: 398 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'FURIA')
    INSERT INTO team (tname, point, logo_url) VALUES ('FURIA', 398, 'images/team/Furia.png');
ELSE
    UPDATE team SET point = 398, logo_url = 'images/team/Furia.png' WHERE tname = 'FURIA';

-- 6. Aurora: 346 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'Aurora')
    INSERT INTO team (tname, point, logo_url) VALUES ('Aurora', 346, 'images/team/Aurora.png');
ELSE
    UPDATE team SET point = 346, logo_url = 'images/team/Aurora.png' WHERE tname = 'Aurora';

-- 7. MOUZ: 302 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'MOUZ')
    INSERT INTO team (tname, point, logo_url) VALUES ('MOUZ', 302, 'images/team/MOUZ.png');
ELSE
    UPDATE team SET point = 302, logo_url = 'images/team/MOUZ.png' WHERE tname = 'MOUZ';

-- 8. The MongolZ: 298 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'The MongolZ')
    INSERT INTO team (tname, point, logo_url) VALUES ('The MongolZ', 298, 'images/team/The_MongolZ.png');
ELSE
    UPDATE team SET point = 298, logo_url = 'images/team/The_MongolZ.png' WHERE tname = 'The MongolZ';

-- 9. Legacy: 296 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'Legacy')
    INSERT INTO team (tname, point, logo_url) VALUES ('Legacy', 296, 'images/team/Legacy.png');
ELSE
    UPDATE team SET point = 296, logo_url = 'images/team/Legacy.png' WHERE tname = 'Legacy';

-- 10. PARIVISION: 260 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'PARIVISION')
    INSERT INTO team (tname, point, logo_url) VALUES ('PARIVISION', 260, 'images/team/PARIVISION.png');
ELSE
    UPDATE team SET point = 260, logo_url = 'images/team/PARIVISION.png' WHERE tname = 'PARIVISION';

-- 11. GamerLegion: 258 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'GamerLegion')
    INSERT INTO team (tname, point, logo_url) VALUES ('GamerLegion', 258, 'images/team/GamerLegion.png');
ELSE
    UPDATE team SET point = 258, logo_url = 'images/team/GamerLegion.png' WHERE tname = 'GamerLegion';

-- 12. Astralis: 251 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'Astralis')
    INSERT INTO team (tname, point, logo_url) VALUES ('Astralis', 251, 'images/team/Astralis.png');
ELSE
    UPDATE team SET point = 251, logo_url = 'images/team/Astralis.png' WHERE tname = 'Astralis';

-- 13. G2: 223 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'G2')
    INSERT INTO team (tname, point, logo_url) VALUES ('G2', 223, 'images/team/G2.png');
ELSE
    UPDATE team SET logo_url = 'images/team/G2.png' WHERE tname = 'G2';

-- 14. FUT: 222 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'FUT')
    INSERT INTO team (tname, point, logo_url) VALUES ('FUT', 222, 'images/team/FUT.png');
ELSE
    UPDATE team SET logo_url = 'images/team/FUT.png' WHERE tname = 'FUT';

-- 15. B8: 171 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'B8')
    INSERT INTO team (tname, point, logo_url) VALUES ('B8', 171, 'images/team/B8.png');
ELSE
    UPDATE team SET logo_url = 'images/team/B8.png' WHERE tname = 'B8';

-- 16. FaZe: 150 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'FaZe')
    INSERT INTO team (tname, point, logo_url) VALUES ('FaZe', 150, 'images/team/FaZe.png');
ELSE
    UPDATE team SET logo_url = 'images/team/FaZe.png' WHERE tname = 'FaZe';

-- 17. paiN: 133 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'paiN')
    INSERT INTO team (tname, point, logo_url) VALUES ('paiN', 133, 'images/team/PaiN.png');
ELSE
    UPDATE team SET logo_url = 'images/team/PaiN.png' WHERE tname = 'paiN';

-- 18. 3DMAX: 127 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = '3DMAX')
    INSERT INTO team (tname, point, logo_url) VALUES ('3DMAX', 127, 'images/team/3DMAX.png');
ELSE
    UPDATE team SET logo_url = 'images/team/3DMAX.png' WHERE tname = '3DMAX';

-- 19. MIBR: 126 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'MIBR')
    INSERT INTO team (tname, point, logo_url) VALUES ('MIBR', 126, 'images/team/MIBR.png');
ELSE
    UPDATE team SET logo_url = 'images/team/MIBR.png' WHERE tname = 'MIBR';

-- 20. M80: 89 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'M80')
    INSERT INTO team (tname, point, logo_url) VALUES ('M80', 89, 'images/team/M80.png');
ELSE
    UPDATE team SET point = 89, logo_url = 'images/team/M80.png' WHERE tname = 'M80';

-- 21. Liquid: 75 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'Liquid')
    INSERT INTO team (tname, point, logo_url) VALUES ('Liquid', 75, 'images/team/Liquid.png');
ELSE
    UPDATE team SET logo_url = 'images/team/Liquid.png' WHERE tname = 'Liquid';

-- 22. Gentle Mates: 64 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'Gentle Mates')
    INSERT INTO team (tname, point, logo_url) VALUES ('Gentle Mates', 64, 'images/team/Gentle_Mates.png');
ELSE
    UPDATE team SET logo_url = 'images/team/Gentle_Mates.png' WHERE tname = 'Gentle Mates';

-- 23. TYLOO: 63 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'TYLOO')
    INSERT INTO team (tname, point, logo_url) VALUES ('TYLOO', 63, 'images/team/TYLOO.png');
ELSE
    UPDATE team SET logo_url = 'images/team/TYLOO.png' WHERE tname = 'TYLOO';

-- 24. Lynn Vision: 51 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'Lynn Vision')
    INSERT INTO team (tname, point, logo_url) VALUES ('Lynn Vision', 51, 'images/team/Lynn_Vision.png');
ELSE
    UPDATE team SET logo_url = 'images/team/Lynn_Vision.png' WHERE tname = 'Lynn Vision';

-- 25. NRG: 49 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'NRG')
    INSERT INTO team (tname, point, logo_url) VALUES ('NRG', 49, 'images/team/NRG.png');
ELSE
    UPDATE team SET logo_url = 'images/team/NRG.png' WHERE tname = 'NRG';

-- 26. Passion UA: 49 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'Passion UA')
    INSERT INTO team (tname, point, logo_url) VALUES ('Passion UA', 49, 'images/team/Passion_UA.png');
ELSE
    UPDATE team SET logo_url = 'images/team/Passion_UA.png' WHERE tname = 'Passion UA';

-- 27. Ninjas in Pyjamas: 48 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'Ninjas in Pyjamas')
    INSERT INTO team (tname, point, logo_url) VALUES ('Ninjas in Pyjamas', 48, 'images/team/Ninjas_in_Pyjamas.png');
ELSE
    UPDATE team SET logo_url = 'images/team/Ninjas_in_Pyjamas.png' WHERE tname = 'Ninjas in Pyjamas';

-- 28. HOTU: 39 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'HOTU')
    INSERT INTO team (tname, point, logo_url) VALUES ('HOTU', 39, 'images/team/HOTU.png');
ELSE
    UPDATE team SET logo_url = 'images/team/HOTU.png' WHERE tname = 'HOTU';

-- 29. fnatic: 33 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'fnatic')
    INSERT INTO team (tname, point, logo_url) VALUES ('fnatic', 33, 'images/team/fnatic.png');
ELSE
    UPDATE team SET logo_url = 'images/team/fnatic.png' WHERE tname = 'fnatic';

-- 30. The Huns: 32 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'The Huns')
    INSERT INTO team (tname, point, logo_url) VALUES ('The Huns', 32, 'images/team/The_Huns.png');
ELSE
    UPDATE team SET logo_url = 'images/team/The_Huns.png' WHERE tname = 'The Huns';

-- 31. FlyQuest: 21 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'FlyQuest')
    INSERT INTO team (tname, point, logo_url) VALUES ('FlyQuest', 21, 'images/team/FlyQuest.png');
ELSE
    UPDATE team SET logo_url = 'images/team/FlyQuest.png' WHERE tname = 'FlyQuest';

-- 32. RED Canids: 15 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'RED Canids')
    INSERT INTO team (tname, point, logo_url) VALUES ('RED Canids', 15, 'images/team/RED_Canids.png');
ELSE
    UPDATE team SET logo_url = 'images/team/RED_Canids.png' WHERE tname = 'RED Canids';

-- 33. Imperial: 15 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'Imperial')
    INSERT INTO team (tname, point, logo_url) VALUES ('Imperial', 15, 'images/team/Imperial.png');
ELSE
    UPDATE team SET logo_url = 'images/team/Imperial.png' WHERE tname = 'Imperial';

-- 34. FluxO: 11 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'FluxO')
    INSERT INTO team (tname, point, logo_url) VALUES ('FluxO', 11, 'images/team/FluxO.png');
ELSE
    UPDATE team SET logo_url = 'images/team/FluxO.png' WHERE tname = 'FluxO';

-- 35. Rare Atom: 10 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'Rare Atom')
    INSERT INTO team (tname, point, logo_url) VALUES ('Rare Atom', 10, 'images/team/Rare_Atom.png');
ELSE
    UPDATE team SET logo_url = 'images/team/Rare_Atom.png' WHERE tname = 'Rare Atom';

-- Verify results
SELECT tid, tname, point, logo_url
FROM team
ORDER BY point DESC;
