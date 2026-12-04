""" CS340 Project DB Connector
-- Name: Jacob Gervais
--       Nicholas Gervais
--
-- CUD implemented for Users, Games, Genres and all intersection tables
--
-- Citation for the following code:
-- Original project code; stored procedure migration and additional CUD assisted by ChatGPT.
"""

import mysql.connector

class BaseQueries(object):
    """
    Base class for all query classes.

    Stores the database cursor and optional connection object
    and provides a shared commit method.
    """

    def __init__(self, cursor, connection=None):
        self.cursor = cursor
        self.connection = connection

    def _commit(self):
        """Commit if a connection object was provided."""
        if self.connection is not None:
            self.connection.commit()

    def _fetchProcedure(self, sql, params):
        """Execute a read procedure and consume all result sets."""
        cursor = self.cursor
        cursor.execute(sql, params)
        results = cursor.fetchall()
        while cursor.nextset():
            if cursor.with_rows:
                cursor.fetchall()
        return results

    def _executeProcedure(self, sql, params):
        """Execute a CUD procedure, commit, and return affected rows."""
        cursor = self.cursor
        try:
            cursor.execute(sql, params)
            rowcount = cursor.rowcount
            while cursor.nextset():
                if cursor.with_rows:
                    cursor.fetchall()
            self._commit()
            return rowcount
        except mysql.connector.Error as err:
            if self.connection is not None:
                self.connection.rollback()
            if err.errno in (1062, 1451, 1452):
                return str(err)
            raise

    def resetDatabase(self):
        cursor = self.cursor
        cursor.execute("call sp_reset_database();")
        results = cursor.rowcount
        while cursor.nextset():
            if cursor.with_rows:
                cursor.fetchall()
        return results

class UsersQueries(BaseQueries):
    """
    Python application which executes SQL queries on the Users table in cs340_project_schema.
    """

    def getAllUsers(self, mode = "id"):
        """
        Displays all Users records.

        Parameters:
            mode (str): Determines the column used for sorting results.
                "fName" - Sort by firstName, then lastName.
                "lName" - Sort by lastName, then firstName.
                Any other value (default "id") - Sort by userId.

        Returns:
            list: All rows from the Users table ordered according
            to the selected mode.
        """
        return self._fetchProcedure("CALL sp_get_all_users(%s);", (mode,))

    def addUser(self, firstName, lastName, userName, email, billingAddress, city, country):
        """Add a Users record."""
        return self._executeProcedure("CALL sp_add_user(%s, %s, %s, %s, %s, %s, %s);", (firstName, lastName, userName, email, billingAddress, city, country))

    def updateUser(self, uid, firstName=None, lastName=None, userName=None, email=None, billingAddress=None, city=None, country=None):
        """Update a Users record."""
        return self._executeProcedure("CALL sp_update_user(%s, %s, %s, %s, %s, %s, %s, %s);", (uid, firstName, lastName, userName, email, billingAddress, city, country))

    def deleteUser(self, uid):
        """Delete a Users record."""
        return self._executeProcedure("CALL sp_delete_user(%s);", (uid,))



class CartsQueries(BaseQueries):
    """
    Python application which executes SQL queries on the CartsQueries table in cs340_project_schema.
    """

    def getAllCarts(self, mode = "cid"):
        """
        Displays all Carts records.

        Parameters:
            mode (str): Determines the column used for sorting results.
                "uid" - Sort by userId.
                Any other value (default "cid") - Sort by cartId.

        Returns:
            list: All rows from the Carts table ordered according
            to the selected mode.
        """
        return self._fetchProcedure("CALL sp_get_all_carts(%s);", (mode,))

class CartGamesQueries(BaseQueries):
    """
    Python application which executes SQL queries on the CartGamesQueries table in cs340_project_schema.
    """

    def getAllCartGames(self, mode = "cgid"):
        """
        Displays all CartGames records.

        Parameters:
            mode (str): Determines the column used for sorting results.
                "cid" - Sort by cartId.
                "gid" - Sort by gameId.
                Any other value (default "cgid") - Sort by cartGameId.

        Returns:
            list: All rows from the CartGames table ordered according
            to the selected mode.
        """
        return self._fetchProcedure("CALL sp_get_all_cart_games(%s);", (mode,))

    def addCartGame(self, cid, gid):
        """Add a CartGames record."""
        return self._executeProcedure("CALL sp_add_cart_game(%s, %s);", (cid, gid))

    def updateCartGame(self, cgid, gid):
        """Update a CartGames record."""
        return self._executeProcedure("CALL sp_update_cart_game(%s, %s);", (cgid, gid))

    def deleteCartGame(self, cgid):
        """Delete a CartGames record."""
        return self._executeProcedure("CALL sp_delete_cart_game(%s);", (cgid,))



class GamesQueries(BaseQueries):
    """
    Python application which executes SQL queries on the GamesQueries table in cs340_project_schema.
    """

    def getAllGames(self, mode = "gid"):
        """
        Displays all Games records.

        Parameters:
            mode (str): Determines the column used for sorting results.
                "pid" - Sort by publisherId.
                "gName" - Sort by gameName.
                Any other value (default "gid") - Sort by gameId.

        Returns:
            list: All rows from the Games table ordered according
            to the selected mode.
        """
        return self._fetchProcedure("CALL sp_get_all_games(%s);", (mode,))

    def addGame(self, pid, gameName, price, releaseDate=None):
        """Add a Games record."""
        return self._executeProcedure("CALL sp_add_game(%s, %s, %s, %s);", (pid, gameName, price, releaseDate))

    def updateGame(self, gid, pid=None, gameName=None, price=None, releaseDate=None):
        """Update a Games record."""
        return self._executeProcedure("CALL sp_update_game(%s, %s, %s, %s, %s);", (gid, pid, gameName, price, releaseDate))

    def deleteGame(self, gid):
        """Delete a Games record."""
        return self._executeProcedure("CALL sp_delete_game(%s);", (gid,))



class OrdersQueries(BaseQueries):
    """
    Python application which executes SQL queries on the OrdersQueries table in cs340_project_schema.
    """

    def getAllOrders(self, mode = "oid"):
        """
        Displays all Orders records.

        Parameters:
            mode (str): Determines the column used for sorting results.
                "uid" - Sort by userId.
                "date" - Sort by orderDate.
                Any other value (default "oid") - Sort by orderId.

        Returns:
            list: All rows from the Orders table ordered according
            to the selected mode.
        """
        return self._fetchProcedure("CALL sp_get_all_orders(%s);", (mode,))

class OrderGamesQueries(BaseQueries):
    """
    Python application which executes SQL queries on the OrderGamesQueries table in cs340_project_schema.

    This is our intersection with CRUD implemented.
    """

    def getAllOrderGames(self, mode = "ogid"):
        """
        Displays all OrderGames records.

        Parameters:
            mode (str): Determines the column used for sorting results.
                "oid" - Sort by orderId.
                "gid" - Sort by gameId.
                Any other value (default "ogid") - Sort by orderGameId.

        Returns:
            list: All rows from the OrderGames table ordered according
            to the selected mode.
        """
        return self._fetchProcedure("CALL sp_get_all_order_games(%s);", (mode,))

    def addOrderGame(self, oid=None, gid=None, sPrice=None):
        """Insert order-game pair into OrderGames."""
        cursor = self.cursor
        sql = """
            call sp_add_order_game(%s, %s, %s);
            """
        try:
            cursor.execute(sql, (oid, gid, sPrice))
            rowcount = cursor.rowcount
            while cursor.nextset():
                if cursor.with_rows:
                    cursor.fetchall()
            self._commit()
            return rowcount

        except mysql.connector.Error as err:
            if err.errno == 1062:
                return str(err)
            raise

    def updateOrderGame(self, ogid=None, gid=None, sPrice=None):
        """
        Update the OrderGames entry for a given orderGameId.
        """
        cursor = self.cursor
        sql = """
            call sp_update_order_game(%s, %s, %s);
            """
        cursor.execute(sql, (ogid, gid, sPrice))
        rowcount = cursor.rowcount
        while cursor.nextset():
            if cursor.with_rows:
                cursor.fetchall()
        self._commit()
        return rowcount

    def deleteOrderGame(self, ogid=None):
        """Delete one order-game relationship."""
        cursor = self.cursor
        sql = """
            call sp_delete_order_game(%s);
            """
        cursor.execute(sql, (ogid,))
        rowcount = cursor.rowcount
        while cursor.nextset():
            if cursor.with_rows:
                cursor.fetchall()
        self._commit()
        return rowcount

class PublishersQueries(BaseQueries):
    """
    Python application which executes SQL queries on the PublishersQueries table in cs340_project_schema.
    """

    def getAllPublishers(self, mode = "pid"):
        """
        Displays all Publishers records.

        Parameters:
            mode (str): Determines the column used for sorting results.
                "pName" - Sort by publisherName.
                Any other value (default "pid") - Sort by publisherId.

        Returns:
            list: All rows from the Publishers table ordered according
            to the selected mode.
        """
        return self._fetchProcedure("CALL sp_get_all_publishers(%s);", (mode,))

class GameGenresQueries(BaseQueries):
    """
    Python application which executes SQL queries on the GameGenresQueries table in cs340_project_schema.
    """

    def getAllGameGenres(self, mode = "ggid"):
        """
        Displays all GameGenres records.

        Parameters:
            mode (str): Determines the column used for sorting results.
                "gameId" - Sort by gameId.
                "genreId" - Sort by genreId.
                Any other value (default "ggid") - Sort by gameGenreId.

        Returns:
            list: All rows from the GameGenres table ordered according
            to the selected mode.
        """
        return self._fetchProcedure("CALL sp_get_all_game_genres(%s);", (mode,))

    def addGameGenre(self, gid, genreId):
        """Add a GameGenres record."""
        return self._executeProcedure("CALL sp_add_game_genre(%s, %s);", (gid, genreId))

    def updateGameGenre(self, ggid, genreId):
        """Update a GameGenres record."""
        return self._executeProcedure("CALL sp_update_game_genre(%s, %s);", (ggid, genreId))

    def deleteGameGenre(self, ggid):
        """Delete a GameGenres record."""
        return self._executeProcedure("CALL sp_delete_game_genre(%s);", (ggid,))



class GenresQueries(BaseQueries):
    """
    Python application which executes SQL queries on the GenresQueries table in cs340_project_schema.
    """

    def getAllGenres(self, mode = "gid"):
        """
        Displays all Genres records.

        Parameters:
            mode (str): Determines the column used for sorting results.
                "gName" - Sort by genreName.
                Any other value (default "gid") - Sort by genreId.

        Returns:
            list: All rows from the Genres table ordered according
            to the selected mode.
        """
        return self._fetchProcedure("CALL sp_get_all_genres(%s);", (mode,))

    def addGenre(self, genreName, description=None):
        """Add a Genres record."""
        return self._executeProcedure("CALL sp_add_genre(%s, %s);", (genreName, description))

    def updateGenre(self, gid, genreName=None, description=None):
        """Update a Genres record."""
        return self._executeProcedure("CALL sp_update_genre(%s, %s, %s);", (gid, genreName, description))

    def deleteGenre(self, gid):
        """Delete a Genres record."""
        return self._executeProcedure("CALL sp_delete_genre(%s);", (gid,))


