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
    match_stage VARCHAR(50), -- 比赛阶段 阶段n/八强/四强/半决/总决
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
    kd FLOAT, -- 数据↓
    mks INT,
    kast INT,
    one_vs_x INT,
    [kill] INT,
    headshot INT,
    assist INT,
    death INT,
    adr FLOAT,
    swing FLOAT,
    rating FLOAT, -- 数据↑
    FOREIGN KEY (match_id) REFERENCES [matches](match_id),
    FOREIGN KEY (stat_id) REFERENCES match_stat(stat_id),
    FOREIGN KEY (pid) REFERENCES player(pid)
);
GO

-- 验证
SELECT * FROM team;
SELECT * FROM player;
GO
