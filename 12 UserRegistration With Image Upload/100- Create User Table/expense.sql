-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 17, 2026 at 05:07 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `expense`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_user_statemrnt_sp` (IN `_userId` VARCHAR(50) CHARSET utf8, IN `_from` DATE, IN `_to` DATE)   BEGIN set @tbalance = 0; set @expense = 0; set @income = 0; if(_from = '0000-00-00')THEN CREATE TEMPORARY TABLE tb SELECT expense.data, expense.user_id,if(type = 'Income', amount,0) Income,if(type = 'Expense',amount,0) 'Expense',if(type = 'Income', @tbalance:=@tbalance+amount, @tbalance:=@tbalance-amount) 'Balance' FROM expense WHERE expense.user_id = _userId ORDER BY expense.data ASC; SELECT * FROM tb UNION SELECT '','', SUM(Income),SUM(Expense),@tbalance FROM tb; ELSE CREATE TEMPORARY TABLE tb SELECT expense.data, expense.user_id,if(type = 'Income', amount,0) Income,if(type = 'Expense',amount,0) 'Expense',if(type = 'Income', @tbalance:=@tbalance+amount, @tbalance:=@tbalance-amount) 'Balance' FROM expense WHERE expense.user_id = _userId AND expense.data BETWEEN _from and _to ORDER BY expense.data ASC; SELECT * FROM tb UNION SELECT '','', SUM(Income),SUM(Expense),@tbalance FROM tb; END if; END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `register_expense_sp` (IN `_id` INT, IN `_amount` FLOAT(11,2), IN `_type` VARCHAR(50) CHARSET utf8, IN `_desc` TEXT CHARSET utf8, IN `_userId` VARCHAR(50) CHARSET utf8)   BEGIN 

if EXISTS(SELECT * FROM expense WHERE expense.id = _id)THEN

UPDATE expense SET expense.amount = _amount, expense.type = _type,
expense.description = _desc where  expense.id = _id;

SELECT 'Updated' as Message;

ELSE

if(_type = 'Expense')THEN

if((SELECT get_user_balance_fn(_userId) < _amount ))THEN 

SELECT 'Deny' as Message;


ELSE

INSERT into 
expense(expense.amount,expense.type,expense.description,expense.user_id)
VALUES(_amount,_type,_desc,_userId);

SELECT 'Registered' as Message;

END if;

ELSE

INSERT into 
expense(expense.amount,expense.type,expense.description,expense.user_id)
VALUES(_amount,_type,_desc,_userId);

SELECT 'Registered' as Message;

END if;

END if;

END$$

--
-- Functions
--
CREATE DEFINER=`root`@`localhost` FUNCTION `get_user_balance_fn` (`_userId` VARCHAR(250)) RETURNS FLOAT(11,2)  BEGIN

SET @balance = 0.00;

SET @income = (SELECT sum(expense.amount) FROM 
expense WHERE expense.type = 'Income' AND
expense.user_id = _userId);

SET @expense = (SELECT sum(expense.amount) FROM 
expense WHERE expense.type = 'Expense' AND
expense.user_id = _userId);

SET @balance = (ifnull( @income,0) -
ifnull( @expense,0));

RETURN @balance;
                
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `expense`
--

CREATE TABLE `expense` (
  `id` int(11) NOT NULL,
  `amount` float(11,2) NOT NULL,
  `type` varchar(15) NOT NULL,
  `description` text NOT NULL,
  `user_id` varchar(50) NOT NULL,
  `data` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `expense`
--

INSERT INTO `expense` (`id`, `amount`, `type`, `description`, `user_id`, `data`) VALUES
(28, 100.00, 'Income', 'Xasan Shiikh Maxamuud', 'USR001', '2026-01-01 08:10:41'),
(29, 900.00, 'Income', 'Farmaajo', 'USR001', '2026-01-02 08:11:09'),
(30, 800.00, 'Expense', '800', 'USR001', '2026-01-03 08:11:46'),
(31, 100.00, 'Expense', 'Ridwaan', 'USR001', '2026-01-04 08:12:27'),
(32, 1000.00, 'Income', 'Yacquub', 'USR001', '2026-01-05 08:12:59'),
(33, 500.00, 'Expense', 'Farxaan', 'USR001', '2026-01-06 08:13:17'),
(34, 20.00, 'Expense', 'Hani', 'USR001', '2026-01-07 08:13:36'),
(35, 500.00, 'Expense', 'Fuad Mohamed Nur ', 'USR001', '2026-01-08 08:17:03'),
(36, 80.00, 'Expense', 'Jelaani', 'USR001', '2026-01-09 08:18:00'),
(37, 200.00, 'Income', 'Salmaan', 'USR001', '2026-01-10 08:18:35'),
(39, 1000000000.00, 'Income', 'Fuad Mohamed Nur Warsame Inikaay Wehliye cadoow ', 'USR001', '2026-02-17 15:23:54');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(250) NOT NULL,
  `password` varchar(250) NOT NULL,
  `status` varchar(250) NOT NULL,
  `image` varchar(250) NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `expense`
--
ALTER TABLE `expense`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `expense`
--
ALTER TABLE `expense`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
