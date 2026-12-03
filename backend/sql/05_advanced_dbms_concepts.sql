-- Advanced DBMS Concepts Demonstration
-- Comprehensive implementation of all required database concepts

-- =====================================================
-- 1. VIEWS - Creating complex views for data abstraction
-- =====================================================

-- View 1: Patient Summary View with calculated fields
CREATE OR REPLACE VIEW patient_summary_view AS
SELECT 
    p.patient_id,
    p.first_name || ' ' || p.last_name AS full_name,
    calculate_age(p.date_of_birth) AS age,
    p.gender,
    p.blood_group,
    p.phone,
    COUNT(DISTINCT a.appointment_id) AS total_appointments,
    COUNT(DISTINCT mr.record_id) AS medical_records_count,
    get_outstanding_balance(p.patient_id) AS outstanding_amount,
    get_last_visit_date(p.patient_id) AS last_visit_date,
    CASE 
        WHEN get_last_visit_date(p.patient_id) > SYSDATE - 30 THEN 'RECENT'
        WHEN get_last_visit_date(p.patient_id) > SYSDATE - 90 THEN 'REGULAR'
        ELSE 'INACTIVE'
    END AS patient_status
FROM patients p
LEFT JOIN appointments a ON p.patient_id = a.patient_id
LEFT JOIN medical_records mr ON p.patient_id = mr.patient_id
WHERE p.status = 'ACTIVE'
GROUP BY p.patient_id, p.first_name, p.last_name, p.date_of_birth, 
         p.gender, p.blood_group, p.phone;

-- View 2: Doctor Performance Dashboard
CREATE OR REPLACE VIEW doctor_performance_view AS
SELECT 
    d.doctor_id,
    d.first_name || ' ' || d.last_name AS doctor_name,
    d.specialization,
    dept.dept_name,
    d.salary,
    COUNT(DISTINCT a.patient_id) AS unique_patients_treated,
    COUNT(a.appointment_id) AS total_appointments,
    SUM(CASE WHEN a.status = 'COMPLETED' THEN 1 ELSE 0 END) AS completed_appointments,
    ROUND(SUM(CASE WHEN a.status = 'COMPLETED' THEN 1 ELSE 0 END) * 100.0 / 
          NULLIF(COUNT(a.appointment_id), 0), 2) AS completion_percentage,
    NVL(SUM(b.consultation_fee), 0) AS total_revenue_generated,
    ROUND(NVL(SUM(b.consultation_fee), 0) / NULLIF(d.salary, 0) * 100, 2) AS revenue_to_salary_ratio
FROM doctors d
JOIN departments dept ON d.dept_id = dept.dept_id
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
LEFT JOIN billing b ON a.appointment_id = b.appointment_id AND b.payment_status = 'PAID'
WHERE d.status = 'ACTIVE'
GROUP BY d.doctor_id, d.first_name, d.last_name, d.specialization, 
         dept.dept_name, d.salary;


-- =====================================================
-- 4. MATERIALIZED VIEWS - For complex aggregations
-- =====================================================

-- Materialized view for monthly revenue summary
CREATE MATERIALIZED VIEW mv_monthly_revenue_summary
BUILD IMMEDIATE
REFRESH COMPLETE ON DEMAND
AS
SELECT 
    EXTRACT(YEAR FROM bill_date) AS year,
    EXTRACT(MONTH FROM bill_date) AS month,
    TO_CHAR(bill_date, 'MON-YYYY') AS month_year,
    COUNT(*) AS total_bills,
    COUNT(DISTINCT patient_id) AS unique_patients,
    SUM(consultation_fee) AS consultation_revenue,
    SUM(medication_cost) AS medication_revenue,
    SUM(procedure_cost) AS procedure_revenue,
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS average_bill_amount
FROM billing
WHERE payment_status = 'PAID'
GROUP BY EXTRACT(YEAR FROM bill_date), EXTRACT(MONTH FROM bill_date), 
         TO_CHAR(bill_date, 'MON-YYYY');

-- =====================================================
-- 5. ADVANCED STORED PROCEDURES with Exception Handling
-- =====================================================

-- Procedure with comprehensive error handling and logging
CREATE OR REPLACE PROCEDURE comprehensive_patient_admission(
    p_patient_id IN NUMBER,
    p_doctor_id IN NUMBER,
    p_admission_date IN DATE,
    p_diagnosis IN VARCHAR2,
    p_treatment_plan IN VARCHAR2,
    p_estimated_cost IN NUMBER,
    p_admission_id OUT NUMBER
) AS
    v_patient_exists NUMBER;
    v_doctor_exists NUMBER;
    v_doctor_available NUMBER;
    e_patient_not_found EXCEPTION;
    e_doctor_not_found EXCEPTION;
    e_doctor_not_available EXCEPTION;
BEGIN
    -- Validate patient exists
    SELECT COUNT(*) INTO v_patient_exists 
    FROM patients WHERE patient_id = p_patient_id AND status = 'ACTIVE';
    
    IF v_patient_exists = 0 THEN
        RAISE e_patient_not_found;
    END IF;
    
    -- Validate doctor exists
    SELECT COUNT(*) INTO v_doctor_exists 
    FROM doctors WHERE doctor_id = p_doctor_id AND status = 'ACTIVE';
    
    IF v_doctor_exists = 0 THEN
        RAISE e_doctor_not_found;
    END IF;
    
    -- Check doctor availability (max 5 patients per day)
    SELECT COUNT(*) INTO v_doctor_available
    FROM appointments 
    WHERE doctor_id = p_doctor_id 
    AND appointment_date = p_admission_date
    AND status IN ('SCHEDULED', 'COMPLETED');
    
    IF v_doctor_available >= 5 THEN
        RAISE e_doctor_not_available;
    END IF;
    
    -- Create admission record
    INSERT INTO patient_admissions VALUES (
        admission_seq.NEXTVAL, p_patient_id, p_doctor_id, p_admission_date,
        p_diagnosis, p_treatment_plan, p_estimated_cost, 'ADMITTED', SYSDATE
    ) RETURNING admission_id INTO p_admission_id;
    
    -- Log the admission
    INSERT INTO system_audit_log VALUES (
        log_seq.NEXTVAL, 'PATIENT_ADMISSION', p_patient_id, 
        'Patient admitted with ID: ' || p_admission_id, SYSDATE, USER
    );
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Patient admission successful. Admission ID: ' || p_admission_id);
    
EXCEPTION
    WHEN e_patient_not_found THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(-20001, 'Patient not found or inactive');
    WHEN e_doctor_not_found THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(-20002, 'Doctor not found or inactive');
    WHEN e_doctor_not_available THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(-20003, 'Doctor not available - maximum patients reached for the day');
    WHEN OTHERS THEN
        ROLLBACK;
        INSERT INTO error_log VALUES (
            error_seq.NEXTVAL, 'comprehensive_patient_admission', 
            SQLCODE, SQLERRM, SYSDATE, USER
        );
        COMMIT;
        RAISE_APPLICATION_ERROR(-20999, 'Unexpected error during admission: ' || SQLERRM);
END comprehensive_patient_admission;
/

-- Create supporting tables for advanced procedures
CREATE TABLE patient_admissions (
    admission_id NUMBER PRIMARY KEY,
    patient_id NUMBER REFERENCES patients(patient_id),
    doctor_id NUMBER REFERENCES doctors(doctor_id),
    admission_date DATE,
    diagnosis VARCHAR2(500),
    treatment_plan VARCHAR2(1000),
    estimated_cost NUMBER(10,2),
    status VARCHAR2(20),
    created_date DATE
);

CREATE TABLE system_audit_log (
    log_id NUMBER PRIMARY KEY,
    action_type VARCHAR2(50),
    entity_id NUMBER,
    description VARCHAR2(500),
    action_date DATE,
    performed_by VARCHAR2(50)
);

CREATE TABLE error_log (
    error_id NUMBER PRIMARY KEY,
    procedure_name VARCHAR2(100),
    error_code NUMBER,
    error_message VARCHAR2(500),
    error_date DATE,
    user_name VARCHAR2(50)
);

CREATE SEQUENCE admission_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE log_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE error_seq START WITH 1 INCREMENT BY 1;

-- =====================================================
-- 6. ADVANCED FUNCTIONS with Complex Logic
-- =====================================================

-- Function to calculate patient risk score based on multiple factors
CREATE OR REPLACE FUNCTION calculate_patient_risk_score(p_patient_id NUMBER)
RETURN NUMBER
IS
    v_age NUMBER;
    v_chronic_conditions NUMBER;
    v_recent_visits NUMBER;
    v_outstanding_amount NUMBER;
    v_risk_score NUMBER := 0;
BEGIN
    -- Get patient age
    SELECT calculate_age(date_of_birth) INTO v_age
    FROM patients WHERE patient_id = p_patient_id;
    
    -- Count chronic conditions (diabetes, hypertension, heart disease)
    SELECT COUNT(DISTINCT UPPER(diagnosis)) INTO v_chronic_conditions
    FROM medical_records 
    WHERE patient_id = p_patient_id
    AND (UPPER(diagnosis) LIKE '%DIABETES%' 
         OR UPPER(diagnosis) LIKE '%HYPERTENSION%' 
         OR UPPER(diagnosis) LIKE '%CARDIAC%'
         OR UPPER(diagnosis) LIKE '%HEART%');
    
    -- Count recent visits (last 6 months)
    SELECT COUNT(*) INTO v_recent_visits
    FROM appointments 
    WHERE patient_id = p_patient_id 
    AND appointment_date >= SYSDATE - 180
    AND status = 'COMPLETED';
    
    -- Get outstanding amount
    v_outstanding_amount := get_outstanding_balance(p_patient_id);
    
    -- Calculate risk score
    v_risk_score := v_risk_score + (v_age * 0.1);  -- Age factor
    v_risk_score := v_risk_score + (v_chronic_conditions * 15);  -- Chronic conditions
    v_risk_score := v_risk_score + (v_recent_visits * 2);  -- Frequent visits
    v_risk_score := v_risk_score + (v_outstanding_amount / 1000);  -- Financial risk
    
    RETURN ROUND(v_risk_score, 2);
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 0;
    WHEN OTHERS THEN
        RETURN -1;
END calculate_patient_risk_score;
/

-- =====================================================
-- 7. ADVANCED CURSOR OPERATIONS with Bulk Processing
-- =====================================================

-- Cursor procedure for bulk data processing and reporting
CREATE OR REPLACE PROCEDURE generate_comprehensive_hospital_report AS
    -- Cursor for department-wise statistics
    CURSOR dept_cursor IS
        SELECT d.dept_name, d.head_doctor, d.location,
               COUNT(DISTINCT doc.doctor_id) as doctor_count,
               COUNT(DISTINCT a.patient_id) as patient_count,
               NVL(SUM(b.total_amount), 0) as revenue
        FROM departments d
        LEFT JOIN doctors doc ON d.dept_id = doc.dept_id AND doc.status = 'ACTIVE'
        LEFT JOIN appointments a ON doc.doctor_id = a.doctor_id AND a.status = 'COMPLETED'
        LEFT JOIN billing b ON a.appointment_id = b.appointment_id AND b.payment_status = 'PAID'
        GROUP BY d.dept_id, d.dept_name, d.head_doctor, d.location
        ORDER BY revenue DESC;
    
    -- Cursor for high-risk patients
    CURSOR high_risk_cursor IS
        SELECT p.patient_id, p.first_name || ' ' || p.last_name as patient_name,
               calculate_patient_risk_score(p.patient_id) as risk_score,
               get_outstanding_balance(p.patient_id) as outstanding_balance
        FROM patients p
        WHERE p.status = 'ACTIVE'
        AND calculate_patient_risk_score(p.patient_id) > 50
        ORDER BY calculate_patient_risk_score(p.patient_id) DESC;
    
    -- Cursor for medication inventory alerts
    CURSOR medication_cursor IS
        SELECT m.med_name, m.stock_quantity, m.expiry_date,
               check_medication_expiry(m.med_id) as expiry_status,
               COUNT(pr.prescription_id) as usage_frequency
        FROM medications m
        LEFT JOIN prescriptions pr ON m.med_id = pr.med_id
        WHERE m.stock_quantity < 100 OR check_medication_expiry(m.med_id) != 'VALID'
        GROUP BY m.med_id, m.med_name, m.stock_quantity, m.expiry_date
        ORDER BY m.stock_quantity ASC;
    
    TYPE dept_array IS TABLE OF dept_cursor%ROWTYPE;
    TYPE patient_array IS TABLE OF high_risk_cursor%ROWTYPE;
    TYPE med_array IS TABLE OF medication_cursor%ROWTYPE;
    
    v_dept_data dept_array;
    v_patient_data patient_array;
    v_med_data med_array;
    
    v_total_revenue NUMBER := 0;
    v_total_patients NUMBER := 0;
    
BEGIN
    DBMS_OUTPUT.PUT_LINE('========================================');
    DBMS_OUTPUT.PUT_LINE('COMPREHENSIVE HOSPITAL MANAGEMENT REPORT');
    DBMS_OUTPUT.PUT_LINE('Generated on: ' || TO_CHAR(SYSDATE, 'DD-MON-YYYY HH24:MI:SS'));
    DBMS_OUTPUT.PUT_LINE('========================================');
    
    -- Department-wise analysis using bulk collect
    OPEN dept_cursor;
    FETCH dept_cursor BULK COLLECT INTO v_dept_data;
    CLOSE dept_cursor;
    
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('DEPARTMENT PERFORMANCE ANALYSIS:');
    DBMS_OUTPUT.PUT_LINE('--------------------------------');
    
    FOR i IN 1..v_dept_data.COUNT LOOP
        DBMS_OUTPUT.PUT_LINE('Department: ' || v_dept_data(i).dept_name);
        DBMS_OUTPUT.PUT_LINE('Head: ' || v_dept_data(i).head_doctor);
        DBMS_OUTPUT.PUT_LINE('Location: ' || v_dept_data(i).location);
        DBMS_OUTPUT.PUT_LINE('Doctors: ' || v_dept_data(i).doctor_count);
        DBMS_OUTPUT.PUT_LINE('Patients Treated: ' || v_dept_data(i).patient_count);
        DBMS_OUTPUT.PUT_LINE('Revenue: ₹' || TO_CHAR(v_dept_data(i).revenue, '99,99,999.00'));
        DBMS_OUTPUT.PUT_LINE('---');
        
        v_total_revenue := v_total_revenue + v_dept_data(i).revenue;
        v_total_patients := v_total_patients + v_dept_data(i).patient_count;
    END LOOP;
    
    -- High-risk patients analysis
    OPEN high_risk_cursor;
    FETCH high_risk_cursor BULK COLLECT INTO v_patient_data;
    CLOSE high_risk_cursor;
    
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('HIGH-RISK PATIENTS ALERT:');
    DBMS_OUTPUT.PUT_LINE('-------------------------');
    
    FOR i IN 1..v_patient_data.COUNT LOOP
        DBMS_OUTPUT.PUT_LINE('Patient: ' || v_patient_data(i).patient_name);
        DBMS_OUTPUT.PUT_LINE('Risk Score: ' || v_patient_data(i).risk_score);
        DBMS_OUTPUT.PUT_LINE('Outstanding: ₹' || v_patient_data(i).outstanding_balance);
        DBMS_OUTPUT.PUT_LINE('---');
    END LOOP;
    
    -- Medication inventory alerts
    OPEN medication_cursor;
    FETCH medication_cursor BULK COLLECT INTO v_med_data;
    CLOSE medication_cursor;
    
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('MEDICATION INVENTORY ALERTS:');
    DBMS_OUTPUT.PUT_LINE('----------------------------');
    
    FOR i IN 1..v_med_data.COUNT LOOP
        DBMS_OUTPUT.PUT_LINE('Medication: ' || v_med_data(i).med_name);
        DBMS_OUTPUT.PUT_LINE('Stock: ' || v_med_data(i).stock_quantity);
        DBMS_OUTPUT.PUT_LINE('Status: ' || v_med_data(i).expiry_status);
        DBMS_OUTPUT.PUT_LINE('Usage Frequency: ' || v_med_data(i).usage_frequency);
        DBMS_OUTPUT.PUT_LINE('---');
    END LOOP;
    
    -- Summary statistics
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('HOSPITAL SUMMARY:');
    DBMS_OUTPUT.PUT_LINE('----------------');
    DBMS_OUTPUT.PUT_LINE('Total Revenue: ₹' || TO_CHAR(v_total_revenue, '99,99,999.00'));
    DBMS_OUTPUT.PUT_LINE('Total Patients Treated: ' || v_total_patients);
    DBMS_OUTPUT.PUT_LINE('High-Risk Patients: ' || v_patient_data.COUNT);
    DBMS_OUTPUT.PUT_LINE('Inventory Alerts: ' || v_med_data.COUNT);
    
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error generating report: ' || SQLERRM);
        IF dept_cursor%ISOPEN THEN CLOSE dept_cursor; END IF;
        IF high_risk_cursor%ISOPEN THEN CLOSE high_risk_cursor; END IF;
        IF medication_cursor%ISOPEN THEN CLOSE medication_cursor; END IF;
END generate_comprehensive_hospital_report;
/

-- =====================================================
-- 8. COMPLEX QUERIES with Advanced SQL Features
-- =====================================================

-- Query with window functions, CTEs, and advanced analytics
WITH patient_visit_analysis AS (
    SELECT 
        p.patient_id,
        p.first_name || ' ' || p.last_name AS patient_name,
        COUNT(a.appointment_id) AS total_visits,
        SUM(b.total_amount) AS total_spent,
        AVG(b.total_amount) OVER (PARTITION BY p.patient_id) AS avg_bill_amount,
        ROW_NUMBER() OVER (ORDER BY SUM(b.total_amount) DESC) AS spending_rank,
        DENSE_RANK() OVER (ORDER BY COUNT(a.appointment_id) DESC) AS visit_rank,
        LAG(a.appointment_date) OVER (PARTITION BY p.patient_id ORDER BY a.appointment_date) AS prev_visit,
        LEAD(a.appointment_date) OVER (PARTITION BY p.patient_id ORDER BY a.appointment_date) AS next_visit
    FROM patients p
    LEFT JOIN appointments a ON p.patient_id = a.patient_id
    LEFT JOIN billing b ON a.appointment_id = b.appointment_id AND b.payment_status = 'PAID'
    WHERE p.status = 'ACTIVE'
    GROUP BY p.patient_id, p.first_name, p.last_name, a.appointment_date
),
department_performance AS (
    SELECT 
        d.dept_name,
        COUNT(DISTINCT doc.doctor_id) AS doctor_count,
        COUNT(DISTINCT a.patient_id) AS unique_patients,
        SUM(b.total_amount) AS dept_revenue,
        PERCENT_RANK() OVER (ORDER BY SUM(b.total_amount)) AS revenue_percentile
    FROM departments d
    JOIN doctors doc ON d.dept_id = doc.dept_id
    JOIN appointments a ON doc.doctor_id = a.doctor_id
    JOIN billing b ON a.appointment_id = b.appointment_id AND b.payment_status = 'PAID'
    GROUP BY d.dept_id, d.dept_name
)
SELECT 
    pva.patient_name,
    pva.total_visits,
    pva.total_spent,
    pva.spending_rank,
    pva.visit_rank,
    dp.dept_name,
    dp.revenue_percentile
FROM patient_visit_analysis pva
JOIN appointments a ON pva.patient_id = a.patient_id
JOIN doctors doc ON a.doctor_id = doc.doctor_id
JOIN department_performance dp ON doc.dept_id = (
    SELECT dept_id FROM departments WHERE dept_name = dp.dept_name
)
WHERE pva.spending_rank <= 10
ORDER BY pva.spending_rank;

COMMIT;