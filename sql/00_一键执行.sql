-- ============================================================================
--  一键执行全部题目
--  用法（在 sql 目录下执行，SOURCE 路径相对当前目录）：
--      cd /d D:\T\ThesisDB_作业提交\sql
--      mysql -u root -p --default-character-set=utf8mb4 < 00_一键执行.sql
--  或在 MySQL 命令行里：
--      mysql> source D:/T/ThesisDB_作业提交/sql/00_一键执行.sql
--  说明：脚本会先 DROP 掉旧表再重建，可反复执行。
-- ============================================================================

SOURCE 01_database.sql;
SOURCE 02_tables.sql;
SOURCE 03_data_update.sql;
SOURCE 04_queries.sql;
SOURCE 05_view_proc.sql;

-- 执行完毕后的整体核对
USE ThesisDB;
SELECT '学生' AS 表名, COUNT(*) AS 记录数 FROM Student
UNION ALL SELECT '导师',   COUNT(*) FROM Tutor
UNION ALL SELECT '指导',   COUNT(*) FROM Guidance;
