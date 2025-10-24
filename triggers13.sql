-- create table employee (
--   emp_id     number primary key,
--   first_name varchar2(20),
--   last_name  varchar2(20),
--   position   varchar2(50),
--   salary     number,
--   joined_on  date
-- );
-- create or replace package del_control_pkg as
--   del_count number;
-- end del_control_pkg;
-- create or replace package body del_control_pkg as
-- begin
--   del_count := 0;
-- end del_control_pkg;

-- create or replace trigger trg_employee_delete_before_stmt
-- before delete on employee
-- begin
--   del_control_pkg.del_count := 0;
-- end;



-- create or replace trigger trg_employee_delete_row
-- before delete on employee
-- for each row
-- begin
--   del_control_pkg.del_count := del_control_pkg.del_count + 1;
-- end;

-- create or replace trigger trg_employee_delete_after_stmt
-- after delete on employee
-- declare
--   v_cnt number;
-- begin
--   v_cnt := del_control_pkg.del_count;
--   if v_cnt > 2 then
--     raise_application_error(
--       -20001,
--       'delete rejected: cannot delete more than 2 employees in a single statement (attempted: ' || v_cnt || ')'
--     );
--   end if;
-- end;
-- insert into employee(emp_id, first_name, last_name) values (401,'alex','one');
-- insert into employee(emp_id, first_name, last_name) values (402,'bella','two');
-- insert into employee(emp_id, first_name, last_name) values (403,'chris','three');

-- delete from employee where emp_id in (401,402);

-- insert into employee(emp_id, first_name, last_name) values (401,'alex','one');
-- insert into employee(emp_id, first_name, last_name) values (402,'bella','two');
-- insert into employee(emp_id, first_name, last_name) values (403,'chris','three');

-- select owner, object_name, object_type
-- from all_objects
-- where object_name = 'EMPLOYEE';

-- select object_name, status
-- from user_objects
-- where object_name = 'DEL_CONTROL_PKG';
-- select * from user_errors where name = 'TRG_EMPLOYEE_DELETE_AFTER_STMT';
