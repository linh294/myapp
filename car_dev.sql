-- phpMyAdmin SQL Dump
-- version 4.8.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 05, 2019 at 08:01 AM
-- Server version: 10.1.37-MariaDB
-- PHP Version: 7.3.0

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `car_dev`
--

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` int(11) NOT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `image` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_vietnamese_ci DEFAULT NULL,
  `detail` text COLLATE utf8_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `image`, `detail`) VALUES
(1, 'Toyota', 'logo-Toyota.png_20190905014803', 'Toyota Motor Corporation is a Japanese multinational automotive manufacturer headquartered in Toyota, Aichi, Japan. In 2017, Toyota corporate structure consisted of 364,445 employees worldwide and, as of September 2018, was the sixth-largest company in the world by revenue. As of 2017, Toyota is the largest automotive manufacturer. Toyota was the world first automobile manufacturer to produce more than 10 million vehicles per year which it has done since 2012, when it also reported the production of its 200-millionth vehicle. As of July 2014, Toyota was the largest listed company in Japan by market capitalization (worth more than twice as much as number 2-ranked SoftBank) and by revenue.\r\n\r\nToyota is the world market leader in sales of hybrid electric vehicles, and one of the largest companies to encourage the mass-market adoption of hybrid vehicles across the globe. Toyota is also a market leader in hydrogen fuel-cell vehicles. Cumulative global sales of Toyota and Lexus hybrid passenger car models achieved the 10 million milestone in January 2017. Its Prius family is the world top selling hybrid nameplate with over 6 million units sold worldwide as of January 2017.'),
(5, 'Mercedes', 'mercedeslogo.jpg_20190904104132', 'Mercedes-Benz is a German global automobile marque and a division of Daimler AG. The brand is known for luxury vehicles, buses, coaches, and trucks. The headquarters is in Stuttgart, Baden-Württemberg. The name first appeared in 1926 under Daimler-Benz. In 2018, Mercedes-Benz was the biggest selling premium vehicle brand in the world, having sold 2.31 million passenger cars.\r\n\r\nMercedes-Benz traces its origins to Daimler-Motoren-Gesellschafts 1901 Mercedes and Karl Benzs 1886 Benz Patent-Motorwagen, which is widely regarded as the first gasoline-powered automobile. The slogan for the brand is \"the best or nothing\".');

-- --------------------------------------------------------

--
-- Table structure for table `cars`
--

CREATE TABLE `cars` (
  `id` int(11) NOT NULL,
  `name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `brand_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `price` int(11) NOT NULL,
  `image` varchar(1000) COLLATE utf8_unicode_ci DEFAULT NULL,
  `detail` text COLLATE utf8_unicode_ci,
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1. New - 2. Old',
  `story` text COLLATE utf8_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `cars`
--

INSERT INTO `cars` (`id`, `name`, `brand_id`, `category_id`, `price`, `image`, `detail`, `status`, `story`) VALUES
(3, 'Toyota Corolla altis 1.8G AT 2010', 1, 28, 20579, 'toyota_corolla_altis.jpg_20190903195638', '- Origin: Assembled in the country\r\n- Status: Used car\r\n- Category: Sedan\r\n- Number of Km traveled: 130000 Km\r\n- Exterior color: Black\r\n- Interior color: Cream\r\n- Number of doors: 4 doors\r\n- Number of seats: 5 seats\r\n- Fuel: Gasoline\r\n- Gearbox: Automatic', 2, 'Mr. L used this car to travel around Vietnam.\r\n\r\nHe is a careful person who drives safely all the time.'),
(6, 'Mercedes Benz A class A200 - 2013', 5, 27, 32154, 'mercedes-benz-a-class-a200-2013.jpg', '- Origin: Import\r\n- Status: Used car\r\n- Model: Hatchback\r\n- Km traveled: 56000 km\r\n- Exterior color: White\r\n- Interior color: Black\r\n- Number of doors: 5 doors\r\n- Number of seats: 5 seats\r\n- Fuel: Gasoline\r\n- Fuel injection system: Electronic Injection\r\n- Gearbox: Automatic\r\n- Fuel consumption: 8 L / 100Km', 2, 'This is a secondhand car but very good.\r\n\r\nThe owner of this car loves it very much.'),
(8, 'Mercedes Benz GL 550 2008', 5, 29, 46302, 'Mercedes-Benz-550.jpg_20190904112059', '- Origin: Import\r\n- Status: Used car\r\n- Model: SUV\r\n- Number of Km traveled: 70000 Km\r\n- Exterior color: Black\r\n- Interior color: Cream\r\n- Number of doors: 5 doors\r\n- Number of seats: 7 seats', 1, ''),
(9, 'Kia Morning Van 1.0 AT 2016', 1, 30, 12433, 'Kia-Morning-Van-10-AT-2016.jpg_20190904060012', '- Origin: Import\r\n- Status: Used car\r\n- Models: Van\r\n- Number of Km traveled: 25000 Km\r\n- Exterior color: Red\r\n- Interior color: Gray\r\n- Number of doors: 5 doors\r\n- Number of seats: 2 seats\r\n- Fuel: Gasoline\r\n- Fuel injection system: Electronic Injection\r\n- Gearbox: Automatic\r\n- Fuel consumption: 6 L / 100Km', 2, 'ddd');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `category` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `detail` text COLLATE utf8_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `category`, `detail`) VALUES
(27, 'Hatchback', 'A hatchback is a car with a hatch-type rear door that opens upwards and often a shared volume for the passenger and cargo areas.\r\n\r\nWhen the body style of a car is described as a hatchback, typically it is referring to a utilitarian small car; however hatchback doors are also used on several sports cars, SUVs and large luxury cars. The modern form of the hatchback body style was developed through the 1960s and rose in popularity through the 1970s.'),
(28, 'SEDAN', 'A sedan — also saloon — is a passenger car in a three-box configuration with separate compartments for engine, passenger, and cargo.\r\n\r\nFirst recorded use as a name for a car body was in 1912. The name comes from a 17th-century development of a litter, the sedan chair, a one-person enclosed box with windows and carried by porters.\r\n\r\nVariations of the sedan style of body include: close-coupled sedan, club sedan, convertible sedan, fastback sedan, hardtop sedan, notchback sedan and sedanet/sedanette.'),
(29, 'SUV', 'Sport utility vehicle (SUV) is a category of motor vehicles that combine elements of road-going passenger cars with features from off-road vehicles, such as raised ground clearance and four-wheel drive.\r\n\r\nThere is no commonly agreed definition of an SUV, and usage varies between countries. Some definitions claim that an SUV must be built on a light truck chassis; however, broader definitions consider any vehicle with off-road design features to be an SUV. Crossover SUV is defined as an SUV built with a unibody construction (as per passenger cars), however in many cases crossovers are simply referred to as SUVs. In some countries—such as the United States—SUVs have been classified as \"light trucks\", resulting in more lenient regulations compared to passenger cars.\r\n\r\nThe predecessors to SUVs date back to military and low-volume models from the late 1930s, and the four-wheel drive station wagons and carryalls that began to be introduced in 1949. The 1984 Jeep Cherokee (XJ) is considered to be the first SUV in the modern style. Most SUVs produced today use unibody construction (as per passenger cars); however, in the past many SUVs used body-on-frame construction.\r\n\r\nDuring the late 1990s and early 2000s, the popularity of SUVs greatly increased, often at the expense of the popularity of large sedans and station wagons. More recently, smaller SUVs, mid-size and crossovers have become increasingly popular. SUVs are currently the world largest automotive segment and accounted for 36.8% of the world passenger car market in 2017.'),
(30, 'VAN', 'A van is a type of road vehicle used for transporting goods or people. Depending on the type of van, it can be bigger or smaller than a truck and SUV, and bigger than a common car. There is some varying in the scope of the word across the different English-speaking countries. The smallest vans, microvans, are used for transporting either goods or people in tiny quantities. \r\n\r\nMini MPVs, Compact MPVs, and MPVs are all small vans usually used for transporting people in small quantities. Larger vans with passenger seats are used for institutional purposes, such as transporting students. Larger vans with only front seats are often used for business purposes, to carry goods and equipment. Specially-equipped vans are used by television stations as mobile studios. Postal services and courier companies use large step vans to deliver packages.');

-- --------------------------------------------------------

--
-- Table structure for table `company`
--

CREATE TABLE `company` (
  `id` int(11) NOT NULL,
  `detail` text COLLATE utf8_unicode_ci NOT NULL,
  `address` varchar(100) COLLATE utf8_unicode_ci NOT NULL,
  `email` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `image` text COLLATE utf8_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `company`
--

INSERT INTO `company` (`id`, `detail`, `address`, `email`, `image`) VALUES
(1, 'We are CARVAN AUTO. The ‘CARVAN’ is largest online car market. It caters to needs of everyone, be it a family, business or individuals. This initiative is aimed towards providing information and details about CAR’s to buyers.\r\n\r\nThe site provides details and specifications of various models offered by the companies. It also provide pictures and images to have a better look.\r\n \r\n‘CARVAN’ is looking to provide information and also connect with prospective customers.\r\n\r\nWe are the best AUTO ever!\r\n\r\nWelcome to our page!\r\n\r\nSome events are as belows:\r\n', '111 Kim Ma Street, Hanoi, Vietnam', 'test222@yahoo.com', 'car_company.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` int(11) NOT NULL,
  `date` date NOT NULL,
  `event` text COLLATE utf8_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `date`, `event`) VALUES
(6, '2019-08-04', 'This is an interesting event!'),
(7, '2019-08-29', 'Birthday of MJ'),
(9, '2019-08-17', 'SALE OFF day'),
(13, '2019-08-18', 'Birthday of GD'),
(14, '2019-08-11', 'This is test event info'),
(15, '2019-09-04', 'Birthday of CARVAN founder'),
(17, '2019-09-05', 'School day');

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `id` int(11) NOT NULL,
  `car_id` int(11) NOT NULL,
  `car_name` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `car_price` float NOT NULL,
  `name` varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  `email` varchar(30) COLLATE utf8_unicode_ci NOT NULL,
  `phone_number` varchar(11) COLLATE utf8_unicode_ci NOT NULL,
  `status` int(1) NOT NULL DEFAULT '1' COMMENT '1. New - 2. Inprogress - 3. Cancel - 4.Complete'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `order_details`
--

INSERT INTO `order_details` (`id`, `car_id`, `car_name`, `car_price`, `name`, `email`, `phone_number`, `status`) VALUES
(16, 3, 'Toyota Corolla altis 1.8G AT 2010', 20579, 'linh', 'linh@yahoo.com', '0123456789', 1),
(19, 9, 'Kia Morning Van 1.0 AT 2016', 12433, 'linhishere', 'nguyenbaolinh2904@gmail.com', '0333222111', 3),
(20, 8, 'Mercedes Benz GL 550 2008', 46302, 'iamlinh', 'iamlinh@gmail.com', '0987654321', 4);

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `id` int(11) NOT NULL,
  `username` varchar(50) COLLATE utf8_unicode_ci NOT NULL,
  `password` varchar(50) COLLATE utf8_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`id`, `username`, `password`) VALUES
(1, 'admin', 'd033e22ae348aeb5660fc2140aec35850c4da997'),
(2, 'staff', '6ccb4b7c39a6e77f76ecfa935a855c6c46ad5611'),
(3, 'linhnb', '7c222fb2927d828af22f592134e8932480637c0d');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cars`
--
ALTER TABLE `cars`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `company`
--
ALTER TABLE `company`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `cars`
--
ALTER TABLE `cars`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `company`
--
ALTER TABLE `company`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
