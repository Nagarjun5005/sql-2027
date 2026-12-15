/*
===============================================================================
SQL FUNCTIONS - STRING FUNCTIONS
Hands-on Notes for SQL Server (SSMS) with PostgreSQL equivalents
===============================================================================

TABLE USED FOR PRACTICE
-----------------------
These notes assume that a table named dbo.customers (SQL Server) / customers
(PostgreSQL) already exists with at least these columns:

    customer_id
    first_name
    country
    score

Sample data discussed:

    customer_id | first_name | country | score
    -------------+------------+---------+------
    1            | Maria      | Germany | 350
    2            | John       | USA     | 900
    3            | Georg      | UK      | 750
    4            | Martin     | Germany | 500
    5            | Peter      | USA     | 0

IMPORTANT:
- Run the SQL Server examples in SQL Server Management Studio (SSMS).
- PostgreSQL examples are provided as alternatives; run them in PostgreSQL.
- The table and column names must match your actual database.
- SQL Server examples use dbo.customers. If your table is in another schema,
  replace dbo with the correct schema.
- These functions return calculated values in query results. They do not
  permanently modify the table unless used in an UPDATE statement.

===============================================================================
1. WHAT ARE SQL FUNCTIONS?
===============================================================================

A SQL function is a built-in or user-created operation that accepts input,
performs a task, and returns a result.

Examples:
    UPPER(first_name)       -- converts text to uppercase
    LEN(first_name)         -- returns string length in SQL Server
    CONCAT(first_name, ...) -- joins strings
    SUM(score)              -- adds values across rows

BROAD CLASSIFICATION
--------------------

A. Single-row functions (also called scalar functions in many contexts)
   - Work with values from an individual row.
   - Return a result for each row processed.
   - Examples: UPPER(), LOWER(), LEN(), LEFT(), ROUND(), YEAR().

B. Multi-row functions (commonly called aggregate functions)
   - Process values across multiple rows.
   - Return one result for the entire input set or one result per group.
   - Examples: COUNT(), SUM(), AVG(), MIN(), MAX().

This file focuses on STRING FUNCTIONS, which are single-row/scalar functions.

STRING FUNCTION CATEGORIES
--------------------------
1. Manipulation:
   CONCAT(), UPPER(), LOWER(), TRIM(), LTRIM(), RTRIM(), REPLACE()

2. Calculation:
   LEN() in SQL Server / LENGTH() in PostgreSQL

3. Extraction and searching:
   LEFT(), RIGHT(), SUBSTRING(), CHARINDEX() / POSITION()

INTERVIEW PRIORITY SCALE
------------------------
5/5 = Very important; commonly used or tested.
4/5 = Important; useful in interviews and practical queries.
3/5 = Moderate.
2/5 = Occasional.
1/5 = Lower priority.

The ratings are study priorities, not measured interview-frequency statistics.


===============================================================================
2. CONCAT() - JOIN STRINGS
===============================================================================

Interview priority: 5/5

PURPOSE
-------
Combines two or more values into one string.

SYNTAX
------
SQL Server and PostgreSQL:

    CONCAT(value1, value2, ...)

SQL SERVER EXAMPLE
------------------
SELECT
    first_name,
    country,
    CONCAT(first_name, ' belongs to ', country) AS customer_details
FROM dbo.customers;

Expected result:

    Maria belongs to Germany
    John belongs to USA
    Georg belongs to UK
    Martin belongs to Germany
    Peter belongs to USA

CONCAT WITH MULTIPLE COLUMNS AND A NUMBER
-----------------------------------------
CONCAT() can combine text and numeric values:

SELECT
    CONCAT('Customer: ', first_name,
           ', Country: ', country,
           ', Score: ', score) AS customer_information
FROM dbo.customers;

POSTGRESQL
----------
The same CONCAT() syntax works in PostgreSQL:

SELECT
    CONCAT(first_name, ' belongs to ', country) AS customer_details
FROM customers;

IMPORTANT NOTES
---------------
- CONCAT() returns a combined string.
- In SQL Server and PostgreSQL, CONCAT() treats NULL arguments as empty strings.
- CONCAT() does not update the stored values; it creates a result in the query.
- SQL Server also supports the + operator for string concatenation, but NULL
  behaviour can depend on settings. CONCAT() is often clearer and safer.


===============================================================================
3. UPPER() AND LOWER() - CHANGE LETTER CASE
===============================================================================

Interview priority: 4/5

UPPER()
-------
Converts alphabetic characters to uppercase.

Syntax:

    UPPER(string)

SQL Server:

SELECT
    first_name,
    UPPER(first_name) AS uppercase_name
FROM dbo.customers;

Example:
    Maria -> MARIA
    John  -> JOHN

LOWER()
-------
Converts alphabetic characters to lowercase.

Syntax:

    LOWER(string)

SQL Server:

SELECT
    first_name,
    LOWER(country) AS lowercase_country
FROM dbo.customers;

Example:
    Germany -> germany
    USA     -> usa

COMBINING UPPER() AND LOWER()
-----------------------------

SELECT
    UPPER(first_name) AS uppercase_name,
    LOWER(country) AS lowercase_country
FROM dbo.customers;

POSTGRESQL
----------
UPPER() and LOWER() use the same basic syntax in PostgreSQL:

SELECT
    UPPER(first_name) AS uppercase_name,
    LOWER(country) AS lowercase_country
FROM customers;

IMPORTANT NOTES
---------------
- UPPER() and LOWER() return transformed values; they do not change the table.
- Case conversion can be affected by collation and locale rules for some
  languages and characters.


===============================================================================
4. TRIM(), LTRIM(), RTRIM() - REMOVE SPACES
===============================================================================

Interview priority: 4/5

PURPOSE
-------
These functions remove unwanted spaces from strings.

TRIM()
------
Removes leading and trailing spaces (both sides).

Syntax:

    TRIM(string)

SQL Server:

SELECT
    first_name,
    TRIM(first_name) AS trimmed_name
FROM dbo.customers;

LTRIM()
-------
Removes leading spaces (spaces at the beginning / left side).

Syntax:

    LTRIM(string)

Example:

SELECT
    LTRIM('   Nagarjun   ') AS left_trimmed;

Result:
    'Nagarjun   '

RTRIM()
-------
Removes trailing spaces (spaces at the end / right side).

Syntax:

    RTRIM(string)

Example:

SELECT
    RTRIM('   Nagarjun   ') AS right_trimmed;

Result:
    '   Nagarjun'

COMBINED EXAMPLE
----------------

SELECT
    first_name AS original_name,
    LTRIM(first_name) AS left_trimmed,
    RTRIM(first_name) AS right_trimmed,
    TRIM(first_name) AS fully_trimmed
FROM dbo.customers;

POSTGRESQL
----------
The basic TRIM(), LTRIM(), and RTRIM() functions are also available:

SELECT
    first_name AS original_name,
    LTRIM(first_name) AS left_trimmed,
    RTRIM(first_name) AS right_trimmed,
    TRIM(first_name) AS fully_trimmed
FROM customers;

TEST WITH VISIBLE SPACES
------------------------

SELECT
    '   Nagarjun   ' AS original_value,
    LTRIM('   Nagarjun   ') AS left_trimmed,
    RTRIM('   Nagarjun   ') AS right_trimmed,
    TRIM('   Nagarjun   ') AS fully_trimmed;

IMPORTANT NOTES
---------------
- The customer names in the sample data may not contain visible leading or
  trailing spaces, so the difference may not appear in the table output.
- TRIM() removes leading and trailing space characters by default.
- SQL Server 2022 and later support additional TRIM options; syntax and
  compatibility can vary by SQL Server version.


===============================================================================
5. REPLACE() - REPLACE PART OF A STRING
===============================================================================

Interview priority: 5/5

PURPOSE
-------
Replaces every occurrence of a specified substring with another substring.

SYNTAX
------
    REPLACE(original_string, string_to_replace, replacement_string)

EXAMPLE 1: REPLACE A COUNTRY
----------------------------

SELECT
    first_name,
    country,
    REPLACE(country, 'Germany', 'India') AS updated_country
FROM dbo.customers;

Only rows containing Germany display India in the calculated result.
The original country column is not changed.

EXAMPLE 2: REPLACE A CHARACTER
------------------------------

SELECT REPLACE('Nagarjun', 'a', 'X') AS result;

Result:
    NXgXrjun

REPLACE() replaces all matching occurrences, not only the first one.

EXAMPLE 3: MULTIPLE REPLACEMENTS USING NESTED REPLACE()
-------------------------------------------------------

Requirement:
    Germany -> India
    USA     -> United States
    UK      -> United Kingdom

SELECT
    first_name,
    country,
    REPLACE(
        REPLACE(
            REPLACE(country, 'Germany', 'India'),
            'USA', 'United States'
        ),
        'UK', 'United Kingdom'
    ) AS updated_country
FROM dbo.customers;

HOW NESTED REPLACE() WORKS
--------------------------
The result of the innermost REPLACE() becomes the input to the next one.

For a Germany row:
    1. Germany -> India
    2. Try to replace USA in India -> no change
    3. Try to replace UK in India -> no change
    Final result: India

POSTGRESQL
----------
The same basic REPLACE() syntax works in PostgreSQL:

SELECT
    first_name,
    country,
    REPLACE(
        REPLACE(
            REPLACE(country, 'Germany', 'India'),
            'USA', 'United States'
        ),
        'UK', 'United Kingdom'
    ) AS updated_country
FROM customers;

IMPORTANT NOTES
---------------
- REPLACE() returns a changed string; it does not update the stored row.
- To permanently update data, an UPDATE statement is required. Do not run an
  UPDATE unless you intend to change the table.
- Matching case sensitivity can depend on SQL Server collation. PostgreSQL
  text matching with REPLACE() is case-sensitive by default.


===============================================================================
6. LEN() IN SQL SERVER vs LENGTH() IN POSTGRESQL
===============================================================================

Interview priority: 5/5

PURPOSE
-------
Returns the length of a string.

SQL SERVER: LEN()
-----------------
Syntax:

    LEN(string)

Example:

SELECT
    first_name,
    LEN(first_name) AS name_length
FROM dbo.customers;

Expected lengths:
    Maria  -> 5
    John   -> 4
    Georg  -> 5
    Martin -> 6
    Peter  -> 5

POSTGRESQL: LENGTH()
--------------------
Syntax:

    LENGTH(string)

Example:

SELECT
    first_name,
    LENGTH(first_name) AS name_length
FROM customers;

IMPORTANT DIFFERENCE: TRAILING SPACES
--------------------------------------
SQL Server LEN() does not count trailing ordinary spaces.
PostgreSQL LENGTH() counts trailing spaces.

SQL Server examples:

SELECT LEN('Nagarjun') AS result;       -- 8
SELECT LEN(' Nagarjun') AS result;      -- 9
SELECT LEN('Nagarjun ') AS result;     -- 8
SELECT LEN(' Nagarjun ') AS result;    -- 9

PostgreSQL examples:

SELECT LENGTH('Nagarjun') AS result;       -- 8
SELECT LENGTH(' Nagarjun') AS result;      -- 9
SELECT LENGTH('Nagarjun ') AS result;     -- 9
SELECT LENGTH(' Nagarjun ') AS result;    -- 10

SQL SERVER: COUNT TRAILING SPACES
---------------------------------
DATALENGTH() returns the number of bytes used to represent an expression.
It is not always the same as a character count, especially with Unicode data
or variable-width encodings.

Example:

SELECT
    LEN('Nagarjun ') AS len_ignoring_trailing_spaces,
    DATALENGTH('Nagarjun ') AS bytes_used;

For an NVARCHAR value, DATALENGTH() counts bytes, not characters.

FILTER USING STRING LENGTH
--------------------------

SQL Server:

SELECT
    first_name,
    LEN(first_name) AS name_length
FROM dbo.customers
WHERE LEN(first_name) > 4;

PostgreSQL:

SELECT
    first_name,
    LENGTH(first_name) AS name_length
FROM customers
WHERE LENGTH(first_name) > 4;

PERFORMANCE NOTE
----------------
Applying a function to a column in a WHERE condition can make it harder for
the database to use a regular index efficiently (often called non-SARGable
when discussing SQL Server). For large tables, consider whether the condition
can be rewritten or supported with an appropriate computed/expression index.


===============================================================================
7. LEFT() AND RIGHT() - EXTRACT FROM THE START OR END
===============================================================================

Interview priority: 4/5

LEFT()
------
Returns a specified number of characters from the beginning (left side).

Syntax:

    LEFT(string, number_of_characters)

Example:

SELECT
    first_name,
    LEFT(first_name, 2) AS first_two
FROM dbo.customers;

Expected:
    Maria  -> Ma
    John   -> Jo
    Georg  -> Ge
    Martin -> Ma
    Peter  -> Pe

RIGHT()
-------
Returns a specified number of characters from the end (right side).

Syntax:

    RIGHT(string, number_of_characters)

Example:

SELECT
    first_name,
    RIGHT(first_name, 2) AS last_two
FROM dbo.customers;

Expected:
    Maria  -> ia
    John   -> hn
    Georg  -> rg
    Martin -> in
    Peter  -> er

COMBINE LEFT() WITH CONCAT()
----------------------------

Requirement:
    Build a customer code using the first two characters of the name and
    the first two characters of the country.

SELECT
    first_name,
    country,
    CONCAT(LEFT(first_name, 2), LEFT(country, 2)) AS customer_code
FROM dbo.customers;

Expected:
    Maria  + Germany -> MaGe
    John   + USA     -> JoUS
    Georg  + UK      -> GeUK
    Martin + Germany -> MaGe
    Peter  + USA     -> PeUS

POSTGRESQL
----------
LEFT() and RIGHT() use the same basic syntax in PostgreSQL:

SELECT
    first_name,
    LEFT(first_name, 2) AS first_two,
    RIGHT(first_name, 2) AS last_two
FROM customers;

IMPORTANT NOTES
---------------
- LEFT() extracts from the start.
- RIGHT() extracts from the end.
- The second argument is the number of characters to return.


===============================================================================
8. SUBSTRING() - EXTRACT FROM A SPECIFIC POSITION
===============================================================================

Interview priority: 5/5

PURPOSE
-------
Extracts part of a string using a starting position and a requested length.

SQL SERVER SYNTAX
-----------------
    SUBSTRING(expression, start, length)

Parameters:
    expression = original string
    start      = starting position (1-based)
    length     = number of characters to extract

EXAMPLE 1
---------

SELECT SUBSTRING('Nagarjun', 1, 4) AS result;

Result:
    Naga

Position map:

    Character: N a g a r j u n
    Position:  1 2 3 4 5 6 7 8

EXAMPLE 2: USING THE CUSTOMERS TABLE
------------------------------------

SELECT
    first_name,
    SUBSTRING(first_name, 2, 3) AS extracted_name
FROM dbo.customers;

Expected:
    Maria  -> ari
    John   -> ohn
    Georg  -> eor
    Martin -> art
    Peter  -> ete

IMPORTANT: LENGTH IS NOT THE END POSITION
-----------------------------------------
    SUBSTRING(first_name, 2, 3)

Means:
    Start at position 2 and extract 3 characters.

It does NOT mean:
    Start at position 2 and stop at position 3.

EXTRACT FROM A POSITION TO THE END
----------------------------------

SELECT
    first_name,
    SUBSTRING(first_name, 2, LEN(first_name)) AS from_second_position
FROM dbo.customers;

This starts at position 2 and requests a length equal to the full string
length. SQL Server returns the available characters through the end.

COMBINING EXTRACTION FUNCTIONS
------------------------------

SELECT
    first_name AS original_name,
    LEFT(first_name, 2) AS first_two,
    SUBSTRING(first_name, 2, 3) AS middle_chars,
    RIGHT(first_name, 2) AS last_two
FROM dbo.customers;

POSTGRESQL
----------
PostgreSQL supports the SQL Server-style form:

    SUBSTRING(string, start, length)

It also supports this form:

    SUBSTRING(string FROM start FOR length)

Example:

SELECT SUBSTRING('Nagarjun' FROM 1 FOR 4) AS result;

PostgreSQL table example:

SELECT
    first_name,
    SUBSTRING(first_name FROM 2 FOR 3) AS extracted_name
FROM customers;

IMPORTANT NOTES
---------------
- Both SQL Server and PostgreSQL use 1-based positions for SUBSTRING().
- PostgreSQL also supports the FROM ... FOR ... syntax.
- If the requested length extends beyond the end of the string, the
  available remaining characters are returned.


===============================================================================
9. CHARINDEX() IN SQL SERVER vs POSITION() IN POSTGRESQL
===============================================================================

Interview priority: 5/5

PURPOSE
-------
Finds the position where a character or substring first appears inside
another string.

SQL SERVER: CHARINDEX()
-----------------------
Syntax:

    CHARINDEX(search_string, original_string [, start_location])

Parameters:
    search_string   = text to find
    original_string = text to search within
    start_location  = optional position from which to begin searching

EXAMPLE 1: FIND A CHARACTER
---------------------------

SELECT CHARINDEX('j', 'Nagarjun') AS character_position;

Result:
    6

EXAMPLE 2: SEARCH IN THE CUSTOMERS TABLE
----------------------------------------

SELECT
    first_name,
    CHARINDEX('a', first_name) AS position_a,
    CHARINDEX('r', first_name) AS position_r
FROM dbo.customers;

Expected:
    Maria  -> a: 2, r: 3
    John   -> a: 0, r: 0
    Georg  -> a: 0, r: 3
    Martin -> a: 2, r: 3
    Peter  -> a: 0, r: 4

IMPORTANT:
- CHARINDEX() returns the position of the first occurrence.
- It returns 0 if the search string is not found.
- Position counting starts at 1.
- Case sensitivity depends on the SQL Server collation.

EXAMPLE 3: FIND A SUBSTRING
---------------------------

SELECT CHARINDEX('SQL', 'Learning SQL Server') AS position;

Result:
    10

EXAMPLE 4: START SEARCHING FROM A PARTICULAR POSITION
------------------------------------------------------

SELECT CHARINDEX('a', 'Nagarjun', 3) AS position;

Result:
    4

The search begins at position 3. The first matching 'a' at or after that
position is at position 4.

POSTGRESQL: POSITION()
----------------------
Syntax:

    POSITION(search_string IN original_string)

Example:

SELECT POSITION('j' IN 'Nagarjun') AS character_position;

Result:
    6

PostgreSQL table example:

SELECT
    first_name,
    POSITION('a' IN first_name) AS position_a,
    POSITION('r' IN first_name) AS position_r
FROM customers;

POSITION() returns 0 when the search string is not found.

POSTGRESQL SEARCH FROM A LATER POSITION
---------------------------------------
POSITION() does not provide the same third start-location argument as
CHARINDEX(). One way to search from a later position is to search a substring
and then adjust the returned position.

Example: find the first 'a' at or after position 3:

SELECT
    CASE
        WHEN POSITION('a' IN SUBSTRING('Nagarjun' FROM 3)) = 0 THEN 0
        ELSE POSITION('a' IN SUBSTRING('Nagarjun' FROM 3)) + 2
    END AS position;

Result:
    4

The +2 adjusts the position within the shortened substring back to the
position in the original string.

IMPORTANT DIFFERENCE
--------------------
    SQL Server:   CHARINDEX('a', first_name)
    PostgreSQL:   POSITION('a' IN first_name)

Both return the first matching position or 0 when no match is found.


===============================================================================
10. USING STRING FUNCTIONS IN DIFFERENT QUERY CLAUSES
===============================================================================

Functions can be used in SELECT, WHERE, and ORDER BY, among other places.

A. IN SELECT
------------

SELECT
    UPPER(first_name) AS uppercase_name
FROM dbo.customers;

B. IN WHERE
-----------

SELECT *
FROM dbo.customers
WHERE LEN(first_name) > 4;

C. IN ORDER BY
--------------

SELECT
    first_name
FROM dbo.customers
ORDER BY UPPER(first_name);

D. COMBINING MULTIPLE FUNCTIONS
-------------------------------

SELECT
    first_name,
    country,
    CONCAT(
        UPPER(LEFT(TRIM(first_name), 2)),
        UPPER(LEFT(TRIM(country), 2))
    ) AS customer_code
FROM dbo.customers;


===============================================================================
11. SQL SERVER vs POSTGRESQL - STRING FUNCTION QUICK REFERENCE
===============================================================================

Requirement                 SQL Server             PostgreSQL
--------------------------  ---------------------  --------------------------
Join strings                CONCAT()               CONCAT()
Uppercase                   UPPER()                UPPER()
Lowercase                   LOWER()                LOWER()
Remove both-side spaces     TRIM()                 TRIM()
Remove leading spaces       LTRIM()                LTRIM()
Remove trailing spaces      RTRIM()                RTRIM()
Replace substring           REPLACE()              REPLACE()
String length               LEN()                  LENGTH()
Extract from left           LEFT()                  LEFT()
Extract from right          RIGHT()                 RIGHT()
Extract substring           SUBSTRING()             SUBSTRING()
Find substring position     CHARINDEX()             POSITION()

IMPORTANT DIFFERENCES:
1. SQL Server uses LEN(); PostgreSQL uses LENGTH().
2. SQL Server LEN() ignores trailing ordinary spaces; PostgreSQL LENGTH() counts
   them.
3. SQL Server uses CHARINDEX(search, expression); PostgreSQL uses
   POSITION(search IN expression).
4. CHARINDEX() has an optional start-location argument; POSITION() does not.
5. Case sensitivity can depend on SQL Server collation; PostgreSQL text matching
   is generally case-sensitive by default.


===============================================================================
12. INTERVIEW REVISION QUESTIONS
===============================================================================

Q1. What is the difference between a single-row function and an aggregate
    function?

Q2. What is the purpose of CONCAT()? How does it handle NULL values?

Q3. What is the difference between UPPER() and LOWER()?

Q4. What is the difference between TRIM(), LTRIM(), and RTRIM()?

Q5. Does REPLACE() replace only the first occurrence or all occurrences?

Q6. What is the difference between LEN() in SQL Server and LENGTH() in
    PostgreSQL?

Q7. Does SQL Server LEN() count trailing spaces?

Q8. What is the difference between LEFT(), RIGHT(), and SUBSTRING()?

Q9. In SUBSTRING(string, 2, 3), what do 2 and 3 represent?

Q10. What is the difference between CHARINDEX() and POSITION()?

Q11. What does CHARINDEX() return if the requested text is not found?

Q12. Can multiple SQL functions be nested in a single expression?

Q13. Can functions be used in a WHERE clause?

Q14. Do string functions permanently modify the original table data?

Q15. Why can applying a function to a filtered column affect index usage?


===============================================================================
13. PRACTICE QUERIES - TRY WITHOUT LOOKING AT THE ANSWERS
===============================================================================

Use the customers table and solve these in SQL Server.

1. Display every customer name in uppercase.

2. Display each customer name and the number of characters in it.

3. Display customers whose name length is greater than 4.

4. Display the first 2 and last 2 characters of each customer name.

5. Extract 3 characters starting from position 2 of each customer name.

6. Find the position of the letter 'a' in each customer name.

7. Find the position of the letter 'r' in each customer name.

8. Replace Germany with India in the displayed country value.

9. Replace Germany, USA, and UK with India, United States, and United Kingdom,
   respectively, using nested REPLACE() calls.

10. Create a customer code using the first 2 characters of first_name and
    country.

11. Display the original name, trimmed name, and trimmed name length.

12. Display a sentence in this format:
        Maria belongs to Germany

13. Display first_name in uppercase and country in lowercase.

14. Find names that contain the letter 'e' using CHARINDEX().

15. Display the first 3 characters of each country.

Remember:
- Use dbo.customers in SQL Server.
- Use customers in PostgreSQL.
- Replace the schema/table name if your database uses a different schema.

===============================================================================
END OF STRING FUNCTIONS NOTES
===============================================================================
*/
