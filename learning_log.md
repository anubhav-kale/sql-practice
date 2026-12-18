## 26/11/26 2.30 hours

Floating Point numbers are stored in binary format, some of the information is lost as some decimals like 0.1 cannot be represented in binary format. This is done for faster access but it costs in accuracy, so it is recommended to use DECIMAL/NUMERIC for exact decimals.
for eg. SELECT 0.1::double precision + 0.2::double precision AS double_result;
this returns the answer  0.30000000000000004

SELECT 0.1::numeric + 0.2::numeric AS numeric_result;
this returns the answer 0.3

numeric stores exact value while double precision uses floating point math to store values in binary format

Check Column constraint - negative number violates the constraint for price_per_litre column 
ERROR:  new row for relation "fuel_types" violates check constraint "fuel_types_price_per_litre_check"

Foreign key constaint - nozzle refers to tank number that doesn't exists which is not allowed as this might lead to false data
ERROR:  insert or update on table "nozzles" violates foreign key constraint "nozzles_tank_id_fkey"

Unique Column Contraint - name must be unique for fuel types as duplicate fuel types should not exist
ERROR:  duplicate key value violates unique constraint "fuel_types_name_key"

Delete Foreign key Constraint - Deleting a row in tanks should not be allowed as another table is dependent on this table, as columns in the nozzles table have it stored and reference to it. If it was deleted it will create inconsistency
ERROR:  update or delete on table "tanks" violates foreign key constraint "nozzles_tank_id_fkey" on table "nozzles"

Normalization: Organizing tables and columns in relational database to reduce data redundancy and prevent insertion, deletion, and update anomolies.

### Core Normal Forms
1NF (First Normal Form) - Every row must have atomic values and should be uniquely identifiable.
Eliminates multi-valued cells and repeating columns (e.g., Phone1, Phone2).

2NF (Second Normal Form) - 1NF and every non-key attribute depends on the primary key, no partial dependency.
Removes duplication when there is composite primary key.

3NF (Third Normal Form)	- 2NF and every non-key attribute depends only on the primary ke, no transitive dependency.	
Prevents update anomalies.
for eg. having fuel type and tank in one table, a non primary key will be dependent on another non primary key for ex, tank id -> tank capacity which will be non primary key 
BCNF (Boyce–Codd Normal Form) - 3NF and for every functional dependency X -> Y, X must be a superkey.
Fixes edge cases in 3NF involving overlapping candidate keys.

### Notes:

Surrogate keys are system-generated identifiers (like auto-incrementing IDs or UUIDs) with no actual business meaning
Natural keys come from real-world attributes (like an email or passport number) that uniquely identify a row. 
for eg. the id column is surrogate key and the name is the natural key, we link to surrogate key as any changes do not need to be transfered to child they use less space and have faster querying speed

Referential Integrity is rule for foreign keys such that it prevents orpaned record and ensures data integrity, and that primary key must be existing before data is entered.

Using a surrogate key as the primary key keeps foreign keys small and stable, so updates to business attributes don't ripple across child tables.We can still add UNIQUE constraint on a natural key to stop duplicates without making it the foreign key target

## 27/11/26 1.30 hours

CTE - Common table expression, Postgres reads the query in this sequence
from & join > where > group by > having > select > distinct > order by > limit & offset hence select aliases don't work in where clause

We use CTE for easy query formating and reading, but also so that we can create complex queries easier. It enables us to have reference temporary values in queries with their names in clauses such as WHERE and HAVING

# 30/11/26 1 hours

If you are using group by on primary key we dont need to mention other columns that are being used in that query in the group by clause as it identifies all rows uniquely for its table so all other coulmns have only one value per group.

# 1/12/26 2 hours

How does the database stop a nozzle from having two readings in the same shift?
- The database can stop nozzle from having 2 readings in the same shift by adding a composite unique constraint or a composite primary key.

How does it stop closing < opening?
- It stops closing < opening by having a check constraint

How does it stop the same shift (date + morning/night) being created twice?
- It stops same shift being created by having a composite unique constraint on both the columnn

Prices change. How will you know the price for last Tuesday's sales? Propose a design.
- I will use a price ledger snapshot that will store the price of fuel at that time as a snapshot into each shift reading record

Only use DEFAULT if its correct in every case and hence truely the default, dont use it to be efficient

If the pump crosses midnight the date will be of the day shift was started

The shift's opening reading should be equal to last shift's closing reading - this will be implemented in the app 

# 2/12/26 1 hour

Check constraint only works on row level insertion, it can only check the columns of the current row being inserted 

Manager assigns nozzle at the start of the day and the nozzles dont usually change every DSM has their assigned nozzles these change only when someone is on leave, which is infrequent.

Nozzle right now cannot change hand mid-shift but this should be added.

# 3/12/26 2 hour

Only one DSM can be assigned to a nozzle per shift and one reading per nozzle for a shift.

One DSM per nozzle per shift- 2 DSM on same shift - fails
A DSM can have several nozzles should be allowed - correct
The same DSM on the same nozzle on different days must be allowed - correct
Only one reading per assignment - correct
Closing reading must be greater than opening reading - correct

# 4/12/26 1.30 hour

Identity columns are columns in PostreSQL which store serial numbers, these are paired with GENERATED ALWAYS AS so these assign automatic unique sequential numbers for the rows using a internal counter whereas typing IDs manually leaves the tracking, concurrency, collision prevention up to the user. 

Serial wasn't an actual data type, it was a macro ran by PostgreSQL and often caused permission denied for sequence errors.

# 17/12/26 2 hour 

JOIN keeps only the rows that have data existing for both the tables for ON condition while LEFT JOIN creates null value wherever there is no data for the ON condition

# 18/12/26

Searching/Querying by name is acceptable for testing purposes, but if there are multiple entries with same name or duplicate entries, then it will cause issue with multiple entries and real world data 