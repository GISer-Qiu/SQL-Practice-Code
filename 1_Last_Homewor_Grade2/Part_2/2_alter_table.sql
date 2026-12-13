use schoolstudentdb;
go

-- 1. 增加列：给教师表加一个可空的电子邮箱
alter table 教师表
    add 电子邮箱 nvarchar(50) null;
go

-- 2. 修改列：把姓名长度从 nvarchar(20) 放宽到 nvarchar(30)
alter table 教师表
    alter column 姓名 nvarchar(30) not null;
go

-- 3. 增加带默认值的列：给已有数据自动填上"群众"
alter table 学生表
    add 政治面貌 nvarchar(10) not null
        constraint DF_学生表_政治面貌 default N'群众';
go

-- 4. 增加约束：要求课程表的学时大于 0
alter table 课程表
    add constraint CK_课程表_学时 check (学时 > 0);
go

-- 5. 删除约束
alter table 课程表
    drop constraint CK_课程表_学时;
go

-- 6. 删除带默认值的列：必须先删默认约束，再删列
alter table 学生表
    drop constraint DF_学生表_政治面貌;
alter table 学生表
    drop column 政治面貌;
go