-- ============================================================================
--  二、数据表操作（35 分，课程目标 2）
--  建表顺序：Student → Tutor → Guidance（Guidance 依赖前两张表）
--  删除顺序相反，否则外键会阻止删除。
-- ============================================================================

USE ThesisDB;

-- @Q 2.0 | 准备 | 清理旧表（保证脚本可反复运行）

DROP TABLE IF EXISTS Guidance;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Tutor;


-- @Q 2.1 | 10分 | 创建学生表 Student（Sno 主键、Sname 非空、Ssex 只能取“男/女”）

CREATE TABLE Student (
    Sno    CHAR(10)    NOT NULL COMMENT '学号',
    Sname  VARCHAR(20) NOT NULL COMMENT '姓名',
    Ssex   CHAR(2)     NULL     COMMENT '性别',
    Sage   INT         NULL     COMMENT '年龄',
    Sdept  VARCHAR(30) NULL     COMMENT '所在院系',
    Sclass VARCHAR(20) NULL     COMMENT '班级',
    PRIMARY KEY (Sno),
    -- 用 CHECK 约束把取值限定在两个值，比只在应用层判断更可靠
    CONSTRAINT ck_student_sex CHECK (Ssex IN ('男','女'))
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COMMENT = '学生表';

-- 运行结果：查看实际建表语句
SHOW CREATE TABLE Student;


-- @Q 2.2 | 8分 | 创建导师表 Tutor（Tno 主键、Tname 非空、Ttitle 默认“讲师”）

CREATE TABLE Tutor (
    Tno    CHAR(6)     NOT NULL COMMENT '导师编号',
    Tname  VARCHAR(20) NOT NULL COMMENT '姓名',
    Ttitle VARCHAR(20) NULL DEFAULT '讲师' COMMENT '职称',
    Tdept  VARCHAR(30) NULL COMMENT '所属院系',
    Ttel   VARCHAR(15) NULL COMMENT '联系电话',
    PRIMARY KEY (Tno)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COMMENT = '导师表';

SHOW CREATE TABLE Tutor;


-- @Q 2.3 | 12分 | 创建论文指导表 Guidance（联合主键 + 两个外键 + 成绩 0~100）

-- 联合主键 (Sno,Tno) 保证“同一学生对同一导师只存一条记录”；
-- 学生与导师的多对多关系由行数体现：一个学生可对应多个导师，
-- 一个导师也可对应多个学生。
CREATE TABLE Guidance (
    Sno    CHAR(10)     NOT NULL COMMENT '学号',
    Tno    CHAR(6)      NOT NULL COMMENT '导师编号',
    Ptitle VARCHAR(60)  NULL     COMMENT '论文题目',
    Pdate  DATE         NULL     COMMENT '立题日期',
    Pscore DECIMAL(5,2) NULL     COMMENT '指导成绩',
    PRIMARY KEY (Sno, Tno),
    CONSTRAINT fk_guidance_student FOREIGN KEY (Sno)
        REFERENCES Student (Sno),
    CONSTRAINT fk_guidance_tutor FOREIGN KEY (Tno)
        REFERENCES Tutor (Tno),
    -- 成绩 0~100；NULL 表示尚未评分，不算违反约束
    CONSTRAINT ck_guidance_score CHECK (Pscore BETWEEN 0 AND 100)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COMMENT = '论文指导表';

SHOW CREATE TABLE Guidance;


-- @Q 2.4 | 5分 | 建索引 idx_sdept 与增加 Temail 列

-- (1) 在 Student.Sdept 上创建普通索引 idx_sdept
--     按院系筛选/统计是高频操作，建索引可避免全表扫描
CREATE INDEX idx_sdept ON Student (Sdept);

-- (2) Tutor 表增加一列 Temail，varchar(40)
ALTER TABLE Tutor ADD COLUMN Temail VARCHAR(40) NULL COMMENT '电子邮箱';

-- 运行结果
SHOW INDEX FROM Student WHERE Key_name = 'idx_sdept';
SHOW CREATE TABLE Tutor;
