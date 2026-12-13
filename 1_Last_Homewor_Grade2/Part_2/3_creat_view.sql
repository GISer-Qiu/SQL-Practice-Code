-- 第一步：建（执行一次就够）
create view vw_学生性别
as
select 学号, 姓名, 性别 from 学生表;
go

-- 第二步：看（以后随便查）
select * from vw_学生性别;
select * from vw_学生性别 where 性别 = N'男';
