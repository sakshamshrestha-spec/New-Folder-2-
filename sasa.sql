CREATE TABLE accounts (
    acc_no INT PRIMARY KEY,
    name VARCHAR(50),
    balance INT
);

INSERT INTO accounts VALUES (1,'Shyam',50000);
INSERT INTO accounts VALUES (2,'Sita',30000);

START TRANSACTION;

UPDATE accounts 
SET balance = balance - 10000
WHERE acc_no = 2;

UPDATE accounts
SET balance = balance + 10000
WHERE acc_no = 1;

ROLLBACK;

SELECT * FROM accounts;

create table employees (
emp_id int primary key,
name varchar(100),
salary decimal(10,2)
);

create table salary_log(
log_id int auto_increment primary key,
emp_id int,
old_salary decimal(10,2),
new_salary decimal (10,2),
updated_at timestamp default current_timestamp
);


delimiter $$
create trigger check_salary
before insert on employees
for each row 
begin
if new.salary < 10000 then
signal sqlstate '45000'
set message_text = 'salary must be at least 10000';
end if;
end $$
Delimiter ;


Delimiter $$
create trigger log_salary_update
after update on employees
for each row
begin
insert into salary_log(emp_id,old_salary,new_salary)
values(old.emp_id,old.salary,new.salary);
end$$
Delimiter ;

#store procedure

Delimiter $$
create procedure getEmployees()
Begin
select * from employees;
end
$$
Delimiter ;
call getEmployees();


create procedure addEmployee(
in p_id int, in p_name varchar(100),
in p_salary decimal(10,2)
)
begin
insert into employees 
values(p_id,p_name,p_salary) 
end $$
Delimiter ;
call addEmployee(5,'Hari',20000)


Delimiter $$
create procedure updateSalary(
in p_id int, in new_salary decimal(10,2))
begin
update employees
set salary = new_salary 
where emp_id= p_id;
end$$
Delimiter ; 
call updateSalary(1,30000);


DELIMITER $$

CREATE PROCEDURE transfer_money(
    IN from_acc INT,
    IN to_acc INT,
    IN amount INT
)
BEGIN

START TRANSACTION;

UPDATE accounts
SET balance = balance - amount
WHERE acc_no = from_acc;

UPDATE accounts
SET balance = balance + amount
WHERE acc_no = to_acc;

COMMIT;

END $$

DELIMITER ;
CALL transfer_money(1,2,5000);