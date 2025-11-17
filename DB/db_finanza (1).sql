-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 04, 2025 at 11:06 AM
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
-- Database: `db_finanza`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_admin`
--

CREATE TABLE `tbl_admin` (
  `admin_id` int(11) NOT NULL,
  `admin_name` varchar(60) NOT NULL,
  `admin_email` varchar(60) NOT NULL,
  `admin_password` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_admin`
--

INSERT INTO `tbl_admin` (`admin_id`, `admin_name`, `admin_email`, `admin_password`) VALUES
(1, 'Paul Baby John', 'paulbabyjohn2005@gmail.com', 'Paul$123'),
(2, 'Teny Mathews', 'tenymathews1118@gmail.com', 'Teny$123');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_brand`
--

CREATE TABLE `tbl_brand` (
  `brand_id` int(11) NOT NULL,
  `brand_name` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_brand`
--

INSERT INTO `tbl_brand` (`brand_id`, `brand_name`) VALUES
(1, 'YSL'),
(2, 'Gucci'),
(3, 'Chanel');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_category`
--

CREATE TABLE `tbl_category` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_category`
--

INSERT INTO `tbl_category` (`category_id`, `category_name`) VALUES
(1, 'Electronics'),
(3, 'Automobiles'),
(4, 'Perfumes'),
(5, 'Edibles');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_complaint`
--

CREATE TABLE `tbl_complaint` (
  `complaint_id` int(11) NOT NULL,
  `complaint_title` varchar(30) NOT NULL,
  `complaint_content` varchar(500) NOT NULL,
  `complaint_reply` varchar(500) NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_complaint`
--

INSERT INTO `tbl_complaint` (`complaint_id`, `complaint_title`, `complaint_content`, `complaint_reply`, `user_id`) VALUES
(1, 'wrong', 'defeective alarm clock', 'yea it will be solved soon', 2),
(2, 'faulty data', 'i am writing this letter to draw your attention towards the concuurent activities that happpening this world', 'it can be fixed soon ! thank u for ur cooperation\r\n', 2),
(3, 'concurrent messages', 'messages are faulty', 'okk i will rectify it', 1),
(6, 'Expired Product', 'the product you delivered is expired .and it has a been damaged', '', 4),
(7, 'This OTP is recieved so late.', 'late OTP submission', 'this will be solved\r\n\r\n', 1),
(8, 'Very Bad Services', 'Service Here is very Bad.', 'soon corrected\r\n', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_district`
--

CREATE TABLE `tbl_district` (
  `district_id` int(11) NOT NULL,
  `district_name` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_district`
--

INSERT INTO `tbl_district` (`district_id`, `district_name`) VALUES
(1, 'Alappuzha'),
(2, 'Ernakulam'),
(3, 'Idukki'),
(4, 'Kannur'),
(5, 'Kasaragod'),
(6, 'Kollam'),
(7, 'Kottayam'),
(8, 'Kozhikode'),
(9, 'Malappuram'),
(10, 'Palakkad'),
(11, 'Pathanamthitta'),
(12, 'Thiruvananthapuram'),
(13, 'Thrissur'),
(14, 'Wayanad');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_expense`
--

CREATE TABLE `tbl_expense` (
  `expense_id` int(11) NOT NULL,
  `expense_title` varchar(60) NOT NULL,
  `expense_content` varchar(500) NOT NULL,
  `expense_price` int(11) NOT NULL,
  `expense_status` int(11) NOT NULL DEFAULT 0,
  `expensetype_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `expense_date` date NOT NULL,
  `expense_mode` varchar(90) NOT NULL,
  `expense_file` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_expense`
--

INSERT INTO `tbl_expense` (`expense_id`, `expense_title`, `expense_content`, `expense_price`, `expense_status`, `expensetype_id`, `user_id`, `expense_date`, `expense_mode`, `expense_file`) VALUES
(1, 'Veggies Buy', 'From Rajans Shop bought some veggies.', 250, 0, 11, 1, '2025-09-09', 'Cash', 'RajansShop.png'),
(15, 'Kuzhi Mandhi', 'Club Shwaya Mandhi ', 650, 0, 1, 1, '2025-09-24', 'Cash', '1761850982_ClubShwaya.png'),
(16, 'New Bike', 'New bike was bought', 25000, 0, 9, 1, '2025-09-28', 'Card', '1761851372_bike.png'),
(17, 'Sethscope', 'Bought a new Seth', 8050, 0, 9, 15, '2025-10-12', 'UPI', '1761840897_sethscopebill.png'),
(18, 'Spectales', 'Spectales bought ', 3000, 0, 9, 15, '2025-10-22', 'Cash', '1761841267_specs.png'),
(19, 'Tea And Egg Puffs', 'Went to a  sea side  cafe and ate tea and puffs.', 50, 0, 1, 3, '2025-10-02', 'UPI', '1761845758_tea.png'),
(20, 'Vegetable', 'Bought Vegtables', 500, 0, 11, 3, '2025-10-07', 'Cash', '1761846175_vegtables.png'),
(21, 'TV', 'Bought a new Led TV  Impex .', 21000, 0, 9, 3, '2025-10-27', 'Card', '1761846408_TV.png'),
(22, 'Attire', 'Bought a new dress', 3500, 0, 25, 4, '2025-10-06', 'UPI', '1761847629_Dress.png'),
(23, 'Movie with Family', 'Went to Lulu kottyam for movie', 4000, 0, 4, 4, '2025-10-22', 'Cash', '1761847955_Movie.png'),
(24, 'Flight to Delhi', 'For a event  i travelled to Delhi.', 10000, 0, 19, 5, '2025-10-20', 'Card', '1761848751_Airticket.png'),
(25, 'Taj Mahal and Food', 'Went to Taj Mahal and food at there', 4500, 0, 1, 5, '2025-10-22', 'Cash', '1761849033_Taj.png'),
(26, 'Pizza', 'Craved for Pizza and  I  odered one.', 1000, 0, 1, 6, '2025-10-07', 'UPI', '1761849840_pizza.png'),
(27, 'Water Bill', 'Payed Water Bill', 3000, 0, 20, 6, '2025-10-09', 'Card', '1761850151_Water.png');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_expensetype`
--

CREATE TABLE `tbl_expensetype` (
  `expensetype_id` int(11) NOT NULL,
  `expensetype_name` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_expensetype`
--

INSERT INTO `tbl_expensetype` (`expensetype_id`, `expensetype_name`) VALUES
(1, 'Food'),
(3, 'Transportation/Fuel'),
(4, 'Entertainments'),
(6, 'Miscellaneous'),
(7, 'Stationery'),
(8, 'Rent/Lease'),
(9, 'Utilities'),
(11, 'Groceries'),
(12, ' Wages'),
(13, 'Insurance'),
(14, 'Medical/Healthcare'),
(15, 'Education/Training'),
(16, 'Repairs & Maintenance'),
(17, 'Taxes'),
(18, 'Penalties'),
(19, 'Travel & Accommodation'),
(20, 'Subscriptions & Memberships'),
(21, 'Communication Bills'),
(22, 'Home Improvement'),
(23, 'Gifts & Donations'),
(24, 'Loan Repayments'),
(25, 'Clothing & Apparel'),
(26, 'Childcare/Dependent Care'),
(27, 'Vehicle Maintenance'),
(28, 'Professional Fees'),
(29, 'Pet Care'),
(30, 'Events & Celebrations'),
(31, 'Bank Charges & Fees');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_feedback`
--

CREATE TABLE `tbl_feedback` (
  `feedback_id` int(11) NOT NULL,
  `feedback_content` varchar(500) NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_feedback`
--

INSERT INTO `tbl_feedback` (`feedback_id`, `feedback_content`, `user_id`) VALUES
(1, ' my feedback about this system really exciting!', 2),
(2, 'This is a good platform to manage financial stress', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_income`
--

CREATE TABLE `tbl_income` (
  `income_id` int(11) NOT NULL,
  `income_title` varchar(60) NOT NULL,
  `income_details` varchar(60) NOT NULL,
  `income_amount` int(11) NOT NULL,
  `income_status` varchar(60) NOT NULL,
  `incometype_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `income_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_income`
--

INSERT INTO `tbl_income` (`income_id`, `income_title`, `income_details`, `income_amount`, `income_status`, `incometype_id`, `user_id`, `income_date`) VALUES
(1, 'Stock Audit', 'Recently,  a stock audit done at my company . So i want went', 5000, '', 1, 1, '2025-01-06'),
(2, 'Nutmeg Collection', 'Nutmeg has been harvested and selled at a high price.', 4000, '', 15, 2, '2025-01-20'),
(3, 'Catering Works', 'I went for serving food in an grand event in association  wi', 600, '', 2, 1, '2025-02-04'),
(4, 'Lottery', 'I win a lottery', 5000, '', 23, 1, '2025-02-12'),
(5, 'Insurance Money', 'Recently got my vechciles Insurance Money.', 15000, '', 32, 1, '2025-03-21'),
(6, 'Garden Earnings', 'I started  selling new Garden Plants like Aglonema, Calathea', 2500, '', 1, 1, '2025-03-25'),
(7, 'Monthly', 'Salary', 15000, '', 3, 1, '2025-04-01'),
(12, 'Advisory Mentoring ', 'Went to Give Advise to School Students', 2500, '', 16, 1, '2025-04-15'),
(13, 'Got Scholarship', 'Recently got a scholarship in  my college ', 5000, '', 13, 1, '2025-05-06'),
(14, 'Flat Sharing ', 'Got Rental Money From Apartment.', 6500, '', 8, 1, '2025-05-25'),
(15, 'Project Works', 'Done Project Works  for Studies as internship', 2100, '', 2, 1, '2025-06-17'),
(16, 'Easy Buy Running', 'Got  Profit from Easy Buy Franchise.', 50000, '', 18, 1, '2025-06-29'),
(17, 'Virtual Gold ', 'Bhima Gold  Virtual Money investment', 25000, '', 24, 1, '2025-07-10'),
(18, 'My Blogs', 'Payment from Youtube Channel.', 17000, '', 20, 1, '2025-07-27'),
(19, 'Old Books Money', 'Sold Old Guides and References', 1600, '', 26, 1, '2025-08-13'),
(20, 'Help to Sell a Tree', 'Teak Tree Selling helped a man .', 5000, '', 4, 1, '2025-08-21'),
(21, 'Catering Works', 'With Reference to the La Carte Caters  went for work', 990, '', 2, 1, '2025-09-06'),
(22, 'House Rent ', 'Home given for rent .', 3000, '', 8, 1, '2025-09-23'),
(23, 'Grandpas  Pension Amount', 'Pension Amount of Grandpa  given for me to buy accessories.', 3600, '', 11, 1, '2025-09-30'),
(24, 'Salary', 'Monthly Salary', 15000, '', 3, 1, '2025-10-01'),
(25, 'Salary', 'My first clinic salary.', 40000, '', 3, 15, '2025-10-08'),
(26, 'Plastic Recycled', 'Sell those Plastics', 5055, '', 26, 15, '2025-10-20'),
(27, 'Inauguartion', 'Went a  unit inauguration . ', 13000, '', 16, 3, '2025-10-09'),
(28, 'Salary', 'My salary credited.', 35000, '', 3, 3, '2025-10-03'),
(29, 'Rental ', 'The Rental income from my Arcade.', 6000, '', 8, 3, '2025-10-02'),
(30, 'Salary', 'Salary Credited.', 23000, '', 3, 4, '2025-10-02'),
(31, 'Rubber Sheet', 'Rubber sheet Selled', 14500, '', 1, 4, '2025-10-18'),
(32, 'Salary', 'Salary Credited.', 20000, '', 3, 5, '2025-10-11'),
(33, 'Digital Income', 'Got few Digital coins.', 6000, '', 24, 5, '2025-10-22'),
(34, 'Salary', 'Salary Credited.', 42500, '', 3, 6, '2025-10-01'),
(35, 'Home Consulting ', 'Home Consulting was Happened.', 2500, '', 16, 6, '2025-10-13');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_incometype`
--

CREATE TABLE `tbl_incometype` (
  `incometype_id` int(11) NOT NULL,
  `incometype_name` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_incometype`
--

INSERT INTO `tbl_incometype` (`incometype_id`, `incometype_name`) VALUES
(1, 'Business Profit'),
(2, 'Freelance Income'),
(3, 'Salary'),
(4, 'Commissions'),
(5, 'Bonuses'),
(6, 'Interest Income'),
(7, 'Dividend Income'),
(8, 'Rental Income'),
(9, 'Capital Gains'),
(10, 'Royalty Income'),
(11, 'Pension Income'),
(12, 'Annuity Income'),
(13, 'Grant or Stipend'),
(14, 'Gift '),
(15, 'Inheritance'),
(16, 'Consulting Income'),
(17, 'Partnership Income'),
(18, 'Franchise Income'),
(19, 'Affiliate Income'),
(20, 'Advertising Income'),
(21, 'License Fee Income'),
(22, 'Crowdfunding Income'),
(23, 'Lottery or Prize Winnings'),
(24, 'Cryptocurrency Income'),
(25, 'Resale Income'),
(26, 'Scrap or Recycling Income'),
(27, 'Commission Overrides'),
(28, 'Consultancy Retainer'),
(29, 'Tips or Gratuities'),
(30, 'Insurance Payouts');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_loan`
--

CREATE TABLE `tbl_loan` (
  `loan_id` int(11) NOT NULL,
  `loan_title` varchar(60) NOT NULL,
  `loan_details` varchar(60) NOT NULL,
  `loan_date` date NOT NULL,
  `loan_duedate` date NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_loan`
--

INSERT INTO `tbl_loan` (`loan_id`, `loan_title`, `loan_details`, `loan_date`, `loan_duedate`, `user_id`) VALUES
(2, 'EMI', 'EMI for iphone', '2025-07-24', '2025-09-04', 1),
(3, 'Homeloan', 'veed paniyan loan eduthu!', '2025-10-03', '2025-10-06', 1),
(4, 'aneenaloan', 'annenayude loan', '2025-10-03', '2025-10-05', 1),
(5, 'Bike Loan', 'Yamaha Bike  Loan', '2025-10-06', '2025-10-09', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_place`
--

CREATE TABLE `tbl_place` (
  `place_id` int(11) NOT NULL,
  `place_name` varchar(60) NOT NULL,
  `district_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_place`
--

INSERT INTO `tbl_place` (`place_id`, `place_name`, `district_id`) VALUES
(1, 'Kothamangalam', 2),
(3, 'Pala', 7),
(4, 'Ettumanoor', 7),
(7, 'Muvattupuzha', 2),
(8, 'Kolenchery', 2),
(9, 'Iritty  ', 4),
(10, 'Thalassery', 4),
(11, 'Kattapana', 3),
(14, 'Varkala', 12),
(16, 'Ambalapuzha', 1),
(17, 'Alappuzha Town', 1),
(18, 'Aryad', 1),
(19, 'Cherthala', 1),
(20, 'Haripad', 1),
(21, 'Kayamkulam', 1),
(22, 'Muhamma', 1),
(23, 'Pathirappally', 1),
(24, 'Punnapra', 1),
(25, 'Thakazhy', 1),
(26, 'Aluva', 2),
(27, 'Cochin (Kochi)', 2),
(28, 'Fort Kochi', 2),
(29, 'Kakkanad', 2),
(30, 'Kalady', 2),
(31, 'North Paravur', 2),
(32, 'Perumbavoor', 2),
(33, 'Thrikkakara', 2),
(34, 'Vypin', 2),
(35, 'Adimali', 3),
(36, 'Chinnakanal', 3),
(38, 'Idukki Town', 3),
(39, 'Devikulam', 3),
(40, 'Munnar', 3),
(41, 'Peermade', 3),
(42, 'Rajakumari', 3),
(43, 'Thodupuzha', 3),
(44, 'Udumbanchola', 3),
(45, 'Alakode', 4),
(46, 'Kannur Town  ', 4),
(47, 'Payyannur  ', 4),
(48, 'Taliparamba  ', 4),
(49, 'Thrikaripur  ', 4),
(50, 'Pappinisseri  ', 4),
(51, 'Kuthuparamba  ', 4),
(52, 'Mattannur', 4),
(53, 'Bekal  ', 5),
(54, 'Hosdurg ', 5),
(55, 'Kanhangad ', 5),
(56, ' Kasaragod Town  ', 5),
(57, 'Madikeri  ', 5),
(58, 'Nileshwar  ', 5),
(59, 'Panathur ', 5),
(60, ' Puthige ', 5),
(61, ' Thalangara  ', 5),
(62, 'Uppala', 5),
(63, 'Karunagappally', 6),
(64, 'Kottarakara', 6),
(65, 'Kollam Town', 6),
(66, 'Kundara', 6),
(67, 'Paravur', 6),
(68, 'Pathanapuram', 6),
(69, 'Punalur', 6),
(70, 'Sasthamkotta', 6),
(71, 'Thrikkadavoor', 6),
(72, 'Vadakkumthala', 6),
(73, 'Changanassery', 7),
(74, 'Kanjirappally', 6),
(75, 'Kottayam Town', 7),
(76, 'Manarcaud', 7),
(77, 'Ponkunnam', 7),
(78, 'Vaikom', 7),
(79, 'Vempally', 7),
(80, 'Meenachil', 7),
(81, 'Angadippuram', 9),
(82, 'Edappal', 9),
(83, 'Kottakkal', 9),
(84, 'Malappuram Town', 9),
(85, 'Manjeri', 9),
(86, 'Nilambur', 9),
(87, 'Perinthalmanna', 9),
(88, 'Ponnani', 9),
(89, 'Tirur', 9),
(90, 'Valanchery', 9),
(91, 'Alathur', 10),
(92, 'Chittur', 10),
(93, 'Kollengode', 10),
(94, 'Mannarkkad', 10),
(95, 'Palakkad Town', 10),
(96, 'Pattambi', 10),
(97, 'Shoranur', 10),
(98, 'Ottapalam', 10),
(99, 'Vadakkencherry', 10),
(100, 'Walayar', 10),
(101, 'Adoor', 11),
(102, 'Konni', 11),
(103, 'Kozhencherry', 11),
(104, 'Mallapally', 11),
(105, 'Pandalam', 11),
(106, 'Pathanamthitta Town', 11),
(107, 'Ranni', 11),
(108, 'Thiruvalla', 11),
(109, 'Vallicode', 11),
(110, 'Vechoochira', 11),
(111, 'Attingal', 12),
(112, 'Kazhakkoottam', 12),
(113, 'Kovalam', 12),
(114, 'Nedumangad', 12),
(115, 'Neyyattinkara', 12),
(116, 'Palayam', 12),
(117, 'Parassala', 12),
(118, 'Thiruvananthapuram Town', 12),
(119, 'Chenkal', 12),
(120, 'Guruvayur', 13),
(121, 'Irinjalakuda', 13),
(122, 'Kodungallur', 13),
(123, 'Mukundapuram', 13),
(124, 'Ollur', 13),
(125, 'Thrissur Town', 13),
(126, 'Chavakkad', 13),
(127, 'Chalakudy', 13),
(128, 'Kunnamkulam', 13),
(129, 'Wadakkanchery', 13),
(130, 'Kalpetta', 14),
(132, 'Meenangadi', 14),
(133, 'Mananthavady', 14),
(134, 'Sulthan Bathery', 14),
(135, 'Vythiri', 14),
(136, 'Ambalavayal', 14),
(137, 'Panamaram', 14),
(138, 'Panamaram', 1),
(139, 'Pulpally', 14),
(140, 'Thavinjal', 14),
(141, 'Balussery', 8),
(142, 'Calicut Town (Kozhikode)', 8),
(143, 'Koyilandy', 8),
(144, 'Mukkam', 8),
(145, 'Nadapuram', 8),
(146, 'Perambra', 8),
(147, 'Ramanattukara', 8),
(148, 'Thamarassery', 8),
(149, 'Vatakara', 8),
(150, 'Koduvally', 8),
(151, ' Kanjirappally', 7);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_rating`
--

CREATE TABLE `tbl_rating` (
  `user_id` int(11) NOT NULL,
  `rating_value` int(11) NOT NULL,
  `rating_comment` varchar(500) NOT NULL,
  `rating_date` date NOT NULL,
  `rating_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_rating`
--

INSERT INTO `tbl_rating` (`user_id`, `rating_value`, `rating_comment`, `rating_date`, `rating_id`) VALUES
(10, 5, 'Vivacious!!', '2025-10-04', 3),
(10, 5, 'Good!', '2025-10-04', 4),
(10, 3, 'not Bad', '2025-10-04', 5),
(1, 5, 'Loan alert  makes me manage my dues', '2025-10-04', 7),
(15, 5, 'Works perfectly for daily budgeting needs.', '2025-10-30', 9),
(3, 5, 'Excellent experience, everything works fine.', '2025-10-30', 10),
(4, 5, 'Helps me stay organized with expenses.', '2025-10-30', 11),
(5, 5, 'Easy to manage income and spending', '2025-10-31', 12),
(6, 5, 'Good app for managing personal finance.', '2025-10-31', 13);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_subcategory`
--

CREATE TABLE `tbl_subcategory` (
  `subcategory_id` int(11) NOT NULL,
  `subcategory_name` varchar(60) NOT NULL,
  `category_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_subcategory`
--

INSERT INTO `tbl_subcategory` (`subcategory_id`, `subcategory_name`, `category_id`) VALUES
(1, 'Laptop', 1),
(2, 'Mobilephones', 0),
(3, 'Benz', 2),
(4, 'Audi', 2),
(5, 'Benz', 0),
(8, 'Blackopium', 4),
(9, 'Vegetables', 5),
(10, 'Benz', 3);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_user`
--

CREATE TABLE `tbl_user` (
  `user_id` int(11) NOT NULL,
  `user_name` varchar(60) NOT NULL,
  `user_email` varchar(60) NOT NULL,
  `user_contact` varchar(100) NOT NULL,
  `user_address` varchar(60) NOT NULL,
  `user_gender` varchar(60) NOT NULL,
  `user_dob` varchar(60) NOT NULL,
  `user_photo` varchar(500) NOT NULL,
  `user_password` varchar(60) NOT NULL,
  `place_id` int(11) NOT NULL,
  `user_expenselimit` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_user`
--

INSERT INTO `tbl_user` (`user_id`, `user_name`, `user_email`, `user_contact`, `user_address`, `user_gender`, `user_dob`, `user_photo`, `user_password`, `place_id`, `user_expenselimit`) VALUES
(1, 'Teny Mathews', 'tenymathews1118@gmail.com', '8921531203', 'Poovan House,Nadukani P.O Kothamangalam.', 'Male', '2005-11-11', 'user_1_1761844171.png', 'Teny@123', 7, 500),
(2, 'Krishnapriya VM', 'krishnapriyavm8@gmail.com', '8921954858', 'Vettimattathil House,Thrikkariyoor P.O Kothamangalam', 'Female', '2005-07-02', 'user_2_1761844063.png', 'Krishna@123', 7, 2500),
(3, 'Mark Harrison', 'markharrison@gmail.com', '9876543210', 'House No. 14/76, Payyannur, Kannur – 670307, Kerala', 'Male', '1998-03-14', 'MarkDP.jpg', 'Mark@123', 47, 13500),
(4, 'Jacob Bennett', 'jacobbennett@gmail.com', '9123456789', 'Kizhakkeveedu, Kanjirappally, Kottayam – 686507, Kerala', 'Male', '1996-01-09', 'JacobDP.jpg', 'Jacob@123', 151, 19999),
(5, 'Meera Carter', 'meeracarter@gmail.com', '9812345678', 'Building No. 12/456, West Fort, Thrissur – 680004, Kerala', 'Female', '1995-09-25', 'MeeraDP.jpg', 'Meera@123', 125, 22000),
(6, 'Treesa Johnson', 'treesajohnson@gmail.com', '9797979797', 'Cheruvathur House, Kozhikode Road, Malappuram – 676505, Kera', 'Female', '2000-12-02', 'TressaDP.jpg', 'Treesa@123', 84, 350000),
(16, 'Alen Shaji', 'alen9496192803@gmail.com', '9747409280', 'Kadaplackal (H) Muvattupuzha Kizhakkekara', 'Male', '2004-12-21', 'AlenDP.png', 'Alen@123', 7, 650);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_admin`
--
ALTER TABLE `tbl_admin`
  ADD PRIMARY KEY (`admin_id`);

--
-- Indexes for table `tbl_brand`
--
ALTER TABLE `tbl_brand`
  ADD PRIMARY KEY (`brand_id`);

--
-- Indexes for table `tbl_category`
--
ALTER TABLE `tbl_category`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `tbl_complaint`
--
ALTER TABLE `tbl_complaint`
  ADD PRIMARY KEY (`complaint_id`);

--
-- Indexes for table `tbl_district`
--
ALTER TABLE `tbl_district`
  ADD PRIMARY KEY (`district_id`);

--
-- Indexes for table `tbl_expense`
--
ALTER TABLE `tbl_expense`
  ADD PRIMARY KEY (`expense_id`);

--
-- Indexes for table `tbl_expensetype`
--
ALTER TABLE `tbl_expensetype`
  ADD PRIMARY KEY (`expensetype_id`);

--
-- Indexes for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  ADD PRIMARY KEY (`feedback_id`);

--
-- Indexes for table `tbl_income`
--
ALTER TABLE `tbl_income`
  ADD PRIMARY KEY (`income_id`);

--
-- Indexes for table `tbl_incometype`
--
ALTER TABLE `tbl_incometype`
  ADD PRIMARY KEY (`incometype_id`);

--
-- Indexes for table `tbl_loan`
--
ALTER TABLE `tbl_loan`
  ADD PRIMARY KEY (`loan_id`);

--
-- Indexes for table `tbl_place`
--
ALTER TABLE `tbl_place`
  ADD PRIMARY KEY (`place_id`);

--
-- Indexes for table `tbl_rating`
--
ALTER TABLE `tbl_rating`
  ADD PRIMARY KEY (`rating_id`);

--
-- Indexes for table `tbl_subcategory`
--
ALTER TABLE `tbl_subcategory`
  ADD PRIMARY KEY (`subcategory_id`);

--
-- Indexes for table `tbl_user`
--
ALTER TABLE `tbl_user`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_admin`
--
ALTER TABLE `tbl_admin`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `tbl_brand`
--
ALTER TABLE `tbl_brand`
  MODIFY `brand_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_category`
--
ALTER TABLE `tbl_category`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_complaint`
--
ALTER TABLE `tbl_complaint`
  MODIFY `complaint_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tbl_district`
--
ALTER TABLE `tbl_district`
  MODIFY `district_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `tbl_expense`
--
ALTER TABLE `tbl_expense`
  MODIFY `expense_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `tbl_expensetype`
--
ALTER TABLE `tbl_expensetype`
  MODIFY `expensetype_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  MODIFY `feedback_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_income`
--
ALTER TABLE `tbl_income`
  MODIFY `income_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `tbl_incometype`
--
ALTER TABLE `tbl_incometype`
  MODIFY `incometype_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `tbl_loan`
--
ALTER TABLE `tbl_loan`
  MODIFY `loan_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_place`
--
ALTER TABLE `tbl_place`
  MODIFY `place_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=152;

--
-- AUTO_INCREMENT for table `tbl_rating`
--
ALTER TABLE `tbl_rating`
  MODIFY `rating_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `tbl_subcategory`
--
ALTER TABLE `tbl_subcategory`
  MODIFY `subcategory_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tbl_user`
--
ALTER TABLE `tbl_user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
