-- ============================================================================
--  四、数据查询（30 分，课程目标 3）
-- ============================================================================

USE ThesisDB;

-- @Q 4.1 | 5分 | 查询所有女生的学号、姓名与所在院系，按学号升序

SELECT Sno AS 学号, Sname AS 姓名, Sdept AS 所在院系
  FROM Student
 WHERE Ssex = '女'
 ORDER BY Sno ASC;


-- @Q 4.2 | 5分 | 查询职称为“教授”或“副教授”的导师编号、姓名与所属院系

-- IN 等价于两个 OR 条件的并集，写法更简洁
SELECT Tno AS 导师编号, Tname AS 姓名, Tdept AS 所属院系
  FROM Tutor
 WHERE Ttitle IN ('教授', '副教授')
 ORDER BY Tno;


-- @Q 4.3 | 5分 | 查询每位学生的学号、姓名、论文题目及其指导导师姓名（三表连接）

SELECT s.Sno    AS 学号,
       s.Sname  AS 姓名,
       g.Ptitle AS 论文题目,
       t.Tname  AS 导师姓名
  FROM Student  s
  JOIN Guidance g ON g.Sno = s.Sno
  JOIN Tutor    t ON t.Tno = g.Tno
 ORDER BY s.Sno, t.Tno;

-- 说明：若要连“还没有导师的学生”一起列出，把两个 JOIN 换成 LEFT JOIN，
--       导师姓名会是 NULL。本题要求的是“有指导记录的对应关系”，用内连接。


-- @Q 4.4 | 5分 | 统计各位导师指导的学生人数（含 0 人），按人数降序

-- 必须用 LEFT JOIN：内连接会把 T0004 这种没有学生的导师过滤掉
SELECT t.Tno          AS 导师编号,
       t.Tname        AS 姓名,
       COUNT(g.Sno)   AS 指导人数
  FROM Tutor    t
  LEFT JOIN Guidance g ON g.Tno = t.Tno
 GROUP BY t.Tno, t.Tname
 ORDER BY 指导人数 DESC, t.Tno ASC;


-- @Q 4.5 | 5分 | 查询指导成绩高于全部指导记录平均成绩的论文题目、学生姓名与成绩

-- 标量子查询先算出全局平均分，再与外层每一行比较
SELECT g.Ptitle AS 论文题目,
       s.Sname  AS 学生姓名,
       g.Pscore AS 指导成绩
  FROM Guidance g
  JOIN Student  s ON s.Sno = g.Sno
 WHERE g.Pscore > (SELECT AVG(Pscore) FROM Guidance)
 ORDER BY g.Pscore DESC;

-- 运行结果：顺便显示平均值，便于核对
SELECT ROUND(AVG(Pscore), 2) AS 全部指导记录平均成绩 FROM Guidance;


-- @Q 4.6 | 5分 | 查询尚未分配论文指导导师的学生学号与姓名

-- 方案一：NOT EXISTS（推荐，语义最直白，且能正确处理 NULL）
SELECT Sno AS 学号, Sname AS 姓名
  FROM Student s
 WHERE NOT EXISTS (SELECT 1 FROM Guidance g WHERE g.Sno = s.Sno)
 ORDER BY Sno;

-- 方案二（等价写法）：LEFT JOIN ... IS NULL
-- SELECT s.Sno, s.Sname FROM Student s
--   LEFT JOIN Guidance g ON g.Sno = s.Sno
--  WHERE g.Sno IS NULL;
