-- Check total assignments for nozzle
SELECT COUNT(*) FROM nozzle_assignments;

--Total assignments per shift
SELECT shift_id, COUNT(*) FROM nozzle_assignments 
GROUP BY shift_id;

--Total assignments per active employee
SELECT name, COUNT(*) FROM nozzle_assignments 
GROUP BY employee_id;

-- Employees with no assingment
SELECT name FROM employees 
WHERE employee_id NOT IN (
    SELECT employee_id FROM nozzle_assignments GROUP BY employee_id
    );


--Check Total Readings 
SELECT COUNT(*) FROM nozzle_readings;

--Check no closing is below opening
SELECT reading_id FROM nozzle_readings WHERE closing_reading<opening_reading;