TRUNCATE TABLE shifts, employees RESTART IDENTITY CASCADE;

INSERT INTO employees(name,role,is_active) 
VALUES 
('Ram','MANAGER',TRUE),
('Raju','OPERATOR',TRUE),
('Ketan','OPERATOR',TRUE),
('Sham','OPERATOR',TRUE),
('Sahil','OPERATOR',TRUE),
('Soham','OPERATOR',FALSE);

INSERT INTO shifts(shift_date,shift_type) 
SELECT d::date AS shift_date,s.shift_type 
FROM generate_series('2026-12-01'::date,'2026-12-07'::date,'1 day') AS d 
CROSS JOIN 
( VALUES('MORNING'::shift_slot),('NIGHT'::shift_slot)) AS s(shift_type);

-- EVERY SHIFT WITH EVERY NOZZLE
INSERT INTO nozzle_assignments(employee_id, nozzle_id,shift_id)
SELECT 
CASE 
WHEN s.shift_type ='MORNING' AND n.id <=5 THEN (SELECT employee_id FROM employees WHERE name='Raju')
WHEN s.shift_type ='MORNING' AND n.id >5 THEN (SELECT employee_id FROM employees WHERE name='Ketan')
WHEN s.shift_type ='NIGHT' AND n.id <=5 THEN (SELECT employee_id FROM employees WHERE name='Sham')
WHEN s.shift_type ='NIGHT' AND n.id >5 THEN (SELECT employee_id FROM employees WHERE name='Sahil')
END AS employee_id,
n.id, s.shift_id
FROM nozzles n CROSS JOIN shifts s;

-- ADDING NOZZLE READINGS
INSERT INTO nozzle_readings(opening_reading,closing_reading,unit_price,assignment_id)
SELECT n.current_meter_reading AS opening_reading,(random(100,800) + n.current_meter_reading) AS closing_reading,
f.price_per_litre AS unit_price,a.assignment_id
FROM nozzle_assignments a
JOIN nozzles n ON a.nozzle_id=n.id
JOIN tanks t ON n.tank_id=t.id
JOIN fuel_types f ON t.fuel_type_id=f.id;

