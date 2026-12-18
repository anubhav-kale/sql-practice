DROP TABLE IF EXISTS nozzle_readings;
DROP TABLE IF EXISTS nozzle_assignments;
DROP TABLE IF EXISTS shifts;
DROP TABLE IF EXISTS employees;

DROP TYPE IF EXISTS shift_slot;
DROP TYPE IF EXISTS employee_role;

CREATE TYPE shift_slot AS ENUM('MORNING','NIGHT');
CREATE TYPE employee_role AS ENUM('ADMIN','MANAGER','OPERATOR');


CREATE TABLE employees(
    employee_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name TEXT NOT NULL,
    role employee_role NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);


CREATE TABLE shifts(
    shift_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shift_date DATE NOT NULL,
    shift_type shift_slot NOT NULL,
    CONSTRAINT unq_date_type UNIQUE (shift_date,shift_type)
);

CREATE TABLE nozzle_assignments(
    assignment_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id INT NOT NULL REFERENCES employees,
    nozzle_id INT NOT NULL REFERENCES nozzles,
    shift_id INT NOT NULL REFERENCES shifts,
    CONSTRAINT unq_nozzle_shift UNIQUE (nozzle_id,shift_id)
);

CREATE TABLE nozzle_readings(
    reading_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    opening_reading DECIMAL(12,3) NOT NULL CHECK (opening_reading>=0),
    closing_reading DECIMAL(12,3) NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    assignment_id INT REFERENCES nozzle_assignments UNIQUE NOT NULL,
    CONSTRAINT chk_valid_readings CHECK (opening_reading<=closing_reading)
);


