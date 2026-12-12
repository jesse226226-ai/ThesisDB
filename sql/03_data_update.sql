-- ============================================================================
--  三、数据更新与删除（10 分，课程目标 3）
-- ============================================================================

USE ThesisDB;

-- @Q 3.1 | 5分 | 向三张表插入测试数据（Student/Tutor 各 ≥2 条，Guidance ≥3 条）

-- (1) 学生表 5 条
INSERT INTO Student (Sno, Sname, Ssex, Sage, Sdept, Sclass) VALUES
    ('2024010001', '陈静', '女', 20, '计算机学院',   '计科2024-1'),
    ('2024010002', '赵敏', '女', 21, '软件学院',     '软件2024-1'),
    ('2024010003', '孙浩', '男', 20, '计算机学院',   '计科2024-3'),
    ('2024010004', '周琳', '女', 19, '信息管理学院', '信管2024-1'),
    ('2024010005', '吴磊', '男', 22, '软件学院',     '软件2024-2');

-- (2) 导师表 4 条
--     T0004 故意不安排学生，用于检验“含指导人数为 0 的导师”那一题
INSERT INTO Tutor (Tno, Tname, Ttitle, Tdept, Ttel, Temail) VALUES
    ('T0001', '张伟', '教授',   '计算机学院',   '13800001111', 'zhangwei@example.edu.cn'),
    ('T0002', '李娜', '副教授', '软件学院',     '13800002222', 'lina@example.edu.cn'),
    ('T0003', '王强', '讲师',   '计算机学院',   '13800003333', 'wangqiang@example.edu.cn'),
    ('T0004', '刘洋', '教授',   '信息管理学院', '13800004444', 'liuyang@example.edu.cn');

-- (3) 论文指导表 4 条
--     陈静同时由 T0001、T0003 指导，体现学生与导师的多对多关系；
--     赵敏那条 Pscore 留空，用于后面的“置为 60”
INSERT INTO Guidance (Sno, Tno, Ptitle, Pdate, Pscore) VALUES
    ('2024010001', 'T0001', '基于深度学习的图像超分辨率重建方法研究', '2024-09-10', 92.50),
    ('2024010001', 'T0003', '多源异构数据融合的关键技术研究',         '2024-09-20', 88.00),
    ('2024010002', 'T0002', '面向微服务架构的性能监控系统设计与实现', '2024-09-12', NULL),
    ('2024010005', 'T0001', '基于区块链的科研数据共享平台关键技术研究', '2024-09-15', 78.00);

-- (4) 运行结果核对
SELECT 'Student'  AS 表名, COUNT(*) AS 记录数 FROM Student
UNION ALL SELECT 'Tutor',    COUNT(*) FROM Tutor
UNION ALL SELECT 'Guidance', COUNT(*) FROM Guidance;

SELECT * FROM Guidance ORDER BY Sno, Tno;


-- @Q 3.2 | 5分 | 修改职称、填充空成绩、删除无指导记录的指定班级学生

-- (1) 将导师编号为 T0003 的导师职称修改为“副教授”
SELECT Tno, Tname, Ttitle AS 修改前职称 FROM Tutor WHERE Tno = 'T0003';

UPDATE Tutor
   SET Ttitle = '副教授'
 WHERE Tno = 'T0003';

SELECT Tno, Tname, Ttitle AS 修改后职称 FROM Tutor WHERE Tno = 'T0003';

-- (2) 将 Guidance 表中 Pscore 为空的记录统一置为 60
SELECT Sno, Tno, Pscore AS 修改前成绩 FROM Guidance WHERE Pscore IS NULL;

UPDATE Guidance
   SET Pscore = 60
 WHERE Pscore IS NULL;

SELECT Sno, Tno, Pscore AS 修改后成绩 FROM Guidance WHERE Tno = 'T0002';

-- (3) 删除班级为“计科2024-3”且尚无指导记录的学生
--     两个条件必须同时满足：有指导记录的学生即使在该班也不能删（外键约束）
SELECT Sno, Sname, Sclass FROM Student WHERE Sclass = '计科2024-3';

DELETE FROM Student
 WHERE Sclass = '计科2024-3'
   -- 相关子查询：该学生在 Guidance 中一条记录都没有
   AND NOT EXISTS (SELECT 1 FROM Guidance g WHERE g.Sno = Student.Sno);

-- 等价写法（MySQL 多表删除）：
-- DELETE s FROM Student s LEFT JOIN Guidance g ON g.Sno = s.Sno
--  WHERE s.Sclass = '计科2024-3' AND g.Sno IS NULL;

-- 运行结果：该班已无记录，其余学生不受影响
SELECT Sno, Sname, Sclass FROM Student WHERE Sclass = '计科2024-3';
SELECT COUNT(*) AS 剩余学生数 FROM Student;
SELECT Sno, Sname, Sclass FROM Student ORDER BY Sno;
