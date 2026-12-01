DROP TABLE IF EXISTS nozzle_readings;
DROP TABLE IF EXISTS shifts;
DROP TABLE IF EXISTS employees;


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
    employee_id INT NOT NULL REFERENCES employees,
    CONSTRAINT unq_date_type UNIQUE (shift_date,shift_type)
);

CREATE TABLE nozzle_readings(
    reading_id INT PRIMARY KEY,
    shift_id INT NOT NULL REFERENCES shifts,
    nozzle_id INT NOT NULL REFERENCES nozzles,
    opening_reading DECIMAL(12,3) NOT NULL CHECK (opening_reading>=0),
    closing_reading DECIMAL(12,3) NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    CONSTRAINT unq_shift_nozzle UNIQUE (shift_id,nozzle_id),
    CONSTRAINT chk_valid_readings CHECK (opening_reading<=closing_reading)
);

DROP TYPE IF EXISTS shift_slot;
DROP TYPE IF EXISTS employee_role;
