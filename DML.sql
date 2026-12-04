-- These are the Database Manipulation queries for the CS340 Project.
-- Select the project database before executing any procedure calls.
-- Values supplied by the Python application are represented using :placeholder notation.

-- ------------------------------------------
-- Users Table
-- -------------------------------------------

-- get all users ordered by userId
CALL sp_get_all_users('id');

-- get all users ordered by first name
CALL sp_get_all_users('fName');

-- get all users ordered by last name
CALL sp_get_all_users('lName');

-- add User
CALL sp_add_user(:firstName, :lastName, :userName, :email, :billingAddress, :city, :country);

-- update User
CALL sp_update_user(:uid, :firstName, :lastName, :userName, :email, :billingAddress, :city, :country);

-- delete User
CALL sp_delete_user(:uid);


-- ------------------------------------------
-- Carts Table
-- ------------------------------------------

-- get all carts ordered by cartId
CALL sp_get_all_carts('cid');

-- get all carts ordered by userId
CALL sp_get_all_carts('uid');


-- ------------------------------------------
-- CartGames Table
-- ------------------------------------------

-- get all cart games ordered by cartGameId
CALL sp_get_all_cart_games('cgid');

-- get all cart games ordered by cartId
CALL sp_get_all_cart_games('cid');

-- get all cart games ordered by gameId
CALL sp_get_all_cart_games('gid');

-- add CartGame
CALL sp_add_cart_game(:cid, :gid);

-- update CartGame
CALL sp_update_cart_game(:cgid, :gid);

-- delete CartGame
CALL sp_delete_cart_game(:cgid);


-- ------------------------------------------
-- Games Table
-- ------------------------------------------

-- get all games ordered by gameId
CALL sp_get_all_games('gid');

-- get all games ordered by publisherId
CALL sp_get_all_games('pid');

-- get all games ordered by gameName
CALL sp_get_all_games('gName');

-- add Game
CALL sp_add_game(:pid, :gameName, :price, :releaseDate);

-- update Game
CALL sp_update_game(:gid, :pid, :gameName, :price, :releaseDate);

-- delete Game
CALL sp_delete_game(:gid);


-- ------------------------------------------
-- Orders Table
-- ------------------------------------------

-- get all orders ordered by orderId
CALL sp_get_all_orders('oid');

-- get all orders ordered by userId
CALL sp_get_all_orders('uid');

-- get all orders ordered by orderDate
CALL sp_get_all_orders('date');


-- ------------------------------------------
-- Order Games Table
-- ------------------------------------------

-- get all order games ordered by orderGameId
CALL sp_get_all_order_games('ogid');

-- get all order games ordered by orderId
CALL sp_get_all_order_games('oid');

-- get all order games ordered by gameId
CALL sp_get_all_order_games('gid');

-- add a game to an order
CALL sp_add_order_game(:oid, :gid, :sPrice);

-- update an order-game relationship by orderGameId
CALL sp_update_order_game(:ogid, :gid, :sPrice);

-- delete order game by ogid
CALL sp_delete_order_game(:ogid);

-- ------------------------------------------
-- Publishers Table
-- ------------------------------------------

-- get all publishers ordered by publisherId
CALL sp_get_all_publishers('pid');

-- get all publishers ordered by publisherName
CALL sp_get_all_publishers('pName');


-- ------------------------------------------
-- GameGenres Table
-- ------------------------------------------

-- get all game genres ordered by gameGenreId
CALL sp_get_all_game_genres('ggid');

-- get all game genres ordered by gameId
CALL sp_get_all_game_genres('gameId');

-- get all game genres ordered by genreId
CALL sp_get_all_game_genres('genreId');

-- add GameGenre
CALL sp_add_game_genre(:gid, :genreId);

-- update GameGenre
CALL sp_update_game_genre(:ggid, :genreId);

-- delete GameGenre
CALL sp_delete_game_genre(:ggid);


-- ------------------------------------------
-- Genres Table
-- ------------------------------------------

-- get all genres ordered by genreId
CALL sp_get_all_genres('gid');

-- get all genres ordered by genreName
CALL sp_get_all_genres('gName');

-- add Genre
CALL sp_add_genre(:genreName, :description);

-- update Genre
CALL sp_update_genre(:gid, :genreName, :description);

-- delete Genre
CALL sp_delete_genre(:gid);


-- ------------------------------------------
-- Database Reset
-- ------------------------------------------

-- reset the database to its default state
CALL sp_reset_database();