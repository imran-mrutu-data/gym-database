Gym Membership Database

A small end-to-end data project: a messy, flat gym spreadsheet is cleaned in Excel and Python, split into a proper relational design (ERD), and loaded into MySQL where it can be queried with SQL.

Business case

A gym needs to know who its members are, which membership plan each member is on, which trainer runs which class, who has paid, and who actually attends. At the moment all of this sits in one large spreadsheet where member, plan, trainer and class details are repeated on every row. That causes data redundancy, inconsistent spelling and formats, missing values and a high risk of errors.

This project restructures that data into a clean relational database that removes the redundancy and can be queried reliably.

Database design

ERD

Relationship	Type
Membership Plan to Member	One to many
Member to Payment	One to many
Trainer to Class	One to many
Member to Attendance	One to many
Class to Attendance	One to many
Member and Class	Many to many, resolved through Attendance

Every foreign key sits on the "many" side. Attendance is the junction table between Member and Class.

Files in this repo
File	What it is
Gym relationship.drawio	ERD, editable in draw.io
gym_erd.png	ERD as a picture
gym_messy.xlsx	The original messy flat file
gym_cleaned.xlsx	The workbook after cleaning in Excel, one sheet per table
gym_cleaning.ipynb	Python (pandas) notebook that finishes the cleaning and builds the SQL
gym_schema.sql	CREATE TABLE statements for the six tables
gym_inserts_from_cleaned.sql	INSERT statements with the cleaned data
gym_queries.sql	SQL queries
What I did
Designed the ERD with six entities: Member, Membership Plan, Trainer, Class, Payment and Attendance.
Cleaned the data in Excel and split the flat sheet into one sheet per table.
Finished the cleaning in Python with pandas: fixed the dates, removed hidden duplicates and swapped names for ID numbers (the foreign keys).
Built the database in MySQL and loaded the data.
Wrote SQL queries on the cleaned data.
Problems found in the raw data
Names in mixed capitals and with extra spaces
Phone numbers written in three different styles (07..., 07x xxx xxxx, +27...)
Attendance status written several ways (attended, ATTENDED, att., abs.)
Four different date formats, some stored as text
Blank cells in email, phone, status and payment method
15 exact duplicate rows
Payment amounts entered ten times too high
Member, plan, trainer and class details repeated on every row
Cleaning decisions
Names: trimmed and set to Proper Case (PROPER and TRIM in Excel).
Phones: spaces removed and +27 changed to 0, giving one 10 digit format.
Status: made consistent, only attended or absent.
Payment method: blanks filled with Unknown.
Attendance rows with an unknown status: deleted, because there is no way to tell whether the member came.
Payment amounts: values ten times too high were corrected to the plan price (3000 became 300, 6000 became 600).
Members: one row per member, keeping the row with complete contact details.
Dates: all four formats parsed in pandas with an explicit format for each, so day and month never get swapped. Excel's date formatting could not be trusted because most dates were stored as text.
Join date: each member's earliest payment date.
Hidden duplicates: after the dates were standardised, 5 payments and 1 attendance record turned out to be duplicates and were removed.
Final tables
Table	Rows
MembershipPlan	3
Trainer	4
Member	23
Class	4
Payment	293
Attendance	287
How to run it

In the browser (no install):

Open DB Fiddle and choose MySQL 8.
Paste gym_schema.sql into the Schema box.
Paste the contents of gym_inserts_from_cleaned.sql underneath it.
Paste your queries from gym_queries.sql into the Query box and click Run.

Python notebook:

pip install pandas openpyxl

Open gym_cleaning.ipynb, change the FOLDER path at the top to the folder on your computer, and run all cells. It reads gym_cleaned.xlsx and writes gym_inserts_from_cleaned.sql.

What's next
More SQL practice: busiest class, members who have not paid this month, trainer with the most members
Install MySQL Workbench and add a view-only user to practise database security
Add charts of the findings
Tools

Excel, Python (pandas), MySQL, DB Fiddle, draw.io, GitHub
