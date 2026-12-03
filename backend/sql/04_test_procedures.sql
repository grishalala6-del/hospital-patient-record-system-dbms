-- Test Script for Hospital Management System Procedures and Functions
-- Execute these to demonstrate all DBMS concepts

-- Test 1: Register a new patient using stored procedure
DECLARE
    v_patient_id NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== TESTING PATIENT REGISTRATION ===');
    
    register_patient(
        'Alice', 'Williams', DATE '1985-03-20', 'F',
        '555-9999', 'alice.williams@email.com', '999 Test Ave, City',
        'Bob Williams', '555-9998', 'A+', v_patient_id
    );
    
    DBMS_OUTPUT.PUT_LINE('New Patient ID: ' || v_patient_id);
END;
/

-- Test 2: Schedule an appointment using stored procedure
DECLARE
    v_appointment_id NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== TESTING APPOINTMENT SCHEDULING ===');
    
    schedule_appointment(
        10000001, 1001, DATE '2024-02-01', '10:00',
        'Regular checkup', v_appointment_id
    );
    
    DBMS_OUTPUT.PUT_LINE('New Appointment ID: ' || v_appointment_id);
END;
/

-- Test 3: Add medical record using stored procedure
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== TESTING MEDICAL RECORD CREATION ===');
    
    add_medical_record(
        10000001, 1001, 'Hypertension', 'High blood pressure, headaches',
        'Prescribed Lisinopril, lifestyle changes', 'BP: 150/95, HR: 88',
        DATE '2024-03-01', 'CONSULTATION'
    );
END;
/

-- Test 4: Generate bill using stored procedure
DECLARE
    v_bill_id NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== TESTING BILL GENERATION ===');
    
    generate_bill(10000001, 1, 200.00, 25.50, 0.00, v_bill_id);
    
    DBMS_OUTPUT.PUT_LINE('New Bill ID: ' || v_bill_id);
END;
/

-- Test 5: Update payment status
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== TESTING PAYMENT UPDATE ===');
    
    update_payment_status(1, 'PAID', 'Credit Card');
END;
/

-- Test 6: Test all functions
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== TESTING FUNCTIONS ===');
    DBMS_OUTPUT.PUT_LINE('');
    
    -- Test age calculation
    DBMS_OUTPUT.PUT_LINE('Patient Age: ' || calculate_age(DATE '1985-05-15'));
    
    -- Test doctor patient count
    DBMS_OUTPUT.PUT_LINE('Doctor 1001 Patient Count: ' || get_doctor_patient_count(1001));
    
    -- Test revenue calculation
    DBMS_OUTPUT.PUT_LINE('Monthly Revenue: $' || calculate_revenue(DATE '2024-01-01', DATE '2024-01-31'));
    
    -- Test last visit date
    DBMS_OUTPUT.PUT_LINE('Last Visit Date: ' || TO_CHAR(get_last_visit_date(10000001), 'DD-MON-YYYY'));
    
    -- Test medication expiry
    DBMS_OUTPUT.PUT_LINE('Medication 1 Status: ' || check_medication_expiry(1));
    
    -- Test department stats
    DBMS_OUTPUT.PUT_LINE('Department 1 Stats: ' || get_department_stats(1));
    
    -- Test doctor revenue
    DBMS_OUTPUT.PUT_LINE('Doctor Monthly Revenue: $' || calculate_doctor_revenue(1001, 1, 2024));
    
    -- Test outstanding balance
    DBMS_OUTPUT.PUT_LINE('Patient Outstanding Balance: $' || get_outstanding_balance(10000001));
END;
/

-- Test 7: Generate reports using cursors
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== TESTING CURSOR REPORTS ===');
    DBMS_OUTPUT.PUT_LINE('');
    
    -- Generate doctor monthly report
    generate_doctor_monthly_report(1, 2024);
    DBMS_OUTPUT.PUT_LINE('');
    
    -- Generate patient history
    generate_patient_history(10000001);
    DBMS_OUTPUT.PUT_LINE('');
    
    -- Generate inventory report
    generate_inventory_report();
    DBMS_OUTPUT.PUT_LINE('');
    
    -- Generate outstanding bills report
    generate_outstanding_bills_report();
END;
/

-- Test 8: Complex queries with joins and aggregates
DBMS_OUTPUT.PUT_LINE('=== TESTING COMPLEX QUERIES ===');

-- Query 1: Patient summary with age and visits
SELECT 
    p.patient_id,
    p.first_name || ' ' || p.last_name AS patient_name,
    calculate_age(p.date_of_birth) AS age,
    p.blood_group,
    COUNT(a.appointment_id) AS total_appointments,
    get_outstanding_balance(p.patient_id) AS outstanding_balance
FROM patients p
LEFT JOIN appointments a ON p.patient_id = a.patient_id
WHERE p.status = 'ACTIVE'
GROUP BY p.patient_id, p.first_name, p.last_name, p.date_of_birth, p.blood_group
ORDER BY total_appointments DESC;

-- Query 2: Doctor performance with revenue
SELECT 
    d.doctor_id,
    d.first_name || ' ' || d.last_name AS doctor_name,
    d.specialization,
    get_doctor_patient_count(d.doctor_id) AS unique_patients,
    COUNT(a.appointment_id) AS total_appointments,
    NVL(SUM(b.consultation_fee), 0) AS total_revenue
FROM doctors d
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
LEFT JOIN billing b ON a.appointment_id = b.appointment_id AND b.payment_status = 'PAID'
WHERE d.status = 'ACTIVE'
GROUP BY d.doctor_id, d.first_name, d.last_name, d.specialization
ORDER BY total_revenue DESC;

-- Query 3: Department statistics
SELECT 
    dept.dept_name,
    COUNT(DISTINCT d.doctor_id) AS total_doctors,
    COUNT(DISTINCT a.patient_id) AS patients_treated,
    NVL(SUM(b.total_amount), 0) AS department_revenue
FROM departments dept
LEFT JOIN doctors d ON dept.dept_id = d.dept_id AND d.status = 'ACTIVE'
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
LEFT JOIN billing b ON a.appointment_id = b.appointment_id AND b.payment_status = 'PAID'
GROUP BY dept.dept_id, dept.dept_name
ORDER BY department_revenue DESC;

-- Query 4: Medication usage analysis
SELECT 
    m.med_name,
    m.category,
    m.stock_quantity,
    COUNT(pr.prescription_id) AS times_prescribed,
    SUM(pr.quantity) AS total_quantity_used,
    check_medication_expiry(m.med_id) AS expiry_status
FROM medications m
LEFT JOIN prescriptions pr ON m.med_id = pr.med_id
GROUP BY m.med_id, m.med_name, m.category, m.stock_quantity
ORDER BY times_prescribed DESC;

-- Test 9: Demonstrate transaction handling
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== TESTING TRANSACTION HANDLING ===');
    
    -- Start a transaction
    SAVEPOINT before_test;
    
    -- Insert test data
    INSERT INTO patients VALUES (
        patient_seq.NEXTVAL, 'Test', 'Patient', DATE '1990-01-01', 'M',
        '555-TEST', 'test@test.com', 'Test Address', 'Test Contact', '555-0000',
        'O+', SYSDATE, 'ACTIVE'
    );
    
    DBMS_OUTPUT.PUT_LINE('Test patient inserted');
    
    -- Rollback the transaction
    ROLLBACK TO before_test;
    
    DBMS_OUTPUT.PUT_LINE('Transaction rolled back successfully');
END;
/

-- Test 10: Demonstrate error handling
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== TESTING ERROR HANDLING ===');
    
    -- Try to schedule appointment with invalid doctor
    DECLARE
        v_appointment_id NUMBER;
    BEGIN
        schedule_appointment(10000001, 9999, SYSDATE, '10:00', 'Test', v_appointment_id);
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error caught: ' || SQLERRM);
    END;
    
    -- Try to register patient with duplicate phone
    DECLARE
        v_patient_id NUMBER;
    BEGIN
        register_patient('Duplicate', 'Patient', DATE '1990-01-01', 'M',
                        '555-2001', 'dup@test.com', 'Test', 'Test', '555-0000',
                        'O+', v_patient_id);
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error caught: ' || SQLERRM);
    END;
END;
/

COMMIT;

DBMS_OUTPUT.PUT_LINE('=== ALL TESTS COMPLETED SUCCESSFULLY ===');