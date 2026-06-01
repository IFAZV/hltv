-- =====================================
-- 按 static/images/team/ 现有资源同步 team.logo_url
-- 路径相对 /hltv/（与 insert_team_data 一致：images/team/xxx.png）
-- 无对应 png 的队伍置 NULL，避免 404
-- 可重复执行
-- =====================================

-- 有本地队标（20 个 png，一队一图，短文件名）
UPDATE team SET logo_url = N'images/team/Vitality.png'        WHERE tname = N'Vitality';
UPDATE team SET logo_url = N'images/team/Natus_Vincere.png'   WHERE tname = N'Natus Vincere';
UPDATE team SET logo_url = N'images/team/Spirit.png'          WHERE tname = N'Spirit';
UPDATE team SET logo_url = N'images/team/Falcons.png'           WHERE tname = N'Falcons';
UPDATE team SET logo_url = N'images/team/Furia.png'           WHERE tname = N'FURIA';
UPDATE team SET logo_url = N'images/team/Aurora.png'          WHERE tname = N'Aurora';
UPDATE team SET logo_url = N'images/team/MOUZ.png'            WHERE tname = N'MOUZ';
UPDATE team SET logo_url = N'images/team/The_MongolZ.png'     WHERE tname = N'The MongolZ';
UPDATE team SET logo_url = N'images/team/Legacy.png'          WHERE tname = N'Legacy';
UPDATE team SET logo_url = N'images/team/PARIVISION.png'      WHERE tname = N'PARIVISION';
UPDATE team SET logo_url = N'images/team/GamerLegion.png'     WHERE tname = N'GamerLegion';
UPDATE team SET logo_url = N'images/team/Astralis.png'         WHERE tname = N'Astralis';
UPDATE team SET logo_url = N'images/team/G2.png'              WHERE tname = N'G2';
UPDATE team SET logo_url = N'images/team/B8.png'              WHERE tname = N'B8';
UPDATE team SET logo_url = N'images/team/FaZe.png'            WHERE tname = N'FaZe';
UPDATE team SET logo_url = N'images/team/PaiN.png'            WHERE tname = N'paiN';
UPDATE team SET logo_url = N'images/team/3DMAX.png'           WHERE tname = N'3DMAX';
UPDATE team SET logo_url = N'images/team/Liquid.png'          WHERE tname = N'Liquid';
UPDATE team SET logo_url = N'images/team/Passion_UA.png'      WHERE tname = N'Passion UA';
UPDATE team SET logo_url = N'images/team/Imperial.png'        WHERE tname = N'Imperial';

-- 库中有队名、但 static/images/team/ 暂无 png
UPDATE team SET logo_url = NULL WHERE tname IN (
    N'FUT', N'MIBR', N'M80', N'Gentle Mates', N'TYLOO', N'Lynn Vision', N'NRG',
    N'Ninjas in Pyjamas', N'HOTU', N'fnatic', N'The Huns', N'FlyQuest',
    N'RED Canids', N'FluxO', N'Rare Atom'
);

-- 校验：有 logo 的应能在浏览器打开，如 /hltv/images/team/Vitality.png
SELECT tid, tname, point, logo_url
FROM team
ORDER BY
    CASE WHEN logo_url IS NULL THEN 1 ELSE 0 END,
    point DESC;

SELECT
    SUM(CASE WHEN logo_url IS NOT NULL THEN 1 ELSE 0 END) AS with_logo,
    SUM(CASE WHEN logo_url IS NULL THEN 1 ELSE 0 END)     AS without_logo
FROM team;
