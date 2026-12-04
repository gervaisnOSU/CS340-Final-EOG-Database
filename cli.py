from db_connector import *
import mysql.connector

db = mysql.connector.connect(
    host="YOUR_HOST(e.g localhost)",
    user="YOUR_USERNAME(e.g root)",
    password="YOUR_PASSWORD_HERE",
    database="ENTER DATABASE NAME HERE"
    )

cursor = db.cursor(dictionary=True)

# Reset database to default state
print("\n--- Resetting database to default state ---")
dbClass = BaseQueries(cursor, db)
dbClass.resetDatabase()
print("Database reset successfully.")

usersClass = UsersQueries(cursor, db)
cartsClass = CartsQueries(cursor, db)
cartGamesClass = CartGamesQueries(cursor, db)
gamesClass = GamesQueries(cursor, db)
ordersClass = OrdersQueries(cursor, db)
orderGamesClass = OrderGamesQueries(cursor, db)
publishersClass = PublishersQueries(cursor, db)
gameGenresClass = GameGenresQueries(cursor, db)
genresClass = GenresQueries(cursor, db)

# users
print("\n--- Users (Order By: First Name) ---")
results = usersClass.getAllUsers("fName")
for dictionary in results:
    for (key, value) in dictionary.items():
        if key == "userId":
            print()
        print(f"{key}: {value}")

print("\n--- Users (Order By: Last Name) ---")
results = usersClass.getAllUsers("lName")
for dictionary in results:
    for (key, value) in dictionary.items():
        if key == "userId":
            print()
        print(f"{key}: {value}")

print("\n--- Users (Order By: ID) ---")
results = usersClass.getAllUsers("id")
for dictionary in results:
    for (key, value) in dictionary.items():
        if key == "userId":
            print()
        print(f"{key}: {value}")

# carts
print("\n--- Carts (Order By: User ID) ---")
results = cartsClass.getAllCarts("uid")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "cartId":
            print()
        print(f"{key}: {value}")

print("\n--- Carts (Order By: Cart ID) ---")
results = cartsClass.getAllCarts("cid")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "cartId":
            print()
        print(f"{key}: {value}")


# cartGames
print("\n--- CartGames (Order By: Cart ID) ---")
results = cartGamesClass.getAllCartGames("cid")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "cartGameId":
            print()
        print(f"{key}: {value}")

print("\n--- CartGames (Order By: Game ID) ---")
results = cartGamesClass.getAllCartGames("gid")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "cartGameId":
            print()
        print(f"{key}: {value}")

print("\n--- CartGames (Order By: CartGame ID) ---")
results = cartGamesClass.getAllCartGames("cgid")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "cartGameId":
            print()
        print(f"{key}: {value}")


# games
print("\n--- Games (Order By: Publisher ID) ---")
results = gamesClass.getAllGames("pid")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "gameId":
            print()
        print(f"{key}: {value}")

print("\n--- Games (Order By: Game Name) ---")
results = gamesClass.getAllGames("gName")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "gameId":
            print()
        print(f"{key}: {value}")

print("\n--- Games (Order By: Game ID) ---")
results = gamesClass.getAllGames("gid")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "gameId":
            print()
        print(f"{key}: {value}")


# orders
print("\n--- Orders (Order By: User ID) ---")
results = ordersClass.getAllOrders("uid")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "orderId":
            print()
        print(f"{key}: {value}")

print("\n--- Orders (Order By: Date) ---")
results = ordersClass.getAllOrders("date")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "orderId":
            print()
        print(f"{key}: {value}")

print("\n--- Orders (Order By: Order ID) ---")
results = ordersClass.getAllOrders("oid")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "orderId":
            print()
        print(f"{key}: {value}")


# orderGames
print("\n--- OrderGames (Order By: Order ID) ---")
results = orderGamesClass.getAllOrderGames("oid")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "orderGameId":
            print()
        print(f"{key}: {value}")

print("\n--- OrderGames (Order By: Game ID) ---")
results = orderGamesClass.getAllOrderGames("gid")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "orderGameId":
            print()
        print(f"{key}: {value}")

print("\n--- OrderGames (Order By: OrderGame ID) ---")
results = orderGamesClass.getAllOrderGames("ogid")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "orderGameId":
            print()
        print(f"{key}: {value}")


# CRUD testing
print("\n--- Add OrderGame ---")
print("Rows affected:", orderGamesClass.addOrderGame(1, 2, 29.99))

print("\n--- OrderGames After Insert ---")
results = orderGamesClass.getAllOrderGames("ogid")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "orderGameId":
            print()
        print(f"{key}: {value}")

print("\n--- Update OrderGame ---")
print("Rows affected:", orderGamesClass.updateOrderGame(1, 3, 29.99))

print("\n--- OrderGames After Update ---")
results = orderGamesClass.getAllOrderGames("ogid")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "orderGameId":
            print()
        print(f"{key}: {value}")

print("\n--- Delete OrderGame ---")
print("Rows affected:", orderGamesClass.deleteOrderGame(1))

print("\n--- OrderGames After Delete ---")
results = orderGamesClass.getAllOrderGames("ogid")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "orderGameId":
            print()
        print(f"{key}: {value}")


# publishers
print("\n--- Publishers (Order By: Publisher Name) ---")
results = publishersClass.getAllPublishers("pName")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "publisherId":
            print()
        print(f"{key}: {value}")

print("\n--- Publishers (Order By: Publisher ID) ---")
results = publishersClass.getAllPublishers("pid")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "publisherId":
            print()
        print(f"{key}: {value}")


# gameGenres
print("\n--- GameGenres (Order By: Game ID) ---")
results = gameGenresClass.getAllGameGenres("gameId")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "gameGenreId":
            print()
        print(f"{key}: {value}")

print("\n--- GameGenres (Order By: Genre ID) ---")
results = gameGenresClass.getAllGameGenres("genreId")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "gameGenreId":
            print()
        print(f"{key}: {value}")

print("\n--- GameGenres (Order By: GameGenre ID) ---")
results = gameGenresClass.getAllGameGenres("ggid")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "gameGenreId":
            print()
        print(f"{key}: {value}")


# genres
print("\n--- Genres (Order By: Genre Name) ---")
results = genresClass.getAllGenres("gName")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "genreId":
            print()
        print(f"{key}: {value}")

print("\n--- Genres (Order By: Genre ID) ---")
results = genresClass.getAllGenres("gid")
for dictionary in results:
    for key, value in dictionary.items():
        if key == "genreId":
            print()
        print(f"{key}: {value}")


# Additional CRUD testing
def showRecords(queryClass, method, mode):
    results = getattr(queryClass, method)(mode)
    print("Total rows:", len(results))
    for dictionary in results:
        print()
        for key, value in dictionary.items():
            print(f"{key}: {value}")

print("\n--- Add User ---")
print("Rows affected:", usersClass.addUser('Morgan', 'Lee', 'morganl', 'morgan@example.com', '42 Test St', 'Portland', 'USA'))
print("\n--- Users After Insert ---")
showRecords(usersClass, "getAllUsers", "id")

print("\n--- Update User ---")
print("Rows affected:", usersClass.updateUser(1, city='Portland'))
print("\n--- Users After Update ---")
showRecords(usersClass, "getAllUsers", "id")

print("\n--- Delete User ---")
print("Rows affected:", usersClass.deleteUser(5))
print("\n--- Users After Delete ---")
showRecords(usersClass, "getAllUsers", "id")

print("\n--- Add Game ---")
print("Rows affected:", gamesClass.addGame(1, 'Test Game', 24.99))
print("\n--- Games After Insert ---")
showRecords(gamesClass, "getAllGames", "gid")

print("\n--- Update Game ---")
print("Rows affected:", gamesClass.updateGame(1, price=34.99))
print("\n--- Games After Update ---")
showRecords(gamesClass, "getAllGames", "gid")

print("\n--- Delete Game ---")
print("Rows affected:", gamesClass.deleteGame(6))
print("\n--- Games After Delete ---")
showRecords(gamesClass, "getAllGames", "gid")

print("\n--- Add Genre ---")
print("Rows affected:", genresClass.addGenre('Puzzle'))
print("\n--- Genres After Insert ---")
showRecords(genresClass, "getAllGenres", "gid")

print("\n--- Update Genre ---")
print("Rows affected:", genresClass.updateGenre(1, description='Updated RPG description'))
print("\n--- Genres After Update ---")
showRecords(genresClass, "getAllGenres", "gid")

print("\n--- Delete Genre ---")
print("Rows affected:", genresClass.deleteGenre(5))
print("\n--- Genres After Delete ---")
showRecords(genresClass, "getAllGenres", "gid")

print("\n--- Add CartGame ---")
print("Rows affected:", cartGamesClass.addCartGame(1, 3))
print("\n--- CartGames After Insert ---")
showRecords(cartGamesClass, "getAllCartGames", "cgid")

print("\n--- Update CartGame ---")
print("Rows affected:", cartGamesClass.updateCartGame(1, 1))
print("\n--- CartGames After Update ---")
showRecords(cartGamesClass, "getAllCartGames", "cgid")

print("\n--- Delete CartGame ---")
print("Rows affected:", cartGamesClass.deleteCartGame(7))
print("\n--- CartGames After Delete ---")
showRecords(cartGamesClass, "getAllCartGames", "cgid")

print("\n--- Add GameGenre ---")
print("Rows affected:", gameGenresClass.addGameGenre(1, 2))
print("\n--- GameGenres After Insert ---")
showRecords(gameGenresClass, "getAllGameGenres", "ggid")

print("\n--- Update GameGenre ---")
print("Rows affected:", gameGenresClass.updateGameGenre(1, 3))
print("\n--- GameGenres After Update ---")
showRecords(gameGenresClass, "getAllGameGenres", "ggid")

print("\n--- Delete GameGenre ---")
print("Rows affected:", gameGenresClass.deleteGameGenre(7))
print("\n--- GameGenres After Delete ---")
showRecords(gameGenresClass, "getAllGameGenres", "ggid")

# Reset database to default state after CRUD testing
print("\n--- Resetting database to default state ---")
dbClass.resetDatabase()
print("Database reset successfully.")

print("\n--- OrderGames After Reset ---")
results = orderGamesClass.getAllOrderGames("ogid")
print("Total rows:", len(results))
for dictionary in results:
    for key, value in dictionary.items():
        if key == "orderGameId":
            print()
        print(f"{key}: {value}")
print("\n--- Users After Reset ---")
showRecords(usersClass, "getAllUsers", "id")

print("\n--- Games After Reset ---")
showRecords(gamesClass, "getAllGames", "gid")

print("\n--- Genres After Reset ---")
showRecords(genresClass, "getAllGenres", "gid")

print("\n--- CartGames After Reset ---")
showRecords(cartGamesClass, "getAllCartGames", "cgid")

print("\n--- GameGenres After Reset ---")
showRecords(gameGenresClass, "getAllGameGenres", "ggid")
