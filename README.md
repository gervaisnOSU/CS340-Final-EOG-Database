# **CS340 Project: EOG Online Game Store Database**



## Authors

* Jacob Gervais
* Nicholas Gervais



## Project Description

This project implements a simplified database for the fictitious EOG Online Game Store. The database stores data and metadata about users, shopping carts, games, publishers, genres, and orders.



The project includes a project report, DDL.sql file, DML.sql file, PLSQL.sql file, Python application-tier program, and a simple CLI test program.

## Requirements

You need to have:

* Python 3.11 or greater
* A MySQL Server (Local is easiest)
* MySQL Connector for Python

  * Create a project and add all files from zipped file, then install MySQL connector. This can be done in a python terminal using "pip install mysql-connector-python" while inside your project.

Extract the submitted ZIP file and open a terminal in the project directory. Install the required Python dependency:



pip install -r requirements.txt



Alternatively, install the connector directly:



pip install mysql-connector-python



## Database Setup and Running the App

1. Start SQL server
2. Create a database (if needed) and use it.
E.g. CREATE DATABASE IF NOT EXISTS cs340;
USE cs340;
3. Execute DDL.sql file
E.g. SOURCE sql/DDL.sql
4. With the same database selected, execute the PLSQL.sql file located in ./sql/PLSQL.sql.
E.g. SOURCE sql/PLSQL.sql
5. Assuming everything has worked so far, Go into the cli.py and configure the host, user, password, and database name:
db = mysql.connector.connect(
host="YOUR\_HOST",  # e.g. localhost
user="YOUR\_USERNAME",  # e.g. root
password="YOUR\_PASSWORD\_HERE",
database="ENTER DATABASE NAME HERE"
)
6. With the SQL server running, open a terminal in the project and navigate to the src folder (E.g. cd ./src).
7. Run the cli.py file. In the terminal, type: python cli.py



## Expected Output

The expected terminal output is in docs/CLI\_OUT.txt

You should see that all of the CRUD operations ran successfully.



## Citations

ChatGPT was used to generate anonymous sample data, assist with foreign key subqueries, migrate SQL queries into stored procedures, implement additional CUD operations, troubleshoot issues, and review our code and documentation.



AI-generated suggestions were reviewed and tested by the authors to ensure they aligned with the project requirements and database design.



Additional citations and details about AI usage are included in the project report and relevant source files.

