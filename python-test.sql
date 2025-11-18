-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 18, 2025 at 12:46 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `python-test`
--

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `customer_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`customer_id`, `name`, `email`, `city`) VALUES
(1, 'Rahul Sharma', 'rahul@example.com', 'Delhi'),
(2, 'Priya Patel', 'priya@example.com', 'Mumbai'),
(3, 'Amit Verma', 'amit@example.com', 'Jaipur'),
(4, 'Sneha Singh', 'sneha@example.com', 'Delhi');

-- --------------------------------------------------------

--
-- Stand-in structure for view `customer_summary`
-- (See below for the actual view)
--
CREATE TABLE `customer_summary` (
`customer_id` int(11)
,`name` varchar(100)
,`total_spent` decimal(42,2)
,`total_orders` bigint(21)
);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `order_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `customer_id`, `product_id`, `quantity`, `order_date`) VALUES
(1001, 1, 101, 1, '2025-01-01'),
(1002, 2, 103, 2, '2025-01-05'),
(1003, 1, 102, 1, '2025-01-10'),
(1004, 3, 104, 3, '2025-01-12'),
(1005, 4, 103, 1, '2025-01-15');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(100) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `product_name`, `price`, `category`) VALUES
(101, 'Laptop', 55000.00, 'Electronics'),
(102, 'Mobile', 25000.00, 'Electronics'),
(103, 'Shoes', 2000.00, 'Fashion'),
(104, 'Watch', 1500.00, 'Fashion');

-- --------------------------------------------------------

--
-- Structure for view `customer_summary`
--
DROP TABLE IF EXISTS `customer_summary`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `customer_summary`  AS SELECT `c`.`customer_id` AS `customer_id`, `c`.`name` AS `name`, sum(`o`.`quantity` * `p`.`price`) AS `total_spent`, count(`o`.`order_id`) AS `total_orders` FROM ((`customers` `c` left join `orders` `o` on(`c`.`customer_id` = `o`.`customer_id`)) left join `products` `p` on(`o`.`product_id` = `p`.`product_id`)) GROUP BY `c`.`customer_id` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`customer_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;


SELECT * FROM customers
WHERE city = 'Delhi';

SELECT * FROM products
ORDER BY price DESC;


SELECT product_id, SUM(quantity) AS total_sold
FROM orders
GROUP BY product_id;

SELECT o.order_id, c.name, p.product_name, o.quantity, p.price
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN products p ON o.product_id = p.product_id;

SELECT c.customer_id, c.name, o.order_id
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;


SELECT name
FROM customers
WHERE customer_id IN (
    SELECT o.customer_id
    FROM orders o
    JOIN products p ON o.product_id = p.product_id
    GROUP BY o.customer_id
    HAVING SUM(o.quantity * p.price) > 50000
);








