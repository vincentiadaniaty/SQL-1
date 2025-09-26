--Table Region

CREATE OR REPLACE TABLE `learningdqlab.live_session.regions` AS
SELECT 1 AS region_id, 'Europe' AS region_name UNION ALL
SELECT 2, 'Americas' UNION ALL
SELECT 3, 'Asia' UNION ALL
SELECT 4, 'Middle East and Africa';

--Table Countries
CREATE OR REPLACE TABLE `learningdqlab.live_session.countries` AS
SELECT 'AR' AS country_id, 'Argentina' AS country_name, 2 AS region_id UNION ALL
SELECT 'AU', 'Australia', 3 UNION ALL
SELECT 'BE', 'Belgium', 1 UNION ALL
SELECT 'BR', 'Brazil', 2 UNION ALL
SELECT 'CA', 'Canada', 2 UNION ALL
SELECT 'CH', 'Switzerland', 1 UNION ALL
SELECT 'CN', 'China', 3 UNION ALL
SELECT 'DE', 'Germany', 1 UNION ALL
SELECT 'DK', 'Denmark', 1 UNION ALL
SELECT 'EG', 'Egypt', 4 UNION ALL
SELECT 'FR', 'France', 1 UNION ALL
SELECT 'HK', 'HongKong', 3 UNION ALL
SELECT 'IL', 'Israel', 4 UNION ALL
SELECT 'IN', 'India', 3 UNION ALL
SELECT 'IT', 'Italy', 1 UNION ALL
SELECT 'JP', 'Japan', 3 UNION ALL
SELECT 'KW', 'Kuwait', 4 UNION ALL
SELECT 'MX', 'Mexico', 2 UNION ALL
SELECT 'NG', 'Nigeria', 4 UNION ALL
SELECT 'NL', 'Netherlands', 1 UNION ALL
SELECT 'SG', 'Singapore', 3 UNION ALL
SELECT 'UK', 'United Kingdom', 1 UNION ALL
SELECT 'US', 'United States of America', 2 UNION ALL
SELECT 'ZM', 'Zambia', 4 UNION ALL
SELECT 'ZW', 'Zimbabwe', 4;

--Table Locations
CREATE OR REPLACE TABLE `learningdqlab.live_session.locations` AS
SELECT 1400 AS location_id, '2014 Jabberwocky Rd' AS street_address, '26192' AS postal_code, 'Southlake' AS city, 'Texas' AS state_province, 'US' AS country_id UNION ALL
SELECT 1500, '2011 Interiors Blvd', '99236', 'South San Francisco', 'California', 'US' UNION ALL
SELECT 1700, '2004 Charade Rd', '98199', 'Seattle', 'Washington', 'US' UNION ALL
SELECT 1800, '147 Spadina Ave', 'M5V 2L7', 'Toronto', 'Ontario', 'CA' UNION ALL
SELECT 2400, '8204 Arthur St', NULL, 'London', NULL, 'UK' UNION ALL
SELECT 2500, 'Magdalen Centre, The Oxford Science Park', 'OX9 9ZB', 'Oxford', 'Oxford', 'UK' UNION ALL
SELECT 2700, 'Schwanthalerstr. 7031', '80925', 'Munich', 'Bavaria', 'DE';

--Table Jobs
CREATE OR REPLACE TABLE `learningdqlab.live_session.jobs` AS
SELECT 1 AS job_id, 'Public Accountant' AS job_title, 4200.00 AS min_salary, 9000.00 AS max_salary UNION ALL
SELECT 2, 'Accounting Manager', 8200.00, 16000.00 UNION ALL
SELECT 3, 'Administration Assistant', 3000.00, 6000.00 UNION ALL
SELECT 4, 'President', 20000.00, 40000.00 UNION ALL
SELECT 5, 'Administration Vice President', 15000.00, 30000.00 UNION ALL
SELECT 6, 'Accountant', 4200.00, 9000.00 UNION ALL
SELECT 7, 'Finance Manager', 8200.00, 16000.00 UNION ALL
SELECT 8, 'Human Resources Representative', 4000.00, 9000.00 UNION ALL
SELECT 9, 'Programmer', 4000.00, 10000.00 UNION ALL
SELECT 10, 'Marketing Manager', 9000.00, 15000.00 UNION ALL
SELECT 11, 'Marketing Representative', 4000.00, 9000.00 UNION ALL
SELECT 12, 'Public Relations Representative', 4500.00, 10500.00 UNION ALL
SELECT 13, 'Purchasing Clerk', 2500.00, 5500.00 UNION ALL
SELECT 14, 'Purchasing Manager', 8000.00, 15000.00 UNION ALL
SELECT 15, 'Sales Manager', 10000.00, 20000.00 UNION ALL
SELECT 16, 'Sales Representative', 6000.00, 12000.00 UNION ALL
SELECT 17, 'Shipping Clerk', 2500.00, 5500.00 UNION ALL
SELECT 18, 'Stock Clerk', 2000.00, 5000.00 UNION ALL
SELECT 19, 'Stock Manager', 5500.00, 8500.00;

--Table Departments
CREATE OR REPLACE TABLE `learningdqlab.live_session.departments` AS
SELECT 1 AS department_id, 'Administration' AS department_name, 1700 AS location_id UNION ALL
SELECT 2, 'Marketing', 1800 UNION ALL
SELECT 3, 'Purchasing', 1700 UNION ALL
SELECT 4, 'Human Resources', 2400 UNION ALL
SELECT 5, 'Shipping', 1500 UNION ALL
SELECT 6, 'IT', 1400 UNION ALL
SELECT 7, 'Public Relations', 2700 UNION ALL
SELECT 8, 'Sales', 2500 UNION ALL
SELECT 9, 'Executive', 1700 UNION ALL
SELECT 10, 'Finance', 1700 UNION ALL
SELECT 11, 'Accounting', 1700;

--Table Employees
CREATE OR REPLACE TABLE `learningdqlab.live_session.employees` AS
SELECT 100 AS employee_id, 'Steven' AS first_name, 'King' AS last_name, 'steven.king@sqltutorial.org' AS email, '515.123.4567' AS phone_number, DATE '1987-06-17' AS hire_date, 4 AS job_id, 24000.00 AS salary, NULL AS manager_id, 9 AS department_id UNION ALL
SELECT 101, 'Neena', 'Kochhar', 'neena.kochhar@sqltutorial.org', '515.123.4568', DATE '1989-09-21', 5, 17000.00, 100, 9 UNION ALL
SELECT 102, 'Lex', 'De Haan', 'lex.de haan@sqltutorial.org', '515.123.4569', DATE '1993-01-13', 5, 17000.00, 100, 9 UNION ALL
SELECT 103, 'Alexander', 'Hunold', 'alexander.hunold@sqltutorial.org', '590.423.4567', DATE '1990-01-03', 9, 9000.00, 102, 6 UNION ALL
SELECT 104, 'Bruce', 'Ernst', 'bruce.ernst@sqltutorial.org', '590.423.4568', DATE '1991-05-21', 9, 6000.00, 103, 6 UNION ALL
SELECT 105, 'David', 'Austin', 'david.austin@sqltutorial.org', '590.423.4569', DATE '1997-06-25', 9, 4800.00, 103, 6 UNION ALL
SELECT 106, 'Valli', 'Pataballa', 'valli.pataballa@sqltutorial.org', '590.423.4560', DATE '1998-02-05', 9, 4800.00, 103, 6 UNION ALL
SELECT 107, 'Diana', 'Lorentz', 'diana.lorentz@sqltutorial.org', '590.423.5567', DATE '1999-02-07', 9, 4200.00, 103, 6 UNION ALL
SELECT 108, 'Nancy', 'Greenberg', 'nancy.greenberg@sqltutorial.org', '515.124.4569', DATE '1994-08-17', 7, 12000.00, 101, 10 UNION ALL
SELECT 109, 'Daniel', 'Faviet', 'daniel.faviet@sqltutorial.org', '515.124.4169', DATE '1994-08-16', 6, 9000.00, 108, 10 UNION ALL
SELECT 110, 'John', 'Chen', 'john.chen@sqltutorial.org', '515.124.4269', DATE '1997-09-28', 6, 8200.00, 108, 10 UNION ALL
SELECT 111, 'Ismael', 'Sciarra', 'ismael.sciarra@sqltutorial.org', '515.124.4369', DATE '1997-09-30', 6, 7700.00, 108, 10 UNION ALL
SELECT 112, 'Jose Manuel', 'Urman', 'jose manuel.urman@sqltutorial.org', '515.124.4469', DATE '1998-03-07', 6, 7800.00, 108, 10 UNION ALL
SELECT 113, 'Luis', 'Popp', 'luis.popp@sqltutorial.org', '515.124.4567', DATE '1999-12-07', 6, 6900.00, 108, 10 UNION ALL
SELECT 114, 'Den', 'Raphaely', 'den.raphaely@sqltutorial.org', '515.127.4561', DATE '1994-12-07', 14, 11000.00, 100, 3 UNION ALL
SELECT 115, 'Alexander', 'Khoo', 'alexander.khoo@sqltutorial.org', '515.127.4562', DATE '1995-05-18', 13, 3100.00, 114, 3 UNION ALL
SELECT 116, 'Shelli', 'Baida', 'shelli.baida@sqltutorial.org', '515.127.4563', DATE '1997-12-24', 13, 2900.00, 114, 3 UNION ALL
SELECT 117, 'Sigal', 'Tobias', 'sigal.tobias@sqltutorial.org', '515.127.4564', DATE '1997-07-24', 13, 2800.00, 114, 3 UNION ALL
SELECT 118, 'Guy', 'Himuro', 'guy.himuro@sqltutorial.org', '515.127.4565', DATE '1998-11-15', 13, 2600.00, 114, 3 UNION ALL
SELECT 119, 'Karen', 'Colmenares', 'karen.colmenares@sqltutorial.org', '515.127.4566', DATE '1999-08-10', 13, 2500.00, 114, 3 UNION ALL
SELECT 120, 'Matthew', 'Weiss', 'matthew.weiss@sqltutorial.org', '650.123.1234', DATE '1996-07-18', 19, 8000.00, 100, 5 UNION ALL
SELECT 121, 'Adam', 'Fripp', 'adam.fripp@sqltutorial.org', '650.123.2234', DATE '1997-04-10', 19, 8200.00, 100, 5 UNION ALL
SELECT 122, 'Payam', 'Kaufling', 'payam.kaufling@sqltutorial.org', '650.123.3234', DATE '1995-05-01', 19, 7900.00, 100, 5 UNION ALL
SELECT 123, 'Shanta', 'Vollman', 'shanta.vollman@sqltutorial.org', '650.123.4234', DATE '1997-10-10', 19, 6500.00, 100, 5 UNION ALL
SELECT 126, 'Irene', 'Mikkilineni', 'irene.mikkilineni@sqltutorial.org', '650.124.1224', DATE '1998-09-28', 18, 2700.00, 120, 5 UNION ALL
SELECT 145, 'John', 'Russell', 'john.russell@sqltutorial.org', NULL, DATE '1996-10-01', 15, 14000.00, 100, 8 UNION ALL
SELECT 146, 'Karen', 'Partners', 'karen.partners@sqltutorial.org', NULL, DATE '1997-01-05', 15, 13500.00, 100, 8 UNION ALL
SELECT 176, 'Jonathon', 'Taylor', 'jonathon.taylor@sqltutorial.org', NULL, DATE '1998-03-24', 16, 8600.00, 100, 8 UNION ALL
SELECT 177, 'Jack', 'Livingston', 'jack.livingston@sqltutorial.org', NULL, DATE '1998-04-23', 16, 8400.00, 100, 8 UNION ALL
SELECT 178, 'Kimberely', 'Grant', 'kimberely.grant@sqltutorial.org', NULL, DATE '1999-05-24', 16, 7000.00, 100, 8 UNION ALL
SELECT 179, 'Charles', 'Johnson', 'charles.johnson@sqltutorial.org', NULL, DATE '2000-01-04', 16, 6200.00, 100, 8 UNION ALL
SELECT 192, 'Sarah', 'Bell', 'sarah.bell@sqltutorial.org', '650.501.1876', DATE '1996-02-04', 17, 4000.00, 123, 5 UNION ALL
SELECT 193, 'Britney', 'Everett', 'britney.everett@sqltutorial.org', '650.501.2876', DATE '1997-03-03', 17, 3900.00, 123, 5 UNION ALL
SELECT 200, 'Jennifer', 'Whalen', 'jennifer.whalen@sqltutorial.org', '515.123.4444', DATE '1987-09-17', 3, 4400.00, 101, 1 UNION ALL
SELECT 201, 'Michael', 'Hartstein', 'michael.hartstein@sqltutorial.org', '515.123.5555', DATE '1996-02-17', 10, 13000.00, 100, 2 UNION ALL
SELECT 202, 'Pat', 'Fay', 'pat.fay@sqltutorial.org', '603.123.6666', DATE '1997-08-17', 11, 6000.00, 201, 2 UNION ALL
SELECT 203, 'Susan', 'Mavris', 'susan.mavris@sqltutorial.org', '515.123.7777', DATE '1994-06-07', 8, 6500.00, 101, 4 UNION ALL
SELECT 204, 'Hermann', 'Baer', 'hermann.baer@sqltutorial.org', '515.123.8888', DATE '1994-06-07', 12, 10000.00, 101, 7 UNION ALL
SELECT 205, 'Shelley', 'Higgins', 'shelley.higgins@sqltutorial.org', '515.123.8080', DATE '1994-06-07', 2, 12000.00, 101, 11 UNION ALL
SELECT 206, 'William', 'Gietz', 'william.gietz@sqltutorial.org', '515.123.8181', DATE '1994-06-07', 1, 8300.00, 205, 11;


--Table Dependents
CREATE OR REPLACE TABLE `learningdqlab.live_session.dependents` AS
SELECT 1 AS dependent_id, 'Penelope' AS first_name, 'Gietz' AS last_name, 'Child' AS relationship, 206 AS employee_id UNION ALL
SELECT 2, 'Nick', 'Higgins', 'Child', 205 UNION ALL
SELECT 3, 'Ed', 'Whalen', 'Child', 200 UNION ALL
SELECT 4, 'Jennifer', 'King', 'Child', 100 UNION ALL
SELECT 5, 'Johnny', 'Kochhar', 'Child', 101 UNION ALL
SELECT 6, 'Bette', 'De Haan', 'Child', 102 UNION ALL
SELECT 7, 'Grace', 'Faviet', 'Child', 109 UNION ALL
SELECT 8, 'Matthew', 'Chen', 'Child', 110 UNION ALL
SELECT 9, 'Joe', 'Sciarra', 'Child', 111 UNION ALL
SELECT 10, 'Christian', 'Urman', 'Child', 112 UNION ALL
SELECT 11, 'Zero', 'Popp', 'Child', 113 UNION ALL
SELECT 12, 'Karl', 'Greenberg', 'Child', 108 UNION ALL
SELECT 13, 'Uma', 'Mavris', 'Child', 203 UNION ALL
SELECT 14, 'Vivien', 'Hunold', 'Child', 103 UNION ALL
SELECT 15, 'Cuba', 'Ernst', 'Child', 104 UNION ALL
SELECT 16, 'Fred', 'Austin', 'Child', 105 UNION ALL
SELECT 17, 'Helen', 'Pataballa', 'Child', 106 UNION ALL
SELECT 18, 'Dan', 'Lorentz', 'Child', 107 UNION ALL
SELECT 19, 'Bob', 'Hartstein', 'Child', 201 UNION ALL
SELECT 20, 'Lucille', 'Fay', 'Child', 202 UNION ALL
SELECT 21, 'Kirsten', 'Baer', 'Child', 204 UNION ALL
SELECT 22, 'Elvis', 'Khoo', 'Child', 115 UNION ALL
SELECT 23, 'Sandra', 'Baida', 'Child', 116 UNION ALL
SELECT 24, 'Cameron', 'Tobias', 'Child', 117 UNION ALL
SELECT 25, 'Kevin', 'Himuro', 'Child', 118 UNION ALL
SELECT 26, 'Rip', 'Colmenares', 'Child', 119 UNION ALL
SELECT 27, 'Julia', 'Raphaely', 'Child', 114 UNION ALL
SELECT 28, 'Woody', 'Russell', 'Child', 145 UNION ALL
SELECT 29, 'Alec', 'Partners', 'Child', 146 UNION ALL
SELECT 30, 'Sandra', 'Taylor', 'Child', 176;

