-- PL/SQL Stored Procedures for Hospital Management System

-- Procedure 1: Register New Patient
CREATE OR REPLACE PROCEDURE register_patient(
    p_first_name VARCHAR2,
    p_last_name VARCHAR2,
    p_dob DATE,
    p_gender CHAR,
    p_phone VARCHAR2,
    p_email VARCHAR2,
    p_address VARCHAR2,
    p_emergency_contact VARCHAR2,
    p_emergency_phone VARCHAR2,
    p_blood_group VARCHAR2,
    p_patient_id OUT NUMBER
) AS
BEGIN
    INSERT INTO patients (
        patient_id, first_name, last_name, date_of_birth, gender,
        phone, email, address, emergency_contact, emergency_phone,
        blood_group, registration_date, status
    ) VALUES (
        patient_seq.NEXTVAL, p_first_name, p_last_name, p_dob, p_gender,
        p_phone, p_email, p_address, p_emergency_contact, p_emergency_phone,
        p_blood_group, SYSDATE, 'ACTIVE'
    ) RETURNING patient_id INTO p_patient_id;
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Patient registered successfully with ID: ' || p_patient_id);
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(-20001, 'Patient with this phone/email already exists');
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(-20002, 'Error registering patient: ' || SQLERRM);
END register_patient;
/

-- Procedure 2: Schedule Appointment
CREATE OR REPLACE PROCEDURE schedule_appointment(
    p_patient_id NUMBER,
    p_doctor_id NUMBER,
    p_appointment_date DATE,
    p_appointment_time VARCHAR2,
    p_purpose VARCHAR2,
    p_appointment_id OUT NUMBER
) AS
    v_count NUMBER;
BEGIN
    -- Check if doctor is available at that time
    SELECT COUNT(*) INTO v_count
    FROM appointments
    WHERE doctor_id = p_doctor_id
    AND appointment_date = p_appointment_date
    AND appointment_time = p_appointment_time
    AND status != 'CANCELLED';
    
    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'Doctor not available at this time');
    END IF;
    
    INSERT INTO appointments (
        appointment_id, patient_id, doctor_id, appointment_date,
        appointment_time, purpose, status, created_date
    ) VALUES (
        apt_seq.NEXTVAL, p_patient_id, p_doctor_id, p_appointment_date,
        p_appointment_time, p_purpose, 'SCHEDULED', SYSDATE
    ) RETURNING appointment_id INTO p_appointment_id;
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Appointment scheduled with ID: ' || p_appointment_id);
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(-20004, 'Error scheduling appointment: ' || SQLERRM);
END schedule_appointment;
/

-- Procedure 3: Add Medical Record with Prescription
CREATE OR REPLACE PROCEDURE add_medical_record(
    p_patient_id NUMBER,
    p_doctor_id NUMBER,
    p_diagnosis VARCHAR2,
    p_symptoms VARCHAR2,
    p_treatment VARCHAR2,
    p_vital_signs VARCHAR2,
    p_follow_up_date DATE,
    p_record_type VARCHAR2 DEFAULT 'CONSULTATION'
) AS
    v_record_id NUMBER;
BEGIN
    INSERT INTO medical_records (
        record_id, patient_id, doctor_id, visit_date, diagnosis,
        symptoms, treatment, vital_signs, follow_up_date, record_type
    ) VALUES (
        record_seq.NEXTVAL, p_patient_id, p_doctor_id, SYSDATE, p_diagnosis,
        p_symptoms, p_treatment, p_vital_signs, p_follow_up_date, p_record_type
    ) RETURNING record_id INTO v_record_id;
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Medical record added with ID: ' || v_record_id);
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(-20005, 'Error adding medical record: ' || SQLERRM);
END add_medical_record;
/

-- Procedure 4: Generate Bill
CREATE OR REPLACE PROCEDURE generate_bill(
    p_patient_id NUMBER,
    p_appointment_id NUMBER,
    p_consultation_fee NUMBER,
    p_medication_cost NUMBER DEFAULT 0,
    p_procedure_cost NUMBER DEFAULT 0,
    p_bill_id OUT NUMBER
) AS
BEGIN
    INSERT INTO billing (
        bill_id, patient_id, appointment_id, bill_date,
        consultation_fee, medication_cost, procedure_cost,
        payment_status
    ) VALUES (
        bill_seq.NEXTVAL, p_patient_id, p_appointment_id, SYSDATE,
        p_consultation_fee, p_medication_cost, p_procedure_cost,
        'PENDING'
    ) RETURNING bill_id INTO p_bill_id;
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Bill generated with ID: ' || p_bill_id);
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(-20006, 'Error generating bill: ' || SQLERRM);
END generate_bill;
/

-- Procedure 5: Update Payment Status
CREATE OR REPLACE PROCEDURE update_payment_status(
    p_bill_id NUMBER,
    p_payment_status VARCHAR2,
    p_payment_method VARCHAR2 DEFAULT NULL
) AS
BEGIN
    UPDATE billing
    SET payment_status = p_payment_status,
        payment_method = p_payment_method,
        payment_date = CASE WHEN p_payment_status = 'PAID' THEN SYSDATE ELSE payment_date END
    WHERE bill_id = p_bill_id;
    
    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20007, 'Bill not found');
    END IF;
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Payment status updated for bill ID: ' || p_bill_id);
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(-20008, 'Error updating payment status: ' || SQLERRM);
END update_payment_status;
/

-- Procedure 6: Update Medication Stock
CREATE OR REPLACE PROCEDURE update_medication_stock(
    p_med_id NUMBER,
    p_quantity_used NUMBER
) AS
    v_current_stock NUMBER;
BEGIN
    SELECT stock_quantity INTO v_current_stock
    FROM medications
    WHERE med_id = p_med_id;
    
    IF v_current_stock < p_quantity_used THEN
        RAISE_APPLICATION_ERROR(-20009, 'Insufficient stock available');
    END IF;
    
    UPDATE medications
    SET stock_quantity = stock_quantity - p_quantity_used
    WHERE med_id = p_med_id;
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Medication stock updated for med ID: ' || p_med_id);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20010, 'Medication not found');
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(-20011, 'Error updating medication stock: ' || SQLERRM);
END update_medication_stock;
/