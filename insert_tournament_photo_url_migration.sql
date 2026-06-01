-- tournament 表新增 photo_url（同 player.photo_url，存 static 下相对路径如 images/xxx.jpg）
-- 已有库执行一次即可

IF NOT EXISTS (SELECT 1 FROM sys.columns WHERE object_id = OBJECT_ID('tournament') AND name = 'photo_url')
    ALTER TABLE tournament ADD photo_url VARCHAR(255);
