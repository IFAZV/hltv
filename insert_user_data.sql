-- =====================================
-- 首个超级管理员种子数据
-- 前置：已执行 create_user_table.sql
--
-- 登录账号：IFAZV
-- 登录密码：JX82225756OK（明文仅用于首次登录，勿提交到公开仓库）
--
-- salt     = ifazvSeed001
-- hash     = Base64( SHA-256( salt + password ) )
--          = K/41DUay6EcOsVrF6mZJwS/lYqpenn0x/XTFS4bTPIM=
-- =====================================
USE hltv;
GO

IF NOT EXISTS (SELECT 1 FROM dbo.[user] WHERE username = 'IFAZV')
BEGIN
    INSERT INTO dbo.[user] (
        username,
        password_hash,
        salt,
        contact,
        application_text,
        audit_status,
        role
    ) VALUES (
        'IFAZV',
        'K/41DUay6EcOsVrF6mZJwS/lYqpenn0x/XTFS4bTPIM=',
        'ifazvSeed001',
        NULL,
        N'系统内置超级管理员账号',
        'APPROVED',
        'SUPER_ADMIN'
    );
    PRINT N'已插入超级管理员 IFAZV';
END
ELSE
BEGIN
    PRINT N'用户名 IFAZV 已存在，跳过插入';
END
GO

-- 验证
SELECT uid, username, audit_status, role, created_at
FROM dbo.[user]
WHERE username = 'IFAZV';
GO
