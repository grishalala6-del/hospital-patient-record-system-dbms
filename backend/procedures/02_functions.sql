-- PL/SQL Functions for Hospital Management System

-- Function 1: Calculate Patient Age
CREATE OR REPLACE FUNCTION calculate_age(p_date_of_birth DATE)
RETURN NUMBER
IS
    v_age NUMBER;
BEGIN
    v_age := FLOOR(MONTHS_BETWEEN(SYSDATE, p_date_of_birth) / 12);
    RETURN v_age;
EXCEPTION
    WHEN OTHERS THEN
        RETURN NULL;
END calculate_age;
/

-- Function 2: Get Doctor's Total Patients
CREATE OR REPLACE FUNCTION get_doctor_patient_count(p_doctor_id NUMBER)
RETURN NUMBER
IS
    v_count NUMBER;
BEGIN
    SELECT COUNT(DISTINCT patient_id)
    INTO v_count
    FROM appointments
    WHERE doctor_id = p_doctor_id
    AND status = 'COMPLETED';
    
    RETURN v_count;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 0;
    WHEN OTHERS THEN
        RETURN -1;
END get_doctor_patient_count;
/

-- Function 3: Calculate Total Revenue for a Period
CREATE OR REPLACE FUNCTION calculate_revenue(
    p_start_date DATE,
    p_end_date DATE
) RETURN NUMBER
IS
    v_total_revenue NUMBER;
BEGIN
    SELECT NVL(SUM(total_amount), 0)
    INTO v_total_revenue
    FROM billing
    WHERE bill_date BETWEEN p_start_date AND p_end_date
    AND payment_status = 'PAID';
    
    RETURN v_total_revenue;
EXCEPTION
    WHEN OTHERS THEN
        RETURN 0;
END calculate_revenue;
/

-- Function 4: Get Patient's Last Visit Date
CREATE OR REPLACE FUNCTION get_last_visit_date(p_patient_id NUMBER)
RETURN DATE
IS
    v_last_visit DATE;
BEGIN
    SELECT MAX(visit_date)
    INTO v_last_visit
    FROM medical_records
    WHERE patient_id = p_patient_id;
    
    RETURN v_last_visit;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN NULL;
    WHEN OTHERS THEN
        RETURN NULL;
END get_last_visit_date;
/

-- Function 5: Check Medication Expiry Status
CREATE OR REPLACE FUNCTION check_medication_expiry(p_med_id NUMBER)
RETURN VARCHAR2
IS
    v_expiry_date DATE;
    v_days_to_expiry NUMBER;
    v_status VARCHAR2(20);
BEGIN
    SELECT expiry_date
    INTO v_expiry_date
    FROM medications
    WHERE med_id = p_med_id;
    
    v_days_to_expiry := v_expiry_date - SYSDATE;
    
    IF v_days_to_expiry < 0 THEN
        v_status := 'EXPIRED';
    ELSIF v_days_to_expiry <= 30 THEN
        v_status := 'EXPIRING_SOON';
    ELSE
        v_status := 'VALID';
    END IF;
    
    RETURN v_status;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'NOT_FOUND';
    WHEN OTHERS THEN
        RETURN 'ERROR';
END check_medication_expiry;
/

-- Function 6: Get Department Statistics
CREATE OR REPLACE FUNCTION get_department_stats(p_dept_id NUMBER)
RETURN VARCHAR2
IS
    v_doctor_count NUMBER;
    v_patient_count NUMBER;
    v_stats VARCHAR2(200);
BEGIN
    -- Count doctors in department
    SELECT COUNT(*)
    INTO v_doctor_count
    FROM doctors
    WHERE dept_id = p_dept_id
    AND status = 'ACTIVE';
    
    -- Count unique patients treated by department doctors
    SELECT COUNT(DISTINCT a.patient_id)
    INTO v_patient_count
    FROM appointments a
    JOIN doctors d ON a.doctor_id = d.doctor_id
    WHERE d.dept_id = p_dept_id
    AND a.status = 'COMPLETED';
    
    v_stats := 'Doctors: ' || v_doctor_count || ', Patients Treated: ' || v_patient_count;
    RETURN v_stats;
EXCEPTION
    WHEN OTHERS THEN
        RETURN 'Error retrieving statistics';
END get_department_stats;
/

-- Function 7: Calculate Doctor's Monthly Revenue
CREATE OR REPLACE FUNCTION calculate_doctor_revenue(
    p_doctor_id NUMBER,
    p_month NUMBER,
    p_year NUMBER
) RETURN NUMBER
IS
    v_revenue NUMBER;
BEGIN
    SELECT NVL(SUM(b.consultation_fee), 0)
    INTO v_revenue
    FROM billing b
    JOIN appointments a ON b.appointment_id = a.appointment_id
    WHERE a.doctor_id = p_doctor_id
    AND EXTRACT(MONTH FROM b.bill_date) = p_month
    AND EXTRACT(YEAR FROM b.bill_date) = p_year
    AND b.payment_status = 'PAID';
    
    RETURN v_revenue;
EXCEPTION
    WHEN OTHERS THEN
        RETURN 0;
END calculate_doctor_revenue;
/

-- Function 8: Get Patient's Outstanding Balance
CREATE OR REPLACE FUNCTION get_outstanding_balance(p_patient_id NUMBER)
RETURN NUMBER
IS
    v_balance NUMBER;
BEGIN
    SELECT NVL(SUM(total_amount), 0)
    INTO v_balance
    FROM billing
    WHERE patient_id = p_patient_id
    AND payment_status IN ('PENDING', 'PARTIAL');
    
    RETURN v_balance;
EXCEPTION
    WHEN OTHERS THEN
        RETURN 0;
END get_outstanding_balance;
/