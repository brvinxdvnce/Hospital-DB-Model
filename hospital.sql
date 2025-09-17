CREATE TABLE hospital (
    hospital_id SERIAL PRIMARY KEY,
    name        VARCHAR(255) NOT NULL, 
    address     VARCHAR(255) NOT NULL,
    beds_count  INT CHECK (beds_count > 0) DEFAULT 0
);

CREATE TABLE ward (
    hospital_id INT REFERENCES hospital(hospital_id),
    ward_id     INT NOT NULL,
    name        VARCHAR(255) NOT NULL,
    beds_count  INT CHECK (beds_count > 0),

    PRIMARY KEY (hospital_id, ward_id)
);

CREATE TABLE staff (
    hospital_id INT,
    ward_id     INT,
    last_name   VARCHAR(255) NOT NULL,
    position    VARCHAR(50) CHECK (position IN ('nurse', 'nanny', 'caregiver', 'orderly')),
    shift       VARCHAR(50) CHECK (shift IN ('morning', 'evening', 'night')),
    salary      INT CHECK (salary BETWEEN 1000 AND 10000),

    FOREIGN KEY (hospital_id, ward_id) REFERENCES ward(hospital_id, ward_id)
);

CREATE TABLE doctor (
    doctor_id   SERIAL PRIMARY KEY,
    hospital_id INT REFERENCES hospital(hospital_id),
    last_name   VARCHAR(255) NOT NULL,
    specialty   VARCHAR(255) NOT NULL
);

CREATE TABLE patient (
    registration_number SERIAL PRIMARY KEY,
    last_name  TEXT,
    address    TEXT,
    birth_date DATE CHECK (birth_date > '1900-01-01'),
    gender     VARCHAR(10) CHECK (gender IN ('male', 'female')),
    insurance_number VARCHAR(255) UNIQUE
);

CREATE TABLE diagnosis (
    registration_number INT REFERENCES patient(registration_number),
    diagnosis_type VARCHAR(255) NOT NULL,
    complications  TEXT,
    warning_info   TEXT
);

CREATE TABLE laboratory (
    laboratory_id     SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    address           TEXT NOT NULL
);

CREATE TABLE analysis (
    registration_number INT REFERENCES patient(registration_number) NOT NULL,
    laboratory_id       INT REFERENCES laboratory(laboratory_id)    NOT NULL,
    analysis_type       VARCHAR(255) NOT NULL,
    appointed_date      DATE NOT NULL,
    appointed_time      TIME NOT NULL,
    direction_number    VARCHAR(255) UNIQUE NOT NULL,
    analysis_condition  VARCHAR(255) NOT NULL
);

CREATE TABLE hospital_laboratory (
    hospital_id   INT REFERENCES hospital(hospital_id),
    laboratory_id INT REFERENCES laboratory(laboratory_id),

    PRIMARY KEY (hospital_id, laboratory_id)
);

CREATE TABLE doctor_patient (
    doctor_id           INT REFERENCES doctor(doctor_id),
    registration_number INT REFERENCES patient(registration_number),

    PRIMARY KEY (doctor_id, registration_number)
);

CREATE TABLE placement (
    hospital_id INT,
    ward_id     INT,
    bed_id      INT,
    registration_number INT REFERENCES patient(registration_number),

    PRIMARY KEY (hospital_id, ward_id, bed_id),
    FOREIGN KEY (hospital_id, ward_id) REFERENCES ward(hospital_id, ward_id)
);


CREATE TABLE hospital_phone (
    hospital_id INT REFERENCES hospital(hospital_id),
    phone       VARCHAR(50) NOT NULL,

    PRIMARY KEY(hospital_id, phone)
);

CREATE TABLE laboratory_phone (
    laboratory_id INT REFERENCES laboratory(laboratory_id),
    phone         VARCHAR(50) NOT NULL,

    PRIMARY KEY(laboratory_id, phone)
);


