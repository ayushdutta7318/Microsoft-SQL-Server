/*
Indexing Strategy:

1. Dont use over indexing -> it slows down write performace, bcz index has to be changed everytime we insert, delete, update values

2. Too many indexes confuses the execution plan


Indexing Strategy Phase #1: Initial Phase:

1. What is OLTP?

OLTP (Online Transaction Processing) is a database workload designed to handle large numbers of small, fast transactions.

It primarily focuses on inserting, updating, deleting, and retrieving individual records.

Example: Banking applications, online shopping, and ticket booking.


2. What is OLAP?

OLAP (Online Analytical Processing) is a workload designed to analyze large amounts of data for reporting and decision-making.

It primarily focuses on complex queries, aggregations, and historical analysis.

Example: Sales dashboards, financial reports, and business intelligence.

Note: Other Strategies in image
*/