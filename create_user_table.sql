-- =====================================
-- user 后台用户表（登录 / 注册 / 审核）
--
-- audit_status 审核状态（仅允许下列取值）：
--   PENDING   审核中（注册默认，不可登录）
--   APPROVED  审核通过（可登录）
--   REJECTED  审核拒绝（不可登录，可重新申请需业务另行处理）
--
-- role 权限角色（仅允许下列取值）：
--   SUPER_ADMIN  超级管理员（审核注册、管理普通管理员账号）
--   ADMIN        普通管理员（审核通过后可增删业务数据，不可管理其他管理员）
-- =====================================
USE hltv;
GO

IF OBJECT_ID(N'dbo.[user]', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.[user] (
        uid INT IDENTITY(1,1) PRIMARY KEY,              -- 用户主键
        username VARCHAR(50) NOT NULL UNIQUE,           -- 登录用户名
        password_hash VARCHAR(128) NOT NULL,            -- 密码哈希（SHA-256 + 盐）
        salt VARCHAR(32) NOT NULL,                      -- 密码盐值
        contact VARCHAR(100) NULL,                      -- 联系方式（手机或邮箱，选填）
        application_text NVARCHAR(1000) NOT NULL,       -- 注册申请说明
        audit_status VARCHAR(20) NOT NULL DEFAULT 'PENDING', -- 审核状态：PENDING | APPROVED | REJECTED
        role VARCHAR(20) NOT NULL DEFAULT 'ADMIN',      -- 权限角色：SUPER_ADMIN | ADMIN
        created_at DATETIME2 NOT NULL DEFAULT SYSDATETIME(), -- 创建时间
        updated_at DATETIME2 NULL,                      -- 最近更新时间（审核等操作后写入）
        CONSTRAINT CK_user_audit_status CHECK (audit_status IN ('PENDING', 'APPROVED', 'REJECTED')),
        CONSTRAINT CK_user_role CHECK (role IN ('SUPER_ADMIN', 'ADMIN'))
    );
END
GO
