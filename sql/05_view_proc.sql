-- ============================================================================
--  五、视图及存储过程（20 分，课程目标 4）
-- ============================================================================

USE ThesisDB;

-- @Q 5.1 | 10分 | 创建视图 V_Thesis，并查询指导成绩不低于 85 分的记录

-- 视图把三张表的连接结果固化下来，查询时不必重复写 JOIN。
-- 用 OR REPLACE 便于脚本重复运行。
CREATE OR REPLACE VIEW V_Thesis AS
SELECT s.Sno    AS Sno,      -- 学号
       s.Sname  AS Sname,    -- 姓名
       g.Ptitle AS Ptitle,   -- 论文题目
       t.Tname  AS Tname,    -- 导师姓名
       g.Pscore AS Pscore    -- 指导成绩
  FROM Student  s
  JOIN Guidance g ON g.Sno = s.Sno
  JOIN Tutor    t ON t.Tno = g.Tno;

-- 查看视图结构与全部数据
SHOW CREATE VIEW V_Thesis;
SELECT * FROM V_Thesis ORDER BY Sno;

-- 基于视图查询指导成绩不低于 85 分的记录
SELECT Sno AS 学号, Sname AS 姓名, Ptitle AS 论文题目, Tname AS 导师姓名, Pscore AS 指导成绩
  FROM V_Thesis
 WHERE Pscore >= 85
 ORDER BY Pscore DESC;


-- @Q 5.2 | 10分 | 创建存储过程 Proc_Advisor 并按导师编号查询

DROP PROCEDURE IF EXISTS Proc_Advisor;

DELIMITER $$
CREATE PROCEDURE Proc_Advisor(IN p_tno CHAR(6))
BEGIN
    -- 输入导师编号，返回该导师所指导学生的学号、姓名与论文题目
    SELECT s.Sno    AS 学号,
           s.Sname  AS 姓名,
           g.Ptitle AS 论文题目
      FROM Guidance g
      JOIN Student  s ON s.Sno = g.Sno
     WHERE g.Tno = p_tno
     ORDER BY s.Sno;
END$$
DELIMITER ;

-- 查看存储过程定义
SHOW CREATE PROCEDURE Proc_Advisor;

-- 调用：查询导师 T0001 指导的学生
CALL Proc_Advisor('T0001');
