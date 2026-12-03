-- Hospital Patient Record System Database Schema
-- Created for DBMS Project

-- Drop tables if they exist (for clean setup)
DROP TABLE medical_records CASCADE CONSTRAINTS;
DROP TABLE prescriptions CASCADE CONSTRAINTS;
DROP TABLE appointments CASCADE CONSTRAINTS;
DROP TABLE billing CASCADE CONSTRAINTS;
DROP TABLE medications CASCADE CONSTRAINTS;
DROP TABLE doctors CASCADE CONSTRAINTS;
DROP TABLE patients CASCADE CONSTRAINTS;
DROP TABLE departments CASCADE CONSTRAINTS;

-- Create Departments table
CREATE TABLE departments (
    dept_id NUMBER(3) PRIMARY KEY,
    dept_name VARCHAR2(50) NOT NULL UNIQUE,
    head_doctor VARCHAR2(100),
    location VARCHAR2(100),
    phone VARCHAR2(15),
    created_date DATE DEFAULT SYSDATE
);

-- Create Doctors table
CREATE TABLE doctors (
    doctor_id NUMBER(5) PRIMARY KEY,
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    specialization VARCHAR2(100) NOT NULL,
    dept_id NUMBER(3),
    phone VARCHAR2(15) UNIQUE,
    email VARCHAR2(100) UNIQUE,
    license_number VARCHAR2(20) UNIQUE NOT NULL,
    hire_date DATE DEFAULT SYSDATE,
    salary NUMBER(10,2) CHECK (salary > 0),
    status VARCHAR2(10) DEFAULT 'ACTIVE' CHECK (status IN ('ACTIVE', 'INACTIVE')),
    CONSTRAINT fk_doctor_dept FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- Create Patients table
CREATE TABLE patients (
    patient_id NUMBER(8) PRIMARY KEY,
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender CHAR(1) CHECK (gender IN ('M', 'F', 'O')),
    phone VARCHAR2(15),
    email VARCHAR2(100),
    address VARCHAR2(200),
    emergency_contact VARCHAR2(100),
    emergency_phone VARCHAR2(15),
    blood_group VARCHAR2(5),
    registration_date DATE DEFAULT SYSDATE,
    status VARCHAR2(10) DEFAULT 'ACTIVE' CHECK (status IN ('ACTIVE', 'INACTIVE'))
);

-- Create Medications table
CREATE TABLE medications (
    med_id NUMBER(5) PRIMARY KEY,
    med_name VARCHAR2(100) NOT NULL,
    manufacturer VARCHAR2(100),
    category VARCHAR2(50),
    unit_price NUMBER(8,2) CHECK (unit_price > 0),
    stock_quantity NUMBER(6) DEFAULT 0 CHECK (stock_quantity >= 0),
    expiry_date DATE,
    description VARCHAR2(500)
);

-- Create Appointments table
CREATE TABLE appointments (
    appointment_id NUMBER(8) PRIMARY KEY,
    patient_id NUMBER(8) NOT NULL,
    doctor_id NUMBER(5) NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time VARCHAR2(10) NOT NULL,
    purpose VARCHAR2(200),
    status VARCHAR2(15) DEFAULT 'SCHEDULED' CHECK (status IN ('SCHEDULED', 'COMPLETED', 'CANCELLED', 'NO_SHOW')),
    notes VARCHAR2(500),
    created_date DATE DEFAULT SYSDATE,
    CONSTRAINT fk_apt_patient FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    CONSTRAINT fk_apt_doctor FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    CONSTRAINT unique_apt_time UNIQUE (doctor_id, appointment_date, appointment_time)
);

-- Create Medical Records table
CREATE TABLE medical_records (
    record_id NUMBER(10) PRIMARY KEY,
    patient_id NUMBER(8) NOT NULL,
    doctor_id NUMBER(5) NOT NULL,
    visit_date DATE DEFAULT SYSDATE,
    diagnosis VARCHAR2(500),
    symptoms VARCHAR2(500),
    treatment VARCHAR2(500),
    vital_signs VARCHAR2(200),
    follow_up_date DATE,
    record_type VARCHAR2(20) DEFAULT 'CONSULTATION' CHECK (record_type IN ('CONSULTATION', 'SURGERY', 'EMERGENCY', 'FOLLOW_UP')),
    CONSTRAINT fk_record_patient FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    CONSTRAINT fk_record_doctor FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

-- Create Prescriptions table
CREATE TABLE prescriptions (
    prescription_id NUMBER(10) PRIMARY KEY,
    record_id NUMBER(10) NOT NULL,
    med_id NUMBER(5) NOT NULL,
    dosage VARCHAR2(100) NOT NULL,
    frequency VARCHAR2(50) NOT NULL,
    duration VARCHAR2(50) NOT NULL,
    quantity NUMBER(4) CHECK (quantity > 0),
    instructions VARCHAR2(300),
    CONSTRAINT fk_presc_record FOREIGN KEY (record_id) REFERENCES medical_records(record_id),
    CONSTRAINT fk_presc_med FOREIGN KEY (med_id) REFERENCES medications(med_id)
);

-- Create Billing table
CREATE TABLE billing (
    bill_id NUMBER(10) PRIMARY KEY,
    patient_id NUMBER(8) NOT NULL,
    appointment_id NUMBER(8),
    bill_date DATE DEFAULT SYSDATE,
    consultation_fee NUMBER(8,2) DEFAULT 0,
    medication_cost NUMBER(8,2) DEFAULT 0,
    procedure_cost NUMBER(8,2) DEFAULT 0,
    total_amount NUMBER(10,2) GENERATED ALWAYS AS (consultation_fee + medication_cost + procedure_cost),
    payment_status VARCHAR2(15) DEFAULT 'PENDING' CHECK (payment_status IN ('PENDING', 'PAID', 'PARTIAL', 'CANCELLED')),
    payment_method VARCHAR2(20),
    payment_date DATE,
    CONSTRAINT fk_bill_patient FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    CONSTRAINT fk_bill_appointment FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

-- Create sequences for auto-increment
CREATE SEQUENCE dept_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE doctor_seq START WITH 1001 INCREMENT BY 1;
CREATE SEQUENCE patient_seq START WITH 10000001 INCREMENT BY 1;
CREATE SEQUENCE med_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE apt_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE record_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE presc_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE bill_seq START WITH 1 INCREMENT BY 1;

-- Create indexes for better performance
CREATE INDEX idx_patient_name ON patients(last_name, first_name);
CREATE INDEX idx_doctor_name ON doctors(last_name, first_name);
CREATE INDEX idx_appointment_date ON appointments(appointment_date);
CREATE INDEX idx_medical_record_date ON medical_records(visit_date);
CREATE INDEX idx_billing_date ON billing(bill_date);

COMMIT;