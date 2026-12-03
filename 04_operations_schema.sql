DROP TABLE IF EXISTS nozzle_readings;
DROP TABLE IF EXISTS dsm_shifts;
DROP TABLE IF EXISTS shifts;
DROP TABLE IF EXISTS employees;

DROP TYPE IF EXISTS shift_slot;
DROP TYPE IF EXISTS employee_role;

CREATE TYPE shift_slot AS ENUM('MORNING','NIGHT');
CREATE TYPE employee_role AS ENUM('ADMIN','MANAGER','OPERATOR');


CREATE TABLE employees(
    employee_id INT PRIMARY KEY,
    name TEXT NOT NULL,
    role employee_role NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);


CREATE TABLE shifts(
    shift_id INT PRIMARY KEY,
    shift_date DATE NOT NULL,
    shift_type shift_slot NOT NULL,
    CONSTRAINT unq_date_type UNIQUE (shift_date,shift_type)
);

CREATE TABLE dsm_shifts(
    assignment_id INT PRIMARY KEY,
    employee_id INT NOT NULL REFERENCES employees,
    nozzle_id INT NOT NULL REFERENCES nozzles,
    shift_id INT NOT NULL REFERENCES shifts,
    CONSTRAINT unq_emp_nozzle_shift UNIQUE (employee_id,nozzle_id,shift_id),
    CONSTRAINT unq_emp_shift UNIQUE (employee_id,shift_id),
    CONSTRAINT unq_emp_nozzle UNIQUE (employee_id,nozzle_id),
);

CREATE TABLE nozzle_readings(
    reading_id INT PRIMARY KEY,
    opening_reading DECIMAL(12,3) NOT NULL CHECK (opening_reading>=0),
    closing_reading DECIMAL(12,3) NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    dsm_assigned INT REFERENCES dsm_shifts NOT NULL,
    CONSTRAINT chk_valid_readings CHECK (opening_reading<=closing_reading)
);


