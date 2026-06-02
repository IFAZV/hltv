-- =====================================
-- 按 static/images/player/ 现有资源同步 player.photo_url
-- 路径相对 /hltv/（如 images/player/donk.webp）
-- 规则：同一队伍 5 人须全部有对应图片，否则该队 5 人 photo_url 均为 NULL
-- 可重复执行；依赖 insert_team_data + insert_player_data_batch
-- =====================================

-- 本脚本覆盖的 17 支队伍：先全部清空 photo_url
UPDATE p
SET photo_url = NULL
FROM player p
JOIN team t ON p.tid = t.tid
WHERE t.tname IN (
    N'Spirit', N'Vitality', N'Falcons', N'Natus Vincere', N'FURIA', N'MOUZ',
    N'Astralis', N'Legacy', N'G2', N'FaZe', N'Aurora', N'3DMAX', N'B8', N'FUT',
    N'The MongolZ', N'paiN', N'PARIVISION'
);

-- ── Spirit（5/5）──
UPDATE player SET photo_url = N'images/player/donk.webp'    WHERE pname = N'donk';
UPDATE player SET photo_url = N'images/player/sh1ro.webp'   WHERE pname = N'sh1ro';
UPDATE player SET photo_url = N'images/player/tN1R.webp'    WHERE pname = N'tN1R';
UPDATE player SET photo_url = N'images/player/magixx.webp'  WHERE pname = N'magixx';
UPDATE player SET photo_url = N'images/player/Zont1x.webp'  WHERE pname = N'zont1x';

-- ── Vitality（5/5）──
UPDATE player SET photo_url = N'images/player/ZywOo.webp'   WHERE pname = N'ZywOo';
UPDATE player SET photo_url = N'images/player/ropz.webp'    WHERE pname = N'ropz';
UPDATE player SET photo_url = N'images/player/flameZ.webp'  WHERE pname = N'flameZ';
UPDATE player SET photo_url = N'images/player/mezii.webp'   WHERE pname = N'mezii';
UPDATE player SET country = N'United Kingdom'               WHERE pname = N'mezii';
UPDATE player SET photo_url = N'images/player/apEX.webp'    WHERE pname = N'apEX';

-- ── Falcons（5/5；NiKo → Niko.webp）──
UPDATE player SET photo_url = N'images/player/m0NESY.webp'  WHERE pname = N'm0NESY';
UPDATE player SET photo_url = N'images/player/kyousuke.webp' WHERE pname = N'kyousuke';
UPDATE player SET photo_url = N'images/player/TeSeS.webp'   WHERE pname = N'TeSeS';
UPDATE player SET photo_url = N'images/player/Niko.webp'    WHERE pname = N'NiKo';
UPDATE player SET photo_url = N'images/player/kyxsan.webp'  WHERE pname = N'kyxsan';

-- ── Natus Vincere（5/5）──
UPDATE player SET photo_url = N'images/player/makazze.webp'   WHERE pname = N'makazze';
UPDATE player SET photo_url = N'images/player/w0nderful.webp' WHERE pname = N'w0nderful';
UPDATE player SET photo_url = N'images/player/b1t.webp'     WHERE pname = N'b1t';
UPDATE player SET photo_url = N'images/player/iM.webp'      WHERE pname = N'iM';
UPDATE player SET photo_url = N'images/player/Aleksib.webp' WHERE pname = N'Aleksib';

-- ── FURIA（5/5）──
UPDATE player SET photo_url = N'images/player/KSCERATO.webp' WHERE pname = N'KSCERATO';
UPDATE player SET photo_url = N'images/player/molodoy.webp' WHERE pname = N'molodoy';
UPDATE player SET photo_url = N'images/player/YEKINDAR.webp' WHERE pname = N'YEKINDAR';
UPDATE player SET photo_url = N'images/player/yuurih.webp'  WHERE pname = N'yuurih';
UPDATE player SET photo_url = N'images/player/FalleN.webp'  WHERE pname = N'FalleN';

-- ── MOUZ（5/5）──
UPDATE player SET photo_url = N'images/player/xertioN.webp' WHERE pname = N'xertioN';
UPDATE player SET photo_url = N'images/player/Spinx.webp'   WHERE pname = N'Spinx';
UPDATE player SET photo_url = N'images/player/torzsi.webp'  WHERE pname = N'torzsi';
UPDATE player SET photo_url = N'images/player/Brollan.webp' WHERE pname = N'Brollan';
UPDATE player SET photo_url = N'images/player/Jimpphat.webp' WHERE pname = N'Jimpphat';

-- ── Legacy（5/5）──
UPDATE player SET photo_url = N'images/player/latto.webp'   WHERE pname = N'latto';
UPDATE player SET photo_url = N'images/player/dumau.webp'   WHERE pname = N'dumau';
UPDATE player SET photo_url = N'images/player/saadzin.webp' WHERE pname = N'saadzin';
UPDATE player SET photo_url = N'images/player/n1ssim.webp'  WHERE pname = N'n1ssim';
UPDATE player SET photo_url = N'images/player/arT.webp'     WHERE pname = N'arT';

-- ── FaZe（5/5）──
UPDATE player SET photo_url = N'images/player/frozen.webp'  WHERE pname = N'frozen';
UPDATE player SET photo_url = N'images/player/Twistzz.webp' WHERE pname = N'Twistzz';
UPDATE player SET photo_url = N'images/player/broky.webp'   WHERE pname = N'broky';
UPDATE player SET photo_url = N'images/player/jcobbb.webp'  WHERE pname = N'jcobbb';
UPDATE player SET photo_url = N'images/player/karrigan.webp' WHERE pname = N'karrigan';

-- ── Aurora（5/5）──
UPDATE player SET photo_url = N'images/player/Wicadia.webp' WHERE pname = N'Wicadia';
UPDATE player SET photo_url = N'images/player/XANTARES.webp' WHERE pname = N'XANTARES';
UPDATE player SET photo_url = N'images/player/woxic.webp'   WHERE pname = N'woxic';
UPDATE player SET photo_url = N'images/player/soulfly.webp' WHERE pname = N'soulfly';
UPDATE player SET photo_url = N'images/player/MAJ3R.webp'   WHERE pname = N'MAJ3R';

-- ── PARIVISION（5/5）──
UPDATE player SET photo_url = N'images/player/zweih.webp'   WHERE pname = N'zweih';
UPDATE player SET photo_url = N'images/player/Jame.webp'    WHERE pname = N'Jame';
UPDATE player SET photo_url = N'images/player/xiELO.webp'   WHERE pname = N'xiELO';
UPDATE player SET photo_url = N'images/player/BELCHONOKK.webp' WHERE pname = N'BELCHONOKK';
UPDATE player SET photo_url = N'images/player/nota.webp'    WHERE pname = N'nota';

-- ── The MongolZ（5/5）──
UPDATE player SET photo_url = N'images/player/910.webp'        WHERE pname = N'910';
UPDATE player SET photo_url = N'images/player/mzinho.webp'    WHERE pname = N'mzinho';
UPDATE player SET photo_url = N'images/player/controlez.webp' WHERE pname = N'controlez';
UPDATE player SET photo_url = N'images/player/bLitz.webp'     WHERE pname = N'bLitz';
UPDATE player SET photo_url = N'images/player/Techno.webp'    WHERE pname = N'Techno';

-- 以下队伍未满足 5/5，保持 NULL
-- Astralis / G2 / 3DMAX / B8 / FUT: 全队无对应图片
-- paiN: 库中仅 4 人；lux.webp 存在但 lux 未入库，其余 4 人无图

-- Verify
SELECT t.tname,
       COUNT(*) AS player_cnt,
       SUM(CASE WHEN p.photo_url IS NOT NULL THEN 1 ELSE 0 END) AS with_photo,
       SUM(CASE WHEN p.photo_url IS NULL THEN 1 ELSE 0 END) AS without_photo
FROM player p
JOIN team t ON p.tid = t.tid
WHERE t.tname IN (
    N'Spirit', N'Vitality', N'Falcons', N'Natus Vincere', N'FURIA', N'MOUZ',
    N'Astralis', N'Legacy', N'G2', N'FaZe', N'Aurora', N'3DMAX', N'B8', N'FUT',
    N'The MongolZ', N'paiN', N'PARIVISION'
)
GROUP BY t.tname
ORDER BY t.tname;
