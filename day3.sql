CREATE TABLE drivers (
    driver_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    rating DECIMAL(2,1),
    joined_date DATE
);

CREATE TABLE rides (
    ride_id INT PRIMARY KEY,
    driver_id INT,
    rider_name VARCHAR(50),
    fare INT,
    distance_km INT,
    status VARCHAR(20),
    ride_date DATE
);

INSERT INTO drivers VALUES
(1, 'Arun',    'Chennai',    4.8, '2022-01-10'),
(2, 'Bala',    'Coimbatore', 4.5, '2021-06-15'),
(3, 'Chitra',  'Chennai',    4.9, '2023-03-01'),
(4, 'Dinesh',  'Madurai',    4.2, '2022-09-20'),
(5, 'Esha',    'Coimbatore', NULL, '2023-11-05');

INSERT INTO rides VALUES
(101, 1,    'Kiran', 250, 10, 'Completed', '2024-01-05'),
(102, 1,    'Lata',  400, 18, 'Completed', '2024-01-06'),
(103, 2,    'Mohan', 150,  6, 'Completed', '2024-01-06'),
(104, 3,    'Nila',  600, 25, 'Completed', '2024-01-07'),
(105, 2,    'Kiran',   0,  0, 'Cancelled', '2024-01-07'),
(106, 1,    'Omar',  300, 12, 'Completed', '2024-01-08'),
(107, 4,    'Priya', 180,  8, 'Completed', '2024-01-08'),
(108, 3,    'Lata',    0,  0, 'Cancelled', '2024-01-09'),
(109, 2,    'Omar',  220,  9, 'Completed', '2024-01-09'),
(110, NULL, 'Quinn',   0,  0, 'Cancelled', '2024-01-10');


MariaDB [solitonsql]> select * from drivers;
+-----------+--------+------------+--------+-------------+
| driver_id | name   | city       | rating | joined_date |
+-----------+--------+------------+--------+-------------+
|         1 | Arun   | Chennai    |    4.8 | 2022-01-10  |
|         2 | Bala   | Coimbatore |    4.5 | 2021-06-15  |
|         3 | Chitra | Chennai    |    4.9 | 2023-03-01  |
|         4 | Dinesh | Madurai    |    4.2 | 2022-09-20  |
|         5 | Esha   | Coimbatore |   NULL | 2023-11-05  |
+-----------+--------+------------+--------+-------------+
5 rows in set (0.001 sec)

MariaDB [solitonsql]> select * from rides;
+---------+-----------+------------+------+-------------+-----------+------------+
| ride_id | driver_id | rider_name | fare | distance_km | status    | ride_date  |
+---------+-----------+------------+------+-------------+-----------+------------+
|     101 |         1 | Kiran      |  250 |          10 | Completed | 2024-01-05 |
|     102 |         1 | Lata       |  400 |          18 | Completed | 2024-01-06 |
|     103 |         2 | Mohan      |  150 |           6 | Completed | 2024-01-06 |
|     104 |         3 | Nila       |  600 |          25 | Completed | 2024-01-07 |
|     105 |         2 | Kiran      |    0 |           0 | Cancelled | 2024-01-07 |
|     106 |         1 | Omar       |  300 |          12 | Completed | 2024-01-08 |
|     107 |         4 | Priya      |  180 |           8 | Completed | 2024-01-08 |
|     108 |         3 | Lata       |    0 |           0 | Cancelled | 2024-01-09 |
|     109 |         2 | Omar       |  220 |           9 | Completed | 2024-01-09 |
|     110 |      NULL | Quinn      |    0 |           0 | Cancelled | 2024-01-10 |
+---------+-----------+------------+------+-------------+-----------+------------+



Q1 (Easy). Show ride_id, rider_name and fare for completed rides with fare above 200, highest fare first.

select ride_id, rider_name ,fare from rides where status = 'Completed' and fare > 200 order by fare desc;
+---------+------------+------+
| ride_id | rider_name | fare |
+---------+------------+------+
|     104 | Nila       |  600 |
|     102 | Lata       |  400 |
|     106 | Omar       |  300 |
|     101 | Kiran      |  250 |
|     109 | Omar       |  220 |
+---------+------------+------+


Q2 (Easy). Show each status with the number of rides.

MariaDB [solitonsql]> select status,count(status) as total_count from rides group by(status);
+-----------+-------------+
| status    | total_count |
+-----------+-------------+
| Cancelled |           3 |
| Completed |           7 |
+-----------+-------------+
2 rows in set (0.001 sec)

Q3 (Easy-Medium). Show each rider's name with their number of rides, only for riders who took more than 1 ride.

MariaDB [solitonsql]> select rider_name , count(rider_name) as count from rides group by(rider_name) having count>1;
+------------+-------+
| rider_name | count |
+------------+-------+
| Kiran      |     2 |
| Lata       |     2 |
| Omar       |     2 |
+------------+-------+
3 rows in set (0.001 sec)


Q4 (Medium). Show every driver's name, city and total earnings from completed rides. Drivers with no completed rides (like Esha) must show 0, not NULL. Hint: LEFT JOIN, put the status condition in ON, and use COALESCE.


MariaDB [solitonsql]> select d.name,d.city , coalesce(sum(r.fare),0) as total_earnings from drivers as d left join rides as r on d.driver_id = r.driver_id and r.status = 'Completed' group by
 d.driver_id, d.name,d.city;
+--------+------------+----------------+
| name   | city       | total_earnings |
+--------+------------+----------------+
| Arun   | Chennai    |            950 |
| Bala   | Coimbatore |            370 |
| Chitra | Chennai    |            600 |
| Dinesh | Madurai    |            180 |
| Esha   | Coimbatore |              0 |
+--------+------------+----------------+
5 rows in set (0.001 sec)


Q5 (Medium). Show each driver's name, rating and a category column:

'Top' if rating >= 4.8
'Good' if rating >= 4.5
'Average' otherwise
'Not Rated' if rating is NULL

MariaDB [solitonsql]> SELECT  name,rating ,case when rating >= 4.8 then 'TOP' when rating >= 4.5 then 'GOOD' when rating is null then 'NOT RATED'  else 'AVERAGE' END AS category  from driver
s;
+--------+--------+-----------+
| name   | rating | category  |
+--------+--------+-----------+
| Arun   |    4.8 | TOP       |
| Bala   |    4.5 | GOOD      |
| Chitra |    4.9 | TOP       |
| Dinesh |    4.2 | AVERAGE   |
| Esha   |   NULL | NOT RATED |
+--------+--------+-----------+
5 rows in set (0.001 sec)

