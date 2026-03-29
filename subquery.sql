select avg(amount) from accounts;
select * from accounts
where amount > (
	select avg(amount) from accounts
);

UPDATE accounts
SET amount = amount + 1000
WHERE amount < (
    SELECT avg_amount
    FROM (
        SELECT AVG(amount) AS avg_amount
        FROM accounts
    ) AS temp
);

explain update accounts a
join (
	select avg(amount) as avg_amount from accounts
) t
on a.amount < t.avg_amount
set a.amount = a.amount + 1000;

select * from accounts;
with avg_salary as(
	select avg(amount) as Average from accounts
),
high_salary as (
	select max(amount) as High from accounts
) select * from avg_salary;