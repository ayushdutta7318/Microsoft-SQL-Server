/*
1. we have a databse admin who takes care of DB. Now many dept. write query to DB for making reports, this might create a mess.
2. So, Data engineer writes query to the DB and then transforms and finally loads it in Data warehouse.
3. Finally, Data analyst writes queries to data warehouse and then prepares a visual using power bi or tableau.
DATA WAREHOUSE:
A special database that collects and integrates data from different sources to enable analytics and support decision-making.

Challenges in above system: redundancy, perfoirmance issues, complexity, hard to maintain, DB stress, security.
Solutions: Subquery, CTE, views, temp tables

Types Of Storage in a Database Server:
1. Disk Storage: Where all data is stored. long term memory. low read and write speed. Disk has 3 storages: User, Catalog and Temp
2. Cache memory: where small amount of data is temporarily stored. fastest memory.
3. SYSTEM CATALOG: Database's internal storage for its own information. 
A blueprint that keeps track of everything about the database itself, not the user data. (Meta Data)
*/

--meta data of tables in a database
USE SalesDB;
SELECT
*
FROM INFORMATION_SCHEMA.COLUMNS;

/*
If we send Query from Client PC.  it first goes to server Cache, if not found,
goes to server user storage in disk, finds it and then sends it back to client
*/