-- Database table creation and sample data
-- Select the project database before executing this file.
-- WARNING: This script drops and recreates the project tables.

-- Sample-data foreign key subqueries assisted by ChatGPT.
-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- AUTOCOMMIT
SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, AUTOCOMMIT=0;

-- -----------------------------------------------------
-- Schema CS340_Project_Schema
-- -----------------------------------------------------
-- CREATE SCHEMA IF NOT EXISTS `ENTER DATABASE NAME HERE` DEFAULT CHARACTER SET utf8 ;
-- USE `ENTER DATABASE NAME HERE` ;


-- -----------------------------------------------------
-- Drop the tables if they exist
-- -----------------------------------------------------
DROP TABLE IF EXISTS `CartGames`;
DROP TABLE IF EXISTS `Carts`;
DROP TABLE IF EXISTS `GameGenres`;
DROP TABLE IF EXISTS `Genres`;
DROP TABLE IF EXISTS `OrderGames`;
DROP TABLE IF EXISTS `Orders`;
DROP TABLE IF EXISTS `Games`;
DROP TABLE IF EXISTS `Publishers`;
DROP TABLE IF EXISTS `Users`;


-- -----------------------------------------------------
-- Table `Users`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Users` (
  `userId` INT NOT NULL AUTO_INCREMENT,
  `firstName` VARCHAR(100) NOT NULL,
  `lastName` VARCHAR(100) NOT NULL,
  `userName` VARCHAR(100) NOT NULL,
  `email` VARCHAR(100) NOT NULL,
  `billingAddress` VARCHAR(100) NOT NULL,
  `city` VARCHAR(100) NOT NULL,
  `country` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`userId`),
  UNIQUE INDEX `userId_UNIQUE` (`userId` ASC) ,
  UNIQUE INDEX `userName_UNIQUE` (`userName` ASC) ,
  UNIQUE INDEX `email_UNIQUE` (`email` ASC) )
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `Publishers`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Publishers` (
  `publisherId` INT NOT NULL AUTO_INCREMENT,
  `publisherName` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`publisherId`),
  UNIQUE INDEX `publisherId_UNIQUE` (`publisherId` ASC) ,
  UNIQUE INDEX `publisherName_UNIQUE` (`publisherName` ASC) )
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `Games`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Games` (
  `gameId` INT NOT NULL AUTO_INCREMENT,
  `publisherId` INT NOT NULL,
  `gameName` VARCHAR(100) NOT NULL,
  `releaseDate` DATE NULL,
  `price` DECIMAL(6,2) NOT NULL,
  PRIMARY KEY (`gameId`),
  UNIQUE INDEX `gameId_UNIQUE` (`gameId` ASC) ,
  INDEX `fk_Game_Publisher1_idx` (`publisherId` ASC) ,
  CONSTRAINT `fk_Game_Publisher1`
    FOREIGN KEY (`publisherId`)
    REFERENCES `Publishers` (`publisherId`)
    ON DELETE RESTRICT
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `Orders`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Orders` (
  `orderId` INT NOT NULL AUTO_INCREMENT,
  `userId` INT NOT NULL,
  `orderDate` DATETIME NOT NULL,
  PRIMARY KEY (`orderId`),
  UNIQUE INDEX `orderID_UNIQUE` (`orderId` ASC) ,
  INDEX `fk_Order_User_idx` (`userId` ASC) ,
  CONSTRAINT `fk_Order_User`
    FOREIGN KEY (`userId`)
    REFERENCES `Users` (`userId`)
    ON DELETE CASCADE
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `OrderGames`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `OrderGames` (
  `orderGameId` INT NOT NULL AUTO_INCREMENT,
  `orderId` INT NOT NULL,
  `gameId` INT NOT NULL,
  `salePrice` DECIMAL(6,2) NOT NULL,
  INDEX `fk_Order Item_Order1_idx` (`orderId` ASC) ,
  INDEX `fk_Order Item_Game1_idx` (`gameId` ASC) ,
  PRIMARY KEY (`orderGameId`),
  UNIQUE INDEX `orderGamesId_UNIQUE` (`orderGameId` ASC) ,
  UNIQUE INDEX `uniqueOrderGame` (`orderId` ASC, `gameId` ASC) ,
  CONSTRAINT `fk_Order Item_Order1`
    FOREIGN KEY (`orderId`)
    REFERENCES `Orders` (`orderId`)
    ON DELETE CASCADE
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Order Item_Game1`
    FOREIGN KEY (`gameId`)
    REFERENCES `Games` (`gameId`)
    ON DELETE CASCADE
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `Genres`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Genres` (
  `genreId` INT NOT NULL AUTO_INCREMENT,
  `genreName` VARCHAR(100) NOT NULL,
  `description` VARCHAR(1000) NULL,
  PRIMARY KEY (`genreId`),
  UNIQUE INDEX `genreId_UNIQUE` (`genreId` ASC) ,
  UNIQUE INDEX `genreName_UNIQUE` (`genreName` ASC) )
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `GameGenres`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `GameGenres` (
  `gameGenreId` INT NOT NULL AUTO_INCREMENT,
  `gameId` INT NOT NULL,
  `genreId` INT NOT NULL,
  INDEX `fk_Game Genre_Genre1_idx` (`genreId` ASC) ,
  PRIMARY KEY (`gameGenreId`),
  UNIQUE INDEX `gameGenresId_UNIQUE` (`gameGenreId` ASC) ,
  UNIQUE INDEX `uniqueGameGenre` (`gameId` ASC, `genreId` ASC) ,
  CONSTRAINT `fk_Game Genre_Game1`
    FOREIGN KEY (`gameId`)
    REFERENCES `Games` (`gameId`)
    ON DELETE CASCADE
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Game Genre_Genre1`
    FOREIGN KEY (`genreId`)
    REFERENCES `Genres` (`genreId`)
    ON DELETE CASCADE
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `Carts`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `Carts` (
  `cartId` INT NOT NULL AUTO_INCREMENT,
  `userId` INT NOT NULL,
  PRIMARY KEY (`cartId`),
  UNIQUE INDEX `cartID_UNIQUE` (`cartId` ASC) ,
  INDEX `fk_Cart_User1_idx` (`userId` ASC) ,
  UNIQUE INDEX `userId_UNIQUE` (`userId` ASC) ,
  CONSTRAINT `fk_Cart_User1`
    FOREIGN KEY (`userId`)
    REFERENCES `Users` (`userId`)
    ON DELETE CASCADE
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `CartGames`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `CartGames` (
  `cartGameId` INT NOT NULL AUTO_INCREMENT,
  `cartId` INT NOT NULL,
  `gameId` INT NOT NULL,
  PRIMARY KEY (`cartGameId`),
  INDEX `fk_CartGames_Games1_idx` (`gameId` ASC) ,
  UNIQUE INDEX `cartGamesId_UNIQUE` (`cartGameId` ASC) ,
  UNIQUE INDEX `uniqueCartGame` (`cartId` ASC, `gameId` ASC) ,
  CONSTRAINT `fk_CartGames_Carts1`
    FOREIGN KEY (`cartId`)
    REFERENCES `Carts` (`cartId`)
    ON DELETE CASCADE
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_CartGames_Games1`
    FOREIGN KEY (`gameId`)
    REFERENCES `Games` (`gameId`)
    ON DELETE CASCADE
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;

-- Insert 4 users
INSERT INTO Users (firstName, lastName, userName, email, billingAddress, city, country)
VALUES
('Alex', 'Johnson', 'alexj', 'alex@example.com', '123 Main St', 'Hillsboro', 'USA'),
('Taylor', 'Smith', 'taylors', 'taylor@example.com', '456 Oak Ave', 'Ottawa', 'Canada'),
('Jordan', 'Brown', 'jordanb', 'jordan@example.com', '789 Pine Rd', 'London', 'UK'),
('Casey', 'Rivera', 'caseyr', 'casey@example.com', '18 Cedar St', 'Salem', 'USA');


-- Insert 3 publishers
INSERT INTO Publishers (publisherName)
VALUES
('Pixel Forge Studios'),
('Moonlight Games'),
('Ironclad Interactive');


-- Insert 5 games
-- Resolve publisherId using publisherName.
INSERT INTO Games (publisherId, gameName, releaseDate, price)
VALUES
(
    (SELECT publisherId FROM Publishers WHERE publisherName = 'Pixel Forge Studios'),
    'Shadow Realms',
    '2024-03-15',
    29.99
),
(
    (SELECT publisherId FROM Publishers WHERE publisherName = 'Moonlight Games'),
    'Starbound Trails',
    '2023-08-22',
    39.99
),
(
    (SELECT publisherId FROM Publishers WHERE publisherName = 'Ironclad Interactive'),
    'Dungeon Keepers',
    '2025-01-10',
    19.99
),
((SELECT publisherId FROM Publishers WHERE publisherName = 'Pixel Forge Studios'), 'Ember Coast', '2026-02-12', 24.99),
((SELECT publisherId FROM Publishers WHERE publisherName = 'Moonlight Games'), 'Silent Orbit', NULL, 14.99);


-- Insert 5 orders
-- Resolve userId using userName.
INSERT INTO Orders (userId, orderDate)
VALUES
(
    (SELECT userId FROM Users WHERE userName = 'alexj'),
    '2026-10-01 10:30:00'
),
(
    (SELECT userId FROM Users WHERE userName = 'taylors'),
    '2026-10-02 14:15:00'
),
(
    (SELECT userId FROM Users WHERE userName = 'jordanb'),
    '2026-10-03 18:45:00'
),
((SELECT userId FROM Users WHERE userName = 'alexj'), '2026-10-05 09:00:00'),
((SELECT userId FROM Users WHERE userName = 'taylors'), '2026-10-06 12:00:00');


-- Insert 8 order games
-- Each order/game combination must be unique
INSERT INTO OrderGames (orderId, gameId, salePrice)
VALUES
(
    (SELECT orderId FROM Orders WHERE userId = (SELECT userId FROM Users WHERE userName = 'alexj') AND orderDate = '2026-10-01 10:30:00'),
    (SELECT gameId FROM Games WHERE gameName = 'Shadow Realms' AND publisherId = (SELECT publisherId FROM Publishers WHERE publisherName = 'Pixel Forge Studios')),
    29.99
),
(
    (SELECT orderId FROM Orders WHERE userId = (SELECT userId FROM Users WHERE userName = 'taylors') AND orderDate = '2026-10-02 14:15:00'),
    (SELECT gameId FROM Games WHERE gameName = 'Starbound Trails' AND publisherId = (SELECT publisherId FROM Publishers WHERE publisherName = 'Moonlight Games')),
    39.99
),
(
    (SELECT orderId FROM Orders WHERE userId = (SELECT userId FROM Users WHERE userName = 'jordanb') AND orderDate = '2026-10-03 18:45:00'),
    (SELECT gameId FROM Games WHERE gameName = 'Dungeon Keepers' AND publisherId = (SELECT publisherId FROM Publishers WHERE publisherName = 'Ironclad Interactive')),
    19.99
),
((SELECT orderId FROM Orders WHERE userId = (SELECT userId FROM Users WHERE userName = 'alexj') AND orderDate = '2026-10-01 10:30:00'), (SELECT gameId FROM Games WHERE gameName = 'Ember Coast' AND publisherId = (SELECT publisherId FROM Publishers WHERE publisherName = 'Pixel Forge Studios')), 19.99),
((SELECT orderId FROM Orders WHERE userId = (SELECT userId FROM Users WHERE userName = 'taylors') AND orderDate = '2026-10-02 14:15:00'), (SELECT gameId FROM Games WHERE gameName = 'Shadow Realms' AND publisherId = (SELECT publisherId FROM Publishers WHERE publisherName = 'Pixel Forge Studios')), 24.99),
((SELECT orderId FROM Orders WHERE userId = (SELECT userId FROM Users WHERE userName = 'alexj') AND orderDate = '2026-10-05 09:00:00'), (SELECT gameId FROM Games WHERE gameName = 'Starbound Trails' AND publisherId = (SELECT publisherId FROM Publishers WHERE publisherName = 'Moonlight Games')), 29.99),
((SELECT orderId FROM Orders WHERE userId = (SELECT userId FROM Users WHERE userName = 'alexj') AND orderDate = '2026-10-05 09:00:00'), (SELECT gameId FROM Games WHERE gameName = 'Dungeon Keepers' AND publisherId = (SELECT publisherId FROM Publishers WHERE publisherName = 'Ironclad Interactive')), 19.99),
((SELECT orderId FROM Orders WHERE userId = (SELECT userId FROM Users WHERE userName = 'taylors') AND orderDate = '2026-10-06 12:00:00'), (SELECT gameId FROM Games WHERE gameName = 'Ember Coast' AND publisherId = (SELECT publisherId FROM Publishers WHERE publisherName = 'Pixel Forge Studios')), 24.99);


-- Insert 4 genres
INSERT INTO Genres (genreName, description)
VALUES
('RPG', 'Role-playing games with character progression'),
('Adventure', 'Games focused on exploration and discovery'),
('Strategy', 'Games emphasizing planning and tactical decisions'),
('Simulation', NULL);


-- Insert 6 game genres
-- Each game/genre combination must be unique
INSERT INTO GameGenres (gameId, genreId)
VALUES
(
    (SELECT gameId FROM Games WHERE gameName = 'Shadow Realms' AND publisherId = (SELECT publisherId FROM Publishers WHERE publisherName = 'Pixel Forge Studios')),
    (SELECT genreId FROM Genres WHERE genreName = 'RPG')
),
(
    (SELECT gameId FROM Games WHERE gameName = 'Starbound Trails' AND publisherId = (SELECT publisherId FROM Publishers WHERE publisherName = 'Moonlight Games')),
    (SELECT genreId FROM Genres WHERE genreName = 'Adventure')
),
(
    (SELECT gameId FROM Games WHERE gameName = 'Dungeon Keepers' AND publisherId = (SELECT publisherId FROM Publishers WHERE publisherName = 'Ironclad Interactive')),
    (SELECT genreId FROM Genres WHERE genreName = 'Strategy')
),
((SELECT gameId FROM Games WHERE gameName = 'Starbound Trails' AND publisherId = (SELECT publisherId FROM Publishers WHERE publisherName = 'Moonlight Games')), (SELECT genreId FROM Genres WHERE genreName = 'RPG')),
((SELECT gameId FROM Games WHERE gameName = 'Ember Coast' AND publisherId = (SELECT publisherId FROM Publishers WHERE publisherName = 'Pixel Forge Studios')), (SELECT genreId FROM Genres WHERE genreName = 'Adventure')),
((SELECT gameId FROM Games WHERE gameName = 'Ember Coast' AND publisherId = (SELECT publisherId FROM Publishers WHERE publisherName = 'Pixel Forge Studios')), (SELECT genreId FROM Genres WHERE genreName = 'Strategy'));


-- Insert 3 carts
-- Each user can only have one cart
INSERT INTO Carts (userId)
VALUES
(
    (SELECT userId FROM Users WHERE userName = 'alexj')
),
(
    (SELECT userId FROM Users WHERE userName = 'taylors')
),
(
    (SELECT userId FROM Users WHERE userName = 'jordanb')
);


-- Insert 6 cart games
-- Each cart/game combination must be unique
INSERT INTO CartGames (cartId, gameId)
VALUES
(
    (SELECT cartId FROM Carts WHERE userId = (SELECT userId FROM Users WHERE userName = 'alexj')),
    (SELECT gameId FROM Games WHERE gameName = 'Starbound Trails' AND publisherId = (SELECT publisherId FROM Publishers WHERE publisherName = 'Moonlight Games'))
),
(
    (SELECT cartId FROM Carts WHERE userId = (SELECT userId FROM Users WHERE userName = 'taylors')),
    (SELECT gameId FROM Games WHERE gameName = 'Dungeon Keepers' AND publisherId = (SELECT publisherId FROM Publishers WHERE publisherName = 'Ironclad Interactive'))
),
(
    (SELECT cartId FROM Carts WHERE userId = (SELECT userId FROM Users WHERE userName = 'jordanb')),
    (SELECT gameId FROM Games WHERE gameName = 'Shadow Realms' AND publisherId = (SELECT publisherId FROM Publishers WHERE publisherName = 'Pixel Forge Studios'))
),
((SELECT cartId FROM Carts WHERE userId = (SELECT userId FROM Users WHERE userName = 'alexj')), (SELECT gameId FROM Games WHERE gameName = 'Silent Orbit' AND publisherId = (SELECT publisherId FROM Publishers WHERE publisherName = 'Moonlight Games'))),
((SELECT cartId FROM Carts WHERE userId = (SELECT userId FROM Users WHERE userName = 'taylors')), (SELECT gameId FROM Games WHERE gameName = 'Silent Orbit' AND publisherId = (SELECT publisherId FROM Publishers WHERE publisherName = 'Moonlight Games'))),
((SELECT cartId FROM Carts WHERE userId = (SELECT userId FROM Users WHERE userName = 'jordanb')), (SELECT gameId FROM Games WHERE gameName = 'Ember Coast' AND publisherId = (SELECT publisherId FROM Publishers WHERE publisherName = 'Pixel Forge Studios')));

-- COMMIT
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
