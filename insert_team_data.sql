-- =====================================
-- Team Data Update/Insert Script
-- Insert new records or update logo_url (with points)
-- =====================================

-- 1. Vitality: 1000 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'Vitality')
    INSERT INTO team (tname, point, logo_url) VALUES ('Vitality', 1000, 'images/Vitality.png');
ELSE
    UPDATE team SET logo_url = 'images/Vitality.png' WHERE tname = 'Vitality';

-- 2. Natus Vincere: 632 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'Natus Vincere')
    INSERT INTO team (tname, point, logo_url) VALUES ('Natus Vincere', 632, 'images/Natus_Vincere.png');
ELSE
    UPDATE team SET logo_url = 'images/Natus_Vincere.png' WHERE tname = 'Natus Vincere';

-- 3. Spirit: 445 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'Spirit')
    INSERT INTO team (tname, point, logo_url) VALUES ('Spirit', 445, 'images/Spirit.png');
ELSE
    UPDATE team SET logo_url = 'images/Spirit.png' WHERE tname = 'Spirit';

-- 4. Falcons: 404 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'Falcons')
    INSERT INTO team (tname, point, logo_url) VALUES ('Falcons', 404, 'images/Falcons.png');
ELSE
    UPDATE team SET logo_url = 'images/Falcons.png' WHERE tname = 'Falcons';

-- 5. FURIA: 383 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'FURIA')
    INSERT INTO team (tname, point, logo_url) VALUES ('FURIA', 383, 'images/Furia.png');
ELSE
    UPDATE team SET logo_url = 'images/Furia.png' WHERE tname = 'FURIA';

-- 6. Aurora: 331 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'Aurora')
    INSERT INTO team (tname, point, logo_url) VALUES ('Aurora', 331, 'images/Aurora.png');
ELSE
    UPDATE team SET logo_url = 'images/Aurora.png' WHERE tname = 'Aurora';

-- 7. PARIVISION: 288 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'PARIVISION')
    INSERT INTO team (tname, point, logo_url) VALUES ('PARIVISION', 288, 'images/PARIVISION.png');
ELSE
    UPDATE team SET logo_url = 'images/PARIVISION.png' WHERE tname = 'PARIVISION';

-- 8. The MongolZ: 267 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'The MongolZ')
    INSERT INTO team (tname, point, logo_url) VALUES ('The MongolZ', 267, 'images/The_MongolZ.png');
ELSE
    UPDATE team SET logo_url = 'images/The_MongolZ.png' WHERE tname = 'The MongolZ';

-- 9. MOUZ: 253 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'MOUZ')
    INSERT INTO team (tname, point, logo_url) VALUES ('MOUZ', 253, 'images/MOUZ.png');
ELSE
    UPDATE team SET logo_url = 'images/MOUZ.png' WHERE tname = 'MOUZ';

-- 10. Astralis: 221 points
IF NOT EXISTS (SELECT 1 FROM team WHERE tname = 'Astralis')
    INSERT INTO team (tname, point, logo_url) VALUES ('Astralis', 221, 'images/Astralis.png');
ELSE
    UPDATE team SET logo_url = 'images/Astralis.png' WHERE tname = 'Astralis';

-- Verify results
SELECT tid, tname, point, logo_url
FROM team
ORDER BY point DESC;
