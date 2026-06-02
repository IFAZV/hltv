-- SQL Server 版本建表脚本（由 hltv.sql 转换）
-- 适用：SQL Server 2016+

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'hltv')
BEGIN
    CREATE DATABASE hltv;
END
GO

USE hltv;
GO

-- 按外键依赖顺序删除表（若已存在）
DROP TABLE IF EXISTS player_match_stat;
DROP TABLE IF EXISTS match_stat;
DROP TABLE IF EXISTS [matches];
DROP TABLE IF EXISTS tournament_team;
DROP TABLE IF EXISTS player;
DROP TABLE IF EXISTS tournament;
DROP TABLE IF EXISTS team;
DROP TABLE IF EXISTS [user];
GO

-- =====================================
-- 1) team 队伍表
-- =====================================
CREATE TABLE team (
    tid INT IDENTITY(1,1) PRIMARY KEY,
    tname VARCHAR(100) NOT NULL UNIQUE,
    logo_url VARCHAR(255),
    point INT
);
GO

-- =====================================
-- 2) player 选手表
-- =====================================
CREATE TABLE player (
    pid INT IDENTITY(1,1) PRIMARY KEY,
    tid INT, -- 所属队伍
    pname VARCHAR(100) NOT NULL UNIQUE,
    country VARCHAR(100),
    photo_url VARCHAR(255),
    player_rating FLOAT, -- 个人数据
    FOREIGN KEY (tid) REFERENCES team(tid)
);
GO

-- =====================================
-- 3) tournament 赛事表
-- =====================================
CREATE TABLE tournament (
    tournament_id INT IDENTITY(1,1) PRIMARY KEY,
    tournament_name VARCHAR(100) NOT NULL,
    start_time DATETIME NOT NULL,
    end_time DATETIME NOT NULL,
    team_num VARCHAR(20), -- 参赛队伍数量
    location VARCHAR(100), -- 举办地点
    series VARCHAR(100), -- 赛事系列
    -- type 字段存储赛事级别：Major / S-tier / A-tier / B-tier / C-tier（默认 A-tier）
    [type] VARCHAR(20),
    photo_url VARCHAR(255), -- 赛事宣传图/海报（同 player.photo_url）
    status INT DEFAULT 0 -- 赛事状态 0未开始 1进行中 2已结束
);
GO

-- =====================================
-- 4) tournament_team 赛事-队伍关系表
-- =====================================
CREATE TABLE tournament_team (
    tid INT NOT NULL,
    tournament_id INT NOT NULL,
    status INT DEFAULT 0, -- 状态 1正常 0已淘汰
    placement VARCHAR(100), -- 队伍排名 n阶段/八强/四强/冠亚季军
    entry_stage VARCHAR(20), -- 加入比赛的阶段 S1/S2/S3
    PRIMARY KEY (tid, tournament_id),
    FOREIGN KEY (tid) REFERENCES team(tid),
    FOREIGN KEY (tournament_id) REFERENCES tournament(tournament_id)
);
GO

-- =====================================
-- 5) matches 单场比赛大局表
-- =====================================
CREATE TABLE [matches] (
    match_id INT IDENTITY(1,1) PRIMARY KEY,
    tournament_id INT NOT NULL, -- 赛事id
    tid1 INT NOT NULL, -- 本场比赛队伍id
    tid2 INT NOT NULL,
    team1_point INT DEFAULT 0, -- 赢得的局数
    team2_point INT DEFAULT 0,
    winner_tid INT, -- 胜者id
    match_time DATETIME NOT NULL,
    bo_n INT, -- 赛制
    match_stage VARCHAR(50), -- 比赛阶段 S1|S2|S3 瑞士轮, QF|SF|GF 季后赛
    status INT DEFAULT 0, -- 比赛状态 0未开始 1进行中 2已结束
    FOREIGN KEY (tid1) REFERENCES team(tid),
    FOREIGN KEY (tid2) REFERENCES team(tid),
    FOREIGN KEY (winner_tid) REFERENCES team(tid),
    FOREIGN KEY (tournament_id) REFERENCES tournament(tournament_id)
);
GO

-- =====================================
-- 6) match_stat 单场比赛小局表
-- =====================================
CREATE TABLE match_stat (
    stat_id INT IDENTITY(1,1) PRIMARY KEY,
    match_id INT NOT NULL,
    map_name VARCHAR(50) NOT NULL, -- 地图名称
    team1_round INT NOT NULL DEFAULT 0,
    team2_round INT NOT NULL DEFAULT 0,
    winning_tid INT,
    FOREIGN KEY (match_id) REFERENCES [matches](match_id),
    FOREIGN KEY (winning_tid) REFERENCES team(tid)
);
GO

-- =====================================
-- 7) player_match_stat 单场比赛小局选手数据
-- =====================================
CREATE TABLE player_match_stat (
    player_match_stat_id INT IDENTITY(1,1) PRIMARY KEY,
    match_id INT NOT NULL, -- 大局id
    stat_id INT NOT NULL, -- 小局id
    pid INT NOT NULL, -- 选手id
    [kill] INT,
    death INT,
    kast INT,
    adr FLOAT,
    swing FLOAT,
    rating FLOAT,
    FOREIGN KEY (match_id) REFERENCES [matches](match_id),
    FOREIGN KEY (stat_id) REFERENCES match_stat(stat_id),
    FOREIGN KEY (pid) REFERENCES player(pid)
);
GO

-- =====================================
-- 8) user 后台用户表（登录 / 注册 / 审核）
--
-- audit_status 审核状态（仅允许下列取值）：
--   PENDING   审核中（注册默认，不可登录）
--   APPROVED  审核通过（可登录）
--   REJECTED  审核拒绝（不可登录）
--
-- role 权限角色（仅允许下列取值）：
--   SUPER_ADMIN  超级管理员（审核注册、管理普通管理员）
--   ADMIN        普通管理员（审核通过后可增删业务数据）
-- =====================================
CREATE TABLE [user] (
    uid INT IDENTITY(1,1) PRIMARY KEY,              -- 用户主键
    username VARCHAR(50) NOT NULL UNIQUE,           -- 登录用户名
    password_hash VARCHAR(128) NOT NULL,            -- 密码哈希（SHA-256 + 盐）
    salt VARCHAR(32) NOT NULL,                      -- 密码盐值
    contact VARCHAR(100) NULL,                      -- 联系方式（选填）
    application_text NVARCHAR(1000) NOT NULL,       -- 注册申请说明
    audit_status VARCHAR(20) NOT NULL DEFAULT 'PENDING', -- 审核状态：PENDING | APPROVED | REJECTED
    role VARCHAR(20) NOT NULL DEFAULT 'ADMIN',      -- 权限角色：SUPER_ADMIN | ADMIN
    created_at DATETIME2 NOT NULL DEFAULT SYSDATETIME(), -- 创建时间
    updated_at DATETIME2 NULL,                      -- 最近更新时间
    CONSTRAINT CK_user_audit_status CHECK (audit_status IN ('PENDING', 'APPROVED', 'REJECTED')),
    CONSTRAINT CK_user_role CHECK (role IN ('SUPER_ADMIN', 'ADMIN'))
);
GO

-- 验证
SELECT * FROM team;
SELECT * FROM player;
GO
