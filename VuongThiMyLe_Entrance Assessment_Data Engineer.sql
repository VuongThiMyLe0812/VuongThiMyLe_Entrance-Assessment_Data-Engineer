CREATE DATABASE Orders
USE Orders 
CREATE TABLE orders (
    order_id      INT,
    order_date    DATE, 
    customer_id   INT,
    amount        DECIMAL(10, 2),
    status        NVARCHAR(50)
)

INSERT INTO orders (order_id, order_date, customer_id, amount, status) VALUES
(1, '2025-09-01', 1001, 250, 'completed'),
(2, '2025-09-01', 1002, 300, 'pending'),
(3, '2025-09-02', 1001, 100, 'completed'),
(4, '2025-09-02', 1003, 50, 'completed'),
(5, '2025-09-03', 1004, 400, 'pending');

SELECT
    order_date AS date,       
    SUM(amount) AS amount     
FROM
    orders                   
WHERE
    status = 'completed'      
GROUP BY
    order_date                
ORDER BY
    order_date;            
	
