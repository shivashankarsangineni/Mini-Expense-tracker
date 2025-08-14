-- create table for expenses
create table expenses (
    id integer primary key auto_increment,
    category varchar(50),
    amount decimal(10,2),
    date date
);

-- insert some sample expenses
insert into expenses (category, amount, date) values
('Food', 150.50, '2025-08-01'),
('Transport', 50.00, '2025-08-02'),
('Entertainment', 200.00, '2025-08-03'),
('Food', 100.00, '2025-08-05'),
('Shopping', 500.00, '2025-08-06');

-- total expenses in august 2025
select sum(amount) as total_spent
from expenses
where month(date) = 8 and year(date) = 2025;

-- top 3 expense categories
select category, sum(amount) as total
from expenses
group by category
order by total desc
limit 3;