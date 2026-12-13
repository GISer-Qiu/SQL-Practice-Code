/* ==========================================================
   学校学生选课与成绩管理数据库
   一共 5 张表：教师表、班级表、学生表、课程表、成绩表
   ========================================================== */

-- 如果提示数据库已存在，先去掉下一行前面的“--”单独执行一次，再重新执行整个脚本
-- drop database schoolstudentdb;

-- 第 1 步：创建数据库
create database schoolstudentdb
on primary
(
    name = schoolstudentdb_data,
    filename = 'D:\6_Code\database_temp\schoolstudentdb_data.mdf',
    size = 5mb,
    filegrowth = 5mb
);
log on
(
    name = schoolstudentdb_log,
    filename = 'D:\6_Code\database_temp\schoolstudentdb_log.ldf',
    size = 1mb,
    filegrowth = 1mb
);
go

-- 第 2 步：切换到刚建好的数据库
use schoolstudentdb;
go

-- 第 3 步：建表。先建被引用的表，再建引用别人的表

-- 第 1 张表：教师表，教师编号是主键
create table 教师表
(
    教师编号   char(6)       primary key,
    姓名       nvarchar(20)  not null,
    性别       nchar(1)      not null check (性别 in (n'男', n'女')),
    职称       nvarchar(20)  not null check (职称 in (n'教授', n'副教授', n'讲师', n'助教')),
    所属学院   nvarchar(30)  not null,
    入职日期   date          not null,
    联系电话   varchar(20)
);
go

-- 第 2 张表：班级表，班主任编号来自教师表（这是外键）
create table 班级表
(
    班级编号   char(6)       primary key,
    班级名称   nvarchar(30)  not null,
    年级       nvarchar(10)  not null,
    所属学院   nvarchar(30)  not null,
    班主任编号 char(6)       not null references 教师表(教师编号),
    班级人数   int           not null
);
go

-- 第 3 张表：学生表，班级编号来自班级表（这是外键）
create table 学生表
(
    学号       char(8)       primary key,
    姓名       nvarchar(20)  not null,
    性别       nchar(1)      not null check (性别 in (n'男', n'女')),
    出生日期   date          not null,
    班级编号   char(6)       not null references 班级表(班级编号),
    入学日期   date          not null,
    联系电话   varchar(20)
);
go

-- 第 4 张表：课程表，授课教师编号来自教师表（这是外键）
create table 课程表
(
    课程编号     char(5)       primary key,
    课程名称     nvarchar(40)  not null,
    学分         decimal(3,1)  not null check (学分 between 0.5 and 10),
    学时         int           not null,
    课程类型     nvarchar(10)  not null,
    授课教师编号 char(6)       not null references 教师表(教师编号),
    开课学院     nvarchar(30)  not null
);
go

-- 第 5 张表：成绩表，学号和课程编号都来自前面的表（两个外键）
create table 成绩表
(
    学号       char(8)       not null references 学生表(学号),
    课程编号   char(5)       not null references 课程表(课程编号),
    成绩       float         null check (成绩 between 0 and 100),
    考试学期   nvarchar(12)  not null,
    考试日期   date          not null,
    primary key (学号, 课程编号)
);
go