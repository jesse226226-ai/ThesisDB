-- ============================================================================
--  数据库原理与应用 · 实验作业：论文指导系统（ThesisDB）
--  一、数据库操作（5 分，课程目标 1）
--  运行环境：MySQL 8.0 / InnoDB / utf8mb4
--  说明：每个题目以 “-- @Q 题号 | 分值 | 标题” 开头，便于逐题运行与批改。
-- ============================================================================

-- @Q 1.1 | 5分 | 创建数据库 ThesisDB 并设为当前数据库

-- (1) 创建名为 ThesisDB 的实验数据库
--     显式指定字符集：三张表都要存中文（姓名、院系、论文题目），
--     不指定会跟随服务器默认值，换一台机器可能出现乱码。
--     这里只固定字符集、不固定排序规则（COLLATE）：排序规则交给服务器默认值，
--     这样“连接默认排序规则”和“表列排序规则”始终一致。
--     （若在 MySQL 8 上把库定成 utf8mb4_general_ci，而客户端连接用的是
--      utf8mb4_0900_ai_ci，第五题存储过程里 p_tno 与 Tno 比较会报
--      ERROR 1267 Illegal mix of collations。）
CREATE DATABASE IF NOT EXISTS ThesisDB
    DEFAULT CHARACTER SET utf8mb4;

-- (2) 将 ThesisDB 设为当前使用的数据库
USE ThesisDB;

-- (3) 确认结果
SELECT DATABASE()               AS 当前数据库,
       @@version                AS MySQL版本,
       @@character_set_database AS 数据库字符集,
       @@collation_database     AS 排序规则;
