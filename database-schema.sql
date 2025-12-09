-- TasteBite Food Delivery Database Schema
-- Run this script in your Render MySQL database after creation

-- Drop tables if they exist (for fresh install)
DROP TABLE IF EXISTS `orderitem`;
DROP TABLE IF EXISTS `order`;
DROP TABLE IF EXISTS `menu`;
DROP TABLE IF EXISTS `restaurant`;
DROP TABLE IF EXISTS `user`;

-- Create User table
CREATE TABLE `user` (
  `userId` INT PRIMARY KEY AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `email` VARCHAR(100) UNIQUE NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `phoneNumber` VARCHAR(20),
  `address` VARCHAR(255),
  `role` VARCHAR(20) DEFAULT 'customer',
  `createdAt` TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create Restaurant table
CREATE TABLE `restaurant` (
  `restaurantId` INT PRIMARY KEY AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `cuisineType` VARCHAR(50),
  `deliveryTime` INT DEFAULT 30,
  `address` VARCHAR(255),
  `adminUserId` INT,
  `rating` DECIMAL(2,1) DEFAULT 0.0,
  `isActive` BOOLEAN DEFAULT TRUE,
  `imagePath` VARCHAR(255),
  `createdAt` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`adminUserId`) REFERENCES `user`(`userId`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create Menu table
CREATE TABLE `menu` (
  `menuId` INT PRIMARY KEY AUTO_INCREMENT,
  `restaurantId` INT NOT NULL,
  `itemName` VARCHAR(100) NOT NULL,
  `description` TEXT,
  `price` DECIMAL(10,2) NOT NULL,
  `isAvailable` BOOLEAN DEFAULT TRUE,
  `imagePath` VARCHAR(255),
  `category` VARCHAR(50),
  `createdAt` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`restaurantId`) REFERENCES `restaurant`(`restaurantId`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create Order table
CREATE TABLE `order` (
  `orderId` INT PRIMARY KEY AUTO_INCREMENT,
  `userId` INT NOT NULL,
  `restaurantId` INT NOT NULL,
  `orderDate` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `totalAmount` DECIMAL(10,2) NOT NULL,
  `status` VARCHAR(20) DEFAULT 'pending',
  `paymentMode` VARCHAR(20) DEFAULT 'cash',
  `deliveryAddress` VARCHAR(255),
  `createdAt` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`userId`) REFERENCES `user`(`userId`) ON DELETE CASCADE,
  FOREIGN KEY (`restaurantId`) REFERENCES `restaurant`(`restaurantId`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Create OrderItem table
CREATE TABLE `orderitem` (
  `orderItemId` INT PRIMARY KEY AUTO_INCREMENT,
  `orderId` INT NOT NULL,
  `menuId` INT NOT NULL,
  `quantity` INT NOT NULL DEFAULT 1,
  `subTotal` DECIMAL(10,2) NOT NULL,
  `createdAt` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (`orderId`) REFERENCES `order`(`orderId`) ON DELETE CASCADE,
  FOREIGN KEY (`menuId`) REFERENCES `menu`(`menuId`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert sample data for testing

-- Sample Users
INSERT INTO `user` (`name`, `email`, `password`, `phoneNumber`, `address`, `role`) VALUES
('Admin User', 'admin@tastebite.com', 'admin123', '1234567890', '123 Admin St', 'admin'),
('John Doe', 'john@example.com', 'password123', '9876543210', '456 Customer Ave', 'customer'),
('Jane Smith', 'jane@example.com', 'password123', '5555555555', '789 User Blvd', 'customer');

-- Sample Restaurants
INSERT INTO `restaurant` (`name`, `cuisineType`, `deliveryTime`, `address`, `adminUserId`, `rating`, `isActive`, `imagePath`) VALUES
('Pizza Palace', 'Italian', 30, '100 Pizza Street', 1, 4.5, TRUE, 'images/pizza-palace.jpg'),
('Burger Barn', 'American', 25, '200 Burger Road', 1, 4.3, TRUE, 'images/burger-barn.jpg'),
('Sushi Station', 'Japanese', 40, '300 Sushi Lane', 1, 4.7, TRUE, 'images/sushi-station.jpg'),
('Taco Town', 'Mexican', 20, '400 Taco Trail', 1, 4.4, TRUE, 'images/taco-town.jpg'),
('Curry Corner', 'Indian', 35, '500 Curry Court', 1, 4.6, TRUE, 'images/curry-corner.jpg');

-- Sample Menu Items for Pizza Palace (restaurantId = 1)
INSERT INTO `menu` (`restaurantId`, `itemName`, `description`, `price`, `isAvailable`, `category`) VALUES
(1, 'Margherita Pizza', 'Classic pizza with tomato sauce, mozzarella, and basil', 12.99, TRUE, 'Pizza'),
(1, 'Pepperoni Pizza', 'Loaded with pepperoni and cheese', 14.99, TRUE, 'Pizza'),
(1, 'Garlic Bread', 'Toasted bread with garlic butter', 5.99, TRUE, 'Appetizer'),
(1, 'Caesar Salad', 'Fresh romaine lettuce with Caesar dressing', 7.99, TRUE, 'Salad');

-- Sample Menu Items for Burger Barn (restaurantId = 2)
INSERT INTO `menu` (`restaurantId`, `itemName`, `description`, `price`, `isAvailable`, `category`) VALUES
(2, 'Classic Burger', 'Beef patty with lettuce, tomato, and cheese', 9.99, TRUE, 'Burger'),
(2, 'Chicken Burger', 'Grilled chicken with special sauce', 10.99, TRUE, 'Burger'),
(2, 'French Fries', 'Crispy golden fries', 4.99, TRUE, 'Side'),
(2, 'Milkshake', 'Creamy vanilla milkshake', 5.99, TRUE, 'Beverage');

-- Sample Menu Items for Sushi Station (restaurantId = 3)
INSERT INTO `menu` (`restaurantId`, `itemName`, `description`, `price`, `isAvailable`, `category`) VALUES
(3, 'California Roll', 'Crab, avocado, and cucumber roll', 11.99, TRUE, 'Sushi'),
(3, 'Salmon Nigiri', 'Fresh salmon over rice', 13.99, TRUE, 'Sushi'),
(3, 'Miso Soup', 'Traditional Japanese soup', 3.99, TRUE, 'Soup'),
(3, 'Edamame', 'Steamed soybeans with sea salt', 4.99, TRUE, 'Appetizer');

-- Sample Menu Items for Taco Town (restaurantId = 4)
INSERT INTO `menu` (`restaurantId`, `itemName`, `description`, `price`, `isAvailable`, `category`) VALUES
(4, 'Beef Tacos', 'Three soft tacos with seasoned beef', 8.99, TRUE, 'Taco'),
(4, 'Chicken Quesadilla', 'Grilled chicken with cheese in a tortilla', 9.99, TRUE, 'Quesadilla'),
(4, 'Nachos Supreme', 'Tortilla chips with cheese, salsa, and guacamole', 7.99, TRUE, 'Appetizer'),
(4, 'Churros', 'Sweet fried dough with cinnamon sugar', 5.99, TRUE, 'Dessert');

-- Sample Menu Items for Curry Corner (restaurantId = 5)
INSERT INTO `menu` (`restaurantId`, `itemName`, `description`, `price`, `isAvailable`, `category`) VALUES
(5, 'Chicken Tikka Masala', 'Creamy tomato curry with chicken', 13.99, TRUE, 'Curry'),
(5, 'Vegetable Biryani', 'Aromatic rice with mixed vegetables', 11.99, TRUE, 'Rice'),
(5, 'Naan Bread', 'Soft Indian flatbread', 2.99, TRUE, 'Bread'),
(5, 'Mango Lassi', 'Sweet yogurt drink with mango', 4.99, TRUE, 'Beverage');

-- Create indexes for better performance
CREATE INDEX idx_user_email ON `user`(`email`);
CREATE INDEX idx_restaurant_active ON `restaurant`(`isActive`);
CREATE INDEX idx_menu_restaurant ON `menu`(`restaurantId`);
CREATE INDEX idx_order_user ON `order`(`userId`);
CREATE INDEX idx_order_status ON `order`(`status`);
CREATE INDEX idx_orderitem_order ON `orderitem`(`orderId`);

-- Display success message
SELECT 'Database schema created successfully!' AS Status;
SELECT COUNT(*) AS TotalUsers FROM `user`;
SELECT COUNT(*) AS TotalRestaurants FROM `restaurant`;
SELECT COUNT(*) AS TotalMenuItems FROM `menu`;
