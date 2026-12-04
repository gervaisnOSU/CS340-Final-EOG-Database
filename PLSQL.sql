-- PLSQL for database reset, read and CUD operations
-- Citation:
-- ChatGPT was used to assist with the Step 5 project enhancement.
-- Summary of prompts:
-- Additional sample data assisted by ChatGPT: expand relationship coverage while preserving original rows.
-- 1. Migrate existing SELECT queries from the Python application
--    tier into MySQL stored procedures.
-- 2. Separate stored procedures from the DDL file.
-- 3. Assist with additional CREATE, UPDATE, and DELETE procedures
--    for Users, Games, Genres, CartGames, and GameGenres.
-- ------------------------------------------
-- Database Reset
-- ------------------------------------------

DROP procedure if exists sp_reset_database;

DELIMITER //

create procedure sp_reset_database()
begin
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
end //

DELIMITER ;

-- ------------------------------------------
-- CUD Operations
-- -------------------------------------------


-- add a game to an order (M-to-M relationship addition)
DROP procedure if exists sp_add_order_game;

DELIMITER //

create procedure sp_add_order_game(in oid int, in gid int, in sPrice decimal(6,2))
begin
    INSERT INTO OrderGames (orderId, gameId, salePrice)
    VALUES (oid, gid, sPrice);
end //

DELIMITER ;

-- update an order-game relationship based on orderGameId
DROP procedure if exists sp_update_order_game;

DELIMITER //

create procedure sp_update_order_game(in ogid int, in gid int, in sPrice decimal(6,2))
begin
    UPDATE OrderGames
    SET gameId=gid,
        salePrice=sPrice
    WHERE orderGameId=ogid;
end //

DELIMITER ;

-- delete an order-game relationship (M-to-M relationship deletion)
DROP procedure if exists sp_delete_order_game;

DELIMITER //

create procedure sp_delete_order_game(in ogid int)
begin
    DELETE FROM OrderGames
    WHERE orderGameId=ogid;

end //

DELIMITER ;

-- Additional CUD operations (assisted by ChatGPT)

-- Add User
DROP PROCEDURE IF EXISTS sp_add_user;

DELIMITER //

CREATE PROCEDURE sp_add_user(IN p_firstName VARCHAR(100), IN p_lastName VARCHAR(100), IN p_userName VARCHAR(100), IN p_email VARCHAR(100), IN p_billingAddress VARCHAR(100), IN p_city VARCHAR(100), IN p_country VARCHAR(100))
BEGIN
    INSERT INTO Users (firstName, lastName, userName, email, billingAddress, city, country)
    VALUES (p_firstName, p_lastName, p_userName, p_email, p_billingAddress, p_city, p_country);
END //

DELIMITER ;

-- Update User
DROP PROCEDURE IF EXISTS sp_update_user;

DELIMITER //

CREATE PROCEDURE sp_update_user(IN p_uid INT, IN p_firstName VARCHAR(100), IN p_lastName VARCHAR(100), IN p_userName VARCHAR(100), IN p_email VARCHAR(100), IN p_billingAddress VARCHAR(100), IN p_city VARCHAR(100), IN p_country VARCHAR(100))
BEGIN
    UPDATE Users
    SET firstName=COALESCE(p_firstName, firstName),
        lastName=COALESCE(p_lastName, lastName),
        userName=COALESCE(p_userName, userName),
        email=COALESCE(p_email, email),
        billingAddress=COALESCE(p_billingAddress, billingAddress),
        city=COALESCE(p_city, city),
        country=COALESCE(p_country, country)
    WHERE userId=p_uid;
END //

DELIMITER ;

-- Delete User
DROP PROCEDURE IF EXISTS sp_delete_user;

DELIMITER //

CREATE PROCEDURE sp_delete_user(IN p_uid INT)
BEGIN
    DELETE FROM Users
    WHERE userId=p_uid;
END //

DELIMITER ;

-- Add Game
DROP PROCEDURE IF EXISTS sp_add_game;

DELIMITER //

CREATE PROCEDURE sp_add_game(IN p_pid INT, IN p_gameName VARCHAR(100), IN p_price DECIMAL(6,2), IN p_releaseDate DATE)
BEGIN
    INSERT INTO Games (publisherId, gameName, price, releaseDate)
    VALUES (p_pid, p_gameName, p_price, p_releaseDate);
END //

DELIMITER ;

-- Update Game
DROP PROCEDURE IF EXISTS sp_update_game;

DELIMITER //

CREATE PROCEDURE sp_update_game(IN p_gid INT, IN p_pid INT, IN p_gameName VARCHAR(100), IN p_price DECIMAL(6,2), IN p_releaseDate DATE)
BEGIN
    UPDATE Games
    SET publisherId=COALESCE(p_pid, publisherId),
        gameName=COALESCE(p_gameName, gameName),
        price=COALESCE(p_price, price),
        releaseDate=COALESCE(p_releaseDate, releaseDate)
    WHERE gameId=p_gid;
END //

DELIMITER ;

-- Delete Game
DROP PROCEDURE IF EXISTS sp_delete_game;

DELIMITER //

CREATE PROCEDURE sp_delete_game(IN p_gid INT)
BEGIN
    DELETE FROM Games
    WHERE gameId=p_gid;
END //

DELIMITER ;

-- Add Genre
DROP PROCEDURE IF EXISTS sp_add_genre;

DELIMITER //

CREATE PROCEDURE sp_add_genre(IN p_genreName VARCHAR(100), IN p_description VARCHAR(1000))
BEGIN
    INSERT INTO Genres (genreName, description)
    VALUES (p_genreName, p_description);
END //

DELIMITER ;

-- Update Genre
DROP PROCEDURE IF EXISTS sp_update_genre;

DELIMITER //

CREATE PROCEDURE sp_update_genre(IN p_gid INT, IN p_genreName VARCHAR(100), IN p_description VARCHAR(1000))
BEGIN
    UPDATE Genres
    SET genreName=COALESCE(p_genreName, genreName),
        description=COALESCE(p_description, description)
    WHERE genreId=p_gid;
END //

DELIMITER ;

-- Delete Genre
DROP PROCEDURE IF EXISTS sp_delete_genre;

DELIMITER //

CREATE PROCEDURE sp_delete_genre(IN p_gid INT)
BEGIN
    DELETE FROM Genres
    WHERE genreId=p_gid;
END //

DELIMITER ;

-- Add CartGame
DROP PROCEDURE IF EXISTS sp_add_cart_game;

DELIMITER //

CREATE PROCEDURE sp_add_cart_game(IN p_cid INT, IN p_gid INT)
BEGIN
    INSERT INTO CartGames (cartId, gameId)
    VALUES (p_cid, p_gid);
END //

DELIMITER ;

-- Update CartGame
DROP PROCEDURE IF EXISTS sp_update_cart_game;

DELIMITER //

CREATE PROCEDURE sp_update_cart_game(IN p_cgid INT, IN p_gid INT)
BEGIN
    UPDATE CartGames
    SET gameId=p_gid
    WHERE cartGameId=p_cgid;
END //

DELIMITER ;

-- Delete CartGame
DROP PROCEDURE IF EXISTS sp_delete_cart_game;

DELIMITER //

CREATE PROCEDURE sp_delete_cart_game(IN p_cgid INT)
BEGIN
    DELETE FROM CartGames
    WHERE cartGameId=p_cgid;
END //

DELIMITER ;

-- Add GameGenre
DROP PROCEDURE IF EXISTS sp_add_game_genre;

DELIMITER //

CREATE PROCEDURE sp_add_game_genre(IN p_gid INT, IN p_genreId INT)
BEGIN
    INSERT INTO GameGenres (gameId, genreId)
    VALUES (p_gid, p_genreId);
END //

DELIMITER ;

-- Update GameGenre
DROP PROCEDURE IF EXISTS sp_update_game_genre;

DELIMITER //

CREATE PROCEDURE sp_update_game_genre(IN p_ggid INT, IN p_genreId INT)
BEGIN
    UPDATE GameGenres
    SET genreId=p_genreId
    WHERE gameGenreId=p_ggid;
END //

DELIMITER ;

-- Delete GameGenre
DROP PROCEDURE IF EXISTS sp_delete_game_genre;

DELIMITER //

CREATE PROCEDURE sp_delete_game_genre(IN p_ggid INT)
BEGIN
    DELETE FROM GameGenres
    WHERE gameGenreId=p_ggid;
END //

DELIMITER ;

-- ------------------------------------------
-- Read Operations
-- ------------------------------------------
-- Stored procedure migration assisted by ChatGPT.

-- Get all Users
DROP PROCEDURE IF EXISTS sp_get_all_users;

DELIMITER //

CREATE PROCEDURE sp_get_all_users(IN p_mode VARCHAR(20))
BEGIN
    IF BINARY p_mode = 'fName' THEN
        SELECT *
        FROM Users
        ORDER BY firstName, lastName ASC;

    ELSEIF BINARY p_mode = 'lName' THEN
        SELECT *
        FROM Users
        ORDER BY lastName, firstName ASC;

    ELSE
        SELECT *
        FROM Users
        ORDER BY userId ASC;

    END IF;
END //

DELIMITER ;

-- Get all Carts
DROP PROCEDURE IF EXISTS sp_get_all_carts;

DELIMITER //

CREATE PROCEDURE sp_get_all_carts(IN p_mode VARCHAR(20))
BEGIN
    IF BINARY p_mode = 'uid' THEN
        SELECT *
        FROM Carts
        ORDER BY Carts.userId ASC;

    ELSE
        SELECT *
        FROM Carts
        ORDER BY Carts.cartId ASC;

    END IF;
END //

DELIMITER ;

-- Get all CartGames
DROP PROCEDURE IF EXISTS sp_get_all_cart_games;

DELIMITER //

CREATE PROCEDURE sp_get_all_cart_games(IN p_mode VARCHAR(20))
BEGIN
    IF BINARY p_mode = 'cid' THEN
        SELECT *
        FROM CartGames
        ORDER BY CartGames.cartId ASC;

    ELSEIF BINARY p_mode = 'gid' THEN
        SELECT *
        FROM CartGames
        ORDER BY CartGames.gameId ASC;

    ELSE
        SELECT *
        FROM CartGames
        ORDER BY CartGames.cartGameId ASC;

    END IF;
END //

DELIMITER ;

-- Get all Games
DROP PROCEDURE IF EXISTS sp_get_all_games;

DELIMITER //

CREATE PROCEDURE sp_get_all_games(IN p_mode VARCHAR(20))
BEGIN
    IF BINARY p_mode = 'pid' THEN
        SELECT *
        FROM Games
        ORDER BY Games.publisherId ASC;

    ELSEIF BINARY p_mode = 'gName' THEN
        SELECT *
        FROM Games
        ORDER BY Games.gameName ASC;

    ELSE
        SELECT *
        FROM Games
        ORDER BY Games.gameId ASC;

    END IF;
END //

DELIMITER ;

-- Get all Orders
DROP PROCEDURE IF EXISTS sp_get_all_orders;

DELIMITER //

CREATE PROCEDURE sp_get_all_orders(IN p_mode VARCHAR(20))
BEGIN
    IF BINARY p_mode = 'uid' THEN
        SELECT *
        FROM Orders
        ORDER BY Orders.userId ASC;

    ELSEIF BINARY p_mode = 'date' THEN
        SELECT *
        FROM Orders
        ORDER BY Orders.orderDate ASC;

    ELSE
        SELECT *
        FROM Orders
        ORDER BY Orders.orderId ASC;

    END IF;
END //

DELIMITER ;

-- Get all OrderGames
DROP PROCEDURE IF EXISTS sp_get_all_order_games;

DELIMITER //

CREATE PROCEDURE sp_get_all_order_games(IN p_mode VARCHAR(20))
BEGIN
    IF BINARY p_mode = 'oid' THEN
        SELECT *
        FROM OrderGames
        ORDER BY OrderGames.orderId ASC;

    ELSEIF BINARY p_mode = 'gid' THEN
        SELECT *
        FROM OrderGames
        ORDER BY OrderGames.gameId ASC;

    ELSE
        SELECT *
        FROM OrderGames
        ORDER BY OrderGames.orderGameId ASC;

    END IF;
END //

DELIMITER ;

-- Get all Publishers
DROP PROCEDURE IF EXISTS sp_get_all_publishers;

DELIMITER //

CREATE PROCEDURE sp_get_all_publishers(IN p_mode VARCHAR(20))
BEGIN
    IF BINARY p_mode = 'pName' THEN
        SELECT *
        FROM Publishers
        ORDER BY Publishers.publisherName ASC;

    ELSE
        SELECT *
        FROM Publishers
        ORDER BY Publishers.publisherId ASC;

    END IF;
END //

DELIMITER ;

-- Get all GameGenres
DROP PROCEDURE IF EXISTS sp_get_all_game_genres;

DELIMITER //

CREATE PROCEDURE sp_get_all_game_genres(IN p_mode VARCHAR(20))
BEGIN
    IF BINARY p_mode = 'gameId' THEN
        SELECT *
        FROM GameGenres
        ORDER BY GameGenres.gameId ASC;

    ELSEIF BINARY p_mode = 'genreId' THEN
        SELECT *
        FROM GameGenres
        ORDER BY GameGenres.genreId ASC;

    ELSE
        SELECT *
        FROM GameGenres
        ORDER BY GameGenres.gameGenreId ASC;

    END IF;
END //

DELIMITER ;

-- Get all Genres
DROP PROCEDURE IF EXISTS sp_get_all_genres;

DELIMITER //

CREATE PROCEDURE sp_get_all_genres(IN p_mode VARCHAR(20))
BEGIN
    IF BINARY p_mode = 'gName' THEN
        SELECT *
        FROM Genres
        ORDER BY Genres.genreName ASC;

    ELSE
        SELECT *
        FROM Genres
        ORDER BY Genres.genreId ASC;

    END IF;
END //

DELIMITER ;
