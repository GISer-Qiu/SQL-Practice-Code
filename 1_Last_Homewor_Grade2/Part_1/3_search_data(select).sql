-- 第 5 步：看看每张表有多少条数据
select count(*) as 教师表条数 from 教师表;
select count(*) as 班级表条数 from 班级表;
select count(*) as 学生表条数 from 学生表;
select count(*) as 课程表条数 from 课程表;
select count(*) as 成绩表条数 from 成绩表;
go

-- 顺便看一眼成绩表里的前几行
select top 5 * from 成绩表;
go