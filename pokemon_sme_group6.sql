-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 02, 2026 at 01:16 PM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pokemon_sme_group6`
--

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `customer_id` int(11) NOT NULL,
  `customer_name` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `address` varchar(180) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`customer_id`, `customer_name`, `email`, `phone`, `address`) VALUES
(1, 'Jorge Hanson', 'Hanson@email.com', '09200000001', 'Pallet Town'),
(2, 'Cristal Hass', 'crystal@email.com', '09200000002', 'Cerulean City'),
(3, 'Dane Kovalev', 'kovalev@email.com', '09200000003', 'Pewter City'),
(4, 'Jin-ho Whitney', 'jinho@email.com', '09200000004', 'Littleroot Town'),
(5, 'Jo Miranda', 'miranda@email.com', '09200000005', 'Twinleaf Town'),
(6, 'Ginger Waxweiler', 'gingerwax@email.com', '09200000006', 'Eterna City'),
(7, 'Nicoline Brodbeck', 'brodbeck@email.com', '09200000007', 'Opelucid City'),
(8, 'Selena Quijada', 'selena@email.com', '09200000008', 'Vaniville Town'),
(9, 'Wilian Kaufmann', 'coughman@email.com', '09200000009', 'Lumiose City'),
(10, 'Yuzhen Mandel', 'mandible@email.com', '09200000010', 'Hauoli City'),
(11, 'Jiro Caleb', 'scizor@email.com', '09200000011', 'Hauoli City'),
(12, 'Marcian Mortimer', 'mort@email.com', '09200000012', 'Spikemuth'),
(13, 'Cataleya Schenk', 'catelaya@email.com', '09200000013', 'Postwick'),
(14, 'Lily-Rose Bach', 'theroseisback@email.com', '09200000014', 'Vermilion City'),
(15, 'Ingeborg Longo', 'illongo@email.com', '09200000015', 'Vermilion City'),
(16, 'Ivana Trent', 'ivanatrench@email.com', '09200000016', 'Mesagoza'),
(17, 'Osita Beck', 'osita@email.com', '09200000017', 'Artazon'),
(18, 'Tòmas Ripley', 'ripley@email.com', '09200000018', 'Levincia'),
(19, 'Dorete Santos', 'dorito@email.com', '09200000019', 'Medali'),
(20, 'Maike Derricks', 'maike@email.com', '09200000020', 'Cortondo');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `employee_id` int(11) NOT NULL,
  `employee_name` varchar(150) NOT NULL,
  `job_title` varchar(80) NOT NULL,
  `shift_schedule` varchar(40) NOT NULL,
  `phone` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`employee_id`, `employee_name`, `job_title`, `shift_schedule`, `phone`) VALUES
(1, 'Marco Santos', 'Workshop Manager', 'Day', '09300000001'),
(2, 'Lara Cruz', 'Production Staff', 'Day', '09300000002'),
(3, 'Nico Reyes', 'Production Staff', 'Day', '09300000003'),
(4, 'Bea Garcia', 'Quality Checker', 'Day', '09300000004'),
(5, 'Paolo Mendoza', 'Printer', 'Day', '09300000005'),
(6, 'Jessa Torres', 'Sewing Staff', 'Day', '09300000006'),
(7, 'Kyle Ramos', 'Sewing Staff', 'Day', '09300000007'),
(8, 'Mia Aquino', 'Inventory Manager', 'Day', '09300000008'),
(9, 'John Flores', 'Inventory Assistant', 'Day', '09300000009'),
(10, 'Ella Navarro', 'Sales Staff', 'Morning', '09300000010'),
(11, 'Carlo Castillo', 'Sales Staff', 'Afternoon', '09300000011'),
(12, 'Anne Villanueva', 'Sales Staff', 'Morning', '09300000012'),
(13, 'Luis Domingo', 'Sales Staff', 'Afternoon', '09300000013'),
(14, 'Rina Morales', 'Sales Staff', 'Morning', '09300000014'),
(15, 'Mark Fernandez', 'Online Orders Staff', 'Day', '09300000015'),
(16, 'Joy Perez', 'Packaging Staff', 'Day', '09300000016'),
(17, 'Ryan Manalo', 'Courier Coordinator', 'Day', '09300000017'),
(18, 'Cathy Lim', 'Cashier', 'Morning', '09300000018'),
(19, 'Ethan Tan', 'Cashier', 'Afternoon', '09300000019'),
(20, 'Sofia Ong', 'System Administrator', 'Day', '09300000020');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `order_date` date NOT NULL,
  `order_status` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `customer_id`, `employee_id`, `order_date`, `order_status`) VALUES
(1, 1, 10, '2026-01-05', 'Completed'),
(2, 2, 11, '2026-01-06', 'Completed'),
(3, 3, 12, '2026-01-07', 'Completed'),
(4, 4, 13, '2026-01-08', 'Processing'),
(5, 5, 14, '2026-01-09', 'Completed'),
(6, 6, 15, '2026-01-10', 'Shipped'),
(7, 7, 10, '2026-01-11', 'Completed'),
(8, 8, 11, '2026-01-12', 'Processing'),
(9, 9, 12, '2026-01-13', 'Completed'),
(10, 10, 13, '2026-01-14', 'Shipped'),
(11, 11, 14, '2026-01-15', 'Completed'),
(12, 12, 15, '2026-01-16', 'Completed'),
(13, 13, 10, '2026-01-17', 'Processing'),
(14, 14, 11, '2026-01-18', 'Completed'),
(15, 15, 12, '2026-01-19', 'Shipped'),
(16, 16, 13, '2026-01-20', 'Completed'),
(17, 17, 14, '2026-01-21', 'Processing'),
(18, 18, 15, '2026-01-22', 'Completed'),
(19, 19, 10, '2026-01-23', 'Completed'),
(20, 20, 11, '2026-01-24', 'Shipped');

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `order_detail_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_details`
--

INSERT INTO `order_details` (`order_detail_id`, `order_id`, `product_id`, `quantity`, `unit_price`) VALUES
(1, 1, 1, 2, 899.00),
(2, 2, 3, 1, 1799.00),
(3, 3, 5, 2, 599.00),
(4, 4, 7, 3, 299.00),
(5, 5, 9, 1, 499.00),
(6, 6, 10, 2, 249.00),
(7, 7, 12, 1, 199.00),
(8, 8, 14, 4, 149.00),
(9, 9, 16, 1, 899.00),
(10, 10, 18, 1, 2299.00),
(11, 11, 2, 2, 899.00),
(12, 12, 4, 1, 1799.00),
(13, 13, 6, 1, 599.00),
(14, 14, 8, 2, 299.00),
(15, 15, 11, 2, 249.00),
(16, 16, 13, 1, 199.00),
(17, 17, 15, 3, 149.00),
(18, 18, 17, 1, 899.00),
(19, 19, 19, 1, 1099.00),
(20, 20, 20, 1, 1999.00);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(150) NOT NULL,
  `category` varchar(60) NOT NULL,
  `size` varchar(20) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock_quantity` int(11) NOT NULL,
  `supplier_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `product_name`, `category`, `size`, `price`, `stock_quantity`, `supplier_id`) VALUES
(1, 'Pikachu Graphic T-Shirt', 'T-Shirt', 'Medium', 899.00, 30, 1),
(2, 'Pikachu Graphic T-Shirt', 'T-Shirt', 'Large', 899.00, 25, 1),
(3, 'Charizard Hoodie', 'Hoodie', 'Large', 1799.00, 15, 5),
(4, 'Bulbasaur Hoodie', 'Hoodie', 'Medium', 1799.00, 12, 6),
(5, 'Squirtle Cap', 'Cap', 'One Size', 599.00, 20, 9),
(6, 'Eevee Cap', 'Cap', 'One Size', 599.00, 18, 9),
(7, 'Poké Ball Socks', 'Socks', 'Free Size', 299.00, 40, 10),
(8, 'Snorlax Socks', 'Socks', 'Free Size', 299.00, 35, 10),
(9, 'Pokémon Canvas Tote Bag', 'Tote Bag', 'Standard', 499.00, 28, 11),
(10, 'Pikachu Enamel Pin', 'Enamel Pin', 'Standard', 249.00, 50, 7),
(11, 'Mew Enamel Pin', 'Enamel Pin', 'Standard', 249.00, 45, 7),
(12, 'Poké Ball Keychain', 'Keychain', 'Standard', 199.00, 55, 17),
(13, 'Team Rocket Keychain', 'Keychain', 'Standard', 199.00, 40, 17),
(14, 'Pikachu Sticker Pack', 'Sticker', 'Pack', 149.00, 70, 8),
(15, 'Kanto Starter Sticker Pack', 'Sticker', 'Pack', 149.00, 65, 8),
(16, 'Gengar Graphic T-Shirt', 'T-Shirt', 'Small', 899.00, 22, 13),
(17, 'Lucario Graphic T-Shirt', 'T-Shirt', 'Large', 899.00, 20, 18),
(18, 'Pokémon Trainer Jacket', 'Jacket', 'Medium', 2299.00, 10, 20),
(19, 'Custom Name T-Shirt', 'T-Shirt', 'Medium', 1099.00, 15, 1),
(20, 'Limited Edition Event Hoodie', 'Hoodie', 'Large', 1999.00, 8, 5);

-- --------------------------------------------------------

--
-- Table structure for table `raw_materials`
--

CREATE TABLE `raw_materials` (
  `material_id` int(11) NOT NULL,
  `material_name` varchar(120) NOT NULL,
  `unit` varchar(30) NOT NULL,
  `quantity_in_stock` int(11) NOT NULL,
  `supplier_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `raw_materials`
--

INSERT INTO `raw_materials` (`material_id`, `material_name`, `unit`, `quantity_in_stock`, `supplier_id`) VALUES
(1, 'Black Cotton Fabric', 'meters', 250, 1),
(2, 'White Cotton Fabric', 'meters', 300, 5),
(3, 'Red Cotton Fabric', 'meters', 180, 6),
(4, 'Blue Cotton Fabric', 'meters', 175, 1),
(5, 'Yellow Cotton Fabric', 'meters', 160, 13),
(6, 'Black Printing Ink', 'bottles', 45, 3),
(7, 'White Printing Ink', 'bottles', 50, 3),
(8, 'Red Printing Ink', 'bottles', 35, 14),
(9, 'Blue Printing Ink', 'bottles', 35, 14),
(10, 'Sewing Thread Black', 'rolls', 80, 2),
(11, 'Sewing Thread White', 'rolls', 85, 2),
(12, 'Tote Bag Canvas', 'pieces', 120, 11),
(13, 'Metal Keychain Rings', 'pieces', 250, 17),
(14, 'Enamel Pin Bases', 'pieces', 180, 7),
(15, 'Sticker Paper', 'packs', 60, 8),
(16, 'Cardboard Packaging', 'pieces', 300, 4),
(17, 'Clothing Labels', 'pieces', 500, 19),
(18, 'Elastic Bands', 'meters', 200, 10),
(19, 'Cap Panels', 'pieces', 100, 9),
(20, 'Hoodie Zippers', 'pieces', 90, 20);

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `supplier_id` int(11) NOT NULL,
  `supplier_name` varchar(120) NOT NULL,
  `contact_person` varchar(120) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `address` varchar(180) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`supplier_id`, `supplier_name`, `contact_person`, `phone`, `address`) VALUES
(1, 'PokéFabric PH', 'Ramon Lim', '09180000001', 'Manila'),
(2, 'Bright Thread Supply', 'Anna Reyes', '09180000002', 'Quezon City'),
(3, 'ColorPrint Inks', 'Mark Tan', '09180000003', 'Makati'),
(4, 'Kanto Packaging', 'Liza Cruz', '09180000004', 'Pasig'),
(5, 'Island Textile Trading', 'Carlo Yu', '09180000005', 'Cebu City'),
(6, 'Prime Cotton Depot', 'Helen Santos', '09180000006', 'Taguig'),
(7, 'Badge and Pin Works', 'Victor Ong', '09180000007', 'Caloocan'),
(8, 'StickerHouse PH', 'Grace Flores', '09180000008', 'Marikina'),
(9, 'CapCraft Wholesale', 'Edwin Ramos', '09180000009', 'Mandaluyong'),
(10, 'Socks Plus Trading', 'Mila Garcia', '09180000010', 'Pasay'),
(11, 'EcoTote Materials', 'Oscar Mendoza', '09180000011', 'Antipolo'),
(12, 'NeedlePro Supplies', 'Irene Navarro', '09180000012', 'Baguio'),
(13, 'Soft Fabric Center', 'Paolo Castillo', '09180000013', 'Iloilo City'),
(14, 'PrintTech Solutions', 'Nina Aquino', '09180000014', 'Cavite'),
(15, 'SafePack Distributors', 'Ramon Villanueva', '09180000015', 'Laguna'),
(16, 'ThreadLine Trading', 'Joy Domingo', '09180000016', 'Batangas'),
(17, 'Accessory World', 'Luis Morales', '09180000017', 'Pampanga'),
(18, 'Cotton Corner', 'Cynthia Perez', '09180000018', 'Rizal'),
(19, 'LabelWorks PH', 'Henry Manalo', '09180000019', 'Muntinlupa'),
(20, 'Metro Craft Supply', 'Diana Fernandez', '09180000020', 'Davao City');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`customer_id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`employee_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `fk_order_customer` (`customer_id`),
  ADD KEY `fk_order_employee` (`employee_id`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`order_detail_id`),
  ADD KEY `fk_detail_order` (`order_id`),
  ADD KEY `fk_detail_product` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `fk_product_supplier` (`supplier_id`);

--
-- Indexes for table `raw_materials`
--
ALTER TABLE `raw_materials`
  ADD PRIMARY KEY (`material_id`),
  ADD KEY `fk_material_supplier` (`supplier_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`supplier_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `employee_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `order_detail_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `raw_materials`
--
ALTER TABLE `raw_materials`
  MODIFY `material_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `supplier_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_order_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  ADD CONSTRAINT `fk_order_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`);

--
-- Constraints for table `order_details`
--
ALTER TABLE `order_details`
  ADD CONSTRAINT `fk_detail_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `fk_detail_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_product_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`);

--
-- Constraints for table `raw_materials`
--
ALTER TABLE `raw_materials`
  ADD CONSTRAINT `fk_material_supplier` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`supplier_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
