-- ShopEasy QA Testing Project
-- SQL Queries for Data Validation

-- 1. Retrieve all users
SELECT *
FROM users;

-- 2. Retrieve user name and email
SELECT name, email
FROM users;

-- 3. Find a user by email
SELECT *
FROM users
WHERE email = 'gabriel@test.com';

-- 4. Retrieve active users
SELECT *
FROM users
WHERE status = 'Active';

-- 5. Count active users
SELECT COUNT(*)
FROM users
WHERE status = 'Active';

-- 6. Retrieve inactive users
SELECT *
FROM users
WHERE status = 'Inactive';

-- 7. Retrieve orders above 100
SELECT *
FROM orders
WHERE total > 100;

-- 8. Retrieve approved orders above 100
SELECT *
FROM orders
WHERE status = 'Approved'
AND total > 100;

-- 9. Sort orders from highest to lowest value
SELECT *
FROM orders
ORDER BY total DESC;

-- 10. Count orders by status
SELECT status, COUNT(*)
FROM orders
GROUP BY status;

-- 11. Retrieve user names and order totals
SELECT users.name, orders.total
FROM users
INNER JOIN orders
ON users.id = orders.user_id;
