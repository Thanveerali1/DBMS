-- create table employee (
--   emp_id     number primary key,
--   first_name varchar2(20),
--   last_name  varchar2(20),
--   position   varchar2(50),
--   salary     number,
--   joined_on  date
-- );


-- create table oldemployee (
--   emp_id     number,
--   first_name varchar2(20),
--   last_name  varchar2(20),
--   position   varchar2(50),
--   salary     number,
--   joined_on  date,
--   deleted_by varchar2(30)   
-- );



-- create or replace trigger trg_employee
--   after delete on employee
--   for each row
-- begin
--   insert into oldemployee (
--     emp_id,
--     first_name,
--     last_name,
--     position,
--     salary,
--     joined_on,
--     deleted_by
--   ) values (
--     :old.emp_id,
--     :old.first_name,
--     :old.last_name,
--     :old.position,
--     :old.salary,
--     :old.joined_on,
--     user
--   );
-- end;
-- insert into employee (emp_id, first_name, last_name, position, salary, joined_on)
-- values (101, 'rahul', 'kumar', 'developer', 45000, to_date('2023-06-01','yyyy-mm-dd'));
-- delete from employee where emp_id = 101;

select emp_id, first_name, last_name, position, salary, joined_on, deleted_by
from oldemployee
order by emp_id;
