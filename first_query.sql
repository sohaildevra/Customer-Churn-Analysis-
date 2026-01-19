SELECT top 5 
    c.first_name + ' '+ c.last_name AS full_name,
    oi.total_price,
    o.shipping_fee,
    (oi.total_price + o.shipping_fee) AS grand_total
FROM [orders (2)] AS o
JOIN [customers (1)] AS c ON c.customer_id = o.customer_id
JOIN order_items AS oi ON oi.order_id = o.order_id
WHERE o.status = 'completed'
GROUP BY c.first_name + ' '+ c.last_name, oi.total_price, o.shipping_fee 
ORDER BY grand_total DESC


select first_name 
from [customers (1)] as c 
join [orders (2)] as o on c.customer_id = o.customer_id
where order_id = 1001


select * from [orders (2)] 
where shipping_fee in (10,20);

select * from [orders (2)] 
where shipping_fee between 10 and 20 

select   DATEPART(weekday ,'2025-04-02') as new2 

select * from [orders (2)] 
where shipping_fee >10 and shipping_fee <20


select * from products as p 
join order_items as o on o.product_id = p.product_id

with cte as  
(select product_name ,avg(unit_price) as avg_total
from products as p 
join order_items as o on o.product_id= p.product_id
group by product_name
) 

SELECT c.customer_id, c.first_name, c.last_name
FROM [customers (1)] as  c
WHERE c.customer_id IN (
    SELECT customer_id 
    FROM [orders (2)]  
    WHERE order_date BETWEEN '2024-07-01' AND '2024-12-31'
    EXCEPT
    SELECT customer_id 
    FROM [orders (2)] 
    WHERE order_date >= '2025-01-01'
);


select max(order_date ) as recent
from [orders (2)]

select * from [orders (2)]
select * from products
select * from order_items


 select p.category , sum(o.total_price) as new_total
 from order_items as o 
 join products as p on o.product_id = p.product_id
 join [orders (2)] as ord on o.order_id = ord.order_id
WHERE ord.order_date >= DATEADD(day, -180, GETDATE())
 group by p.category
 order by new_total desc 

 