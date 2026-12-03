-- Complex Queries with Joins and Aggregate Functions
-- Hospital Management System

-- Query 1: Patient Details with Last Visit and Outstanding Balance
SELECT 
    p.patient_id,
    p.first_name || ' ' || p.last_name AS patient_name,
    calculate_age(p.date_of_birth) AS age,
    p.blood_group,
    p.phone,
    get_last_visit_date(p.patient_id) AS last_visit,
    get_outstanding_balance(p.patient_id) AS outstanding_balance,
    COUNT(a.appointment_id) AS total_appointments
FROM patients p
LEFT JOIN appointments a ON p.patient_id = a.patient_id
WHERE p.status = 'ACTIVE'
GROUP BY p.patient_id, p.first_name, p.last_name, p.date_of_birth, 
         p.blood_group, p.phone
ORDER BY outstanding_balance DESC;

-- Query 2: Doctor Performance Analysis with Revenue
SELECT 
    d.doctor_id,
    d.first_name || ' ' || d.last_name AS doctor_name,
    d.specialization,
    dept.dept_name,
    COUNT(DISTINCT a.patient_id) AS unique_patients,
    COUNT(a.appointment_id) AS total_appointments,
    SUM(CASE WHEN a.status = 'COMPLETED' THEN 1 ELSE 0 END) AS completed_appointments,
    ROUND(SUM(CASE WHEN a.status = 'COMPLETED' THEN 1 ELSE 0 END) * 100.0 / 
          NULLIF(COUNT(a.appointment_id), 0), 2) AS completion_rate,
    NVL(SUM(b.consultation_fee), 0) AS total_revenue,
    ROUND(NVL(SUM(b.consultation_fee), 0) / 
          NULLIF(SUM(CASE WHEN a.status = 'COMPLETED' THEN 1 ELSE 0 END), 0), 2) AS avg_revenue_per_visit
FROM doctors d
JOIN departments dept ON d.dept_id = dept.dept_id
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
LEFT JOIN billing b ON a.appointment_id = b.appointment_id AND b.payment_status = 'PAID'
WHERE d.status = 'ACTIVE'
GROUP BY d.doctor_id, d.first_name, d.last_name, d.specialization, dept.dept_name
ORDER BY total_revenue DESC;

-- Query 3: Department-wise Statistics
SELECT 
    dept.dept_name,
    dept.location,
    COUNT(DISTINCT d.doctor_id) AS total_doctors,
    COUNT(DISTINCT a.patient_id) AS patients_treated,
    COUNT(a.appointment_id) AS total_appointments,
    SUM(CASE WHEN a.status = 'COMPLETED' THEN 1 ELSE 0 END) AS completed_appointments,
    NVL(SUM(b.total_amount), 0) AS department_revenue,
    ROUND(AVG(b.total_amount), 2) AS avg_bill_amount
FROM departments dept
LEFT JOIN doctors d ON dept.dept_id = d.dept_id AND d.status = 'ACTIVE'
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
LEFT JOIN billing b ON a.appointment_id = b.appointment_id AND b.payment_status = 'PAID'
GROUP BY dept.dept_id, dept.dept_name, dept.location
ORDER BY department_revenue DESC;

-- Query 4: Monthly Revenue Analysis
SELECT 
    TO_CHAR(b.bill_date, 'YYYY-MM') AS month_year,
    COUNT(DISTINCT b.patient_id) AS unique_patients,
    COUNT(b.bill_id) AS total_bills,
    SUM(b.consultation_fee) AS consultation_revenue,
    SUM(b.medication_cost) AS medication_revenue,
    SUM(b.procedure_cost) AS procedure_revenue,
    SUM(b.total_amount) AS total_revenue,
    ROUND(AVG(b.total_amount), 2) AS avg_bill_amount
FROM billing b
WHERE b.payment_status = 'PAID'
AND b.bill_date >= ADD_MONTHS(SYSDATE, -12)
GROUP BY TO_CHAR(b.bill_date, 'YYYY-MM')
ORDER BY month_year DESC;

-- Query 5: Patient Medical History with Prescriptions
SELECT 
    p.patient_id,
    p.first_name || ' ' || p.last_name AS patient_name,
    mr.visit_date,
    d.first_name || ' ' || d.last_name AS doctor_name,
    d.specialization,
    mr.diagnosis,
    mr.treatment,
    COUNT(pr.prescription_id) AS prescription_count,
    LISTAGG(m.med_name, ', ') WITHIN GROUP (ORDER BY m.med_name) AS medications
FROM patients p
JOIN medical_records mr ON p.patient_id = mr.patient_id
JOIN doctors d ON mr.doctor_id = d.doctor_id
LEFT JOIN prescriptions pr ON mr.record_id = pr.record_id
LEFT JOIN medications m ON pr.med_id = m.med_id
WHERE p.patient_id = 10000001  -- Specific patient
GROUP BY p.patient_id, p.first_name, p.last_name, mr.record_id, mr.visit_date,
         d.first_name, d.last_name, d.specialization, mr.diagnosis, mr.treatment
ORDER BY mr.visit_date DESC;

-- Query 6: Medication Usage and Stock Analysis
SELECT 
    m.med_id,
    m.med_name,
    m.category,
    m.stock_quantity,
    m.unit_price,
    COUNT(pr.prescription_id) AS times_prescribed,
    SUM(pr.quantity) AS total_quantity_prescribed,
    ROUND(m.stock_quantity * m.unit_price, 2) AS stock_value,
    check_medication_expiry(m.med_id) AS expiry_status,
    CASE 
        WHEN m.stock_quantity < 50 THEN 'LOW_STOCK'
        WHEN m.stock_quantity < 100 THEN 'MEDIUM_STOCK'
        ELSE 'GOOD_STOCK'
    END AS stock_status
FROM medications m
LEFT JOIN prescriptions pr ON m.med_id = pr.med_id
GROUP BY m.med_id, m.med_name, m.category, m.stock_quantity, m.unit_price
ORDER BY times_prescribed DESC, stock_quantity ASC;

-- Query 7: Appointment Analysis by Time Slots
SELECT 
    SUBSTR(a.appointment_time, 1, 2) AS hour_slot,
    COUNT(*) AS total_appointments,
    COUNT(CASE WHEN a.status = 'COMPLETED' THEN 1 END) AS completed,
    COUNT(CASE WHEN a.status = 'CANCELLED' THEN 1 END) AS cancelled,
    COUNT(CASE WHEN a.status = 'NO_SHOW' THEN 1 END) AS no_shows,
    ROUND(COUNT(CASE WHEN a.status = 'COMPLETED' THEN 1 END) * 100.0 / COUNT(*), 2) AS completion_rate
FROM appointments a
WHERE a.appointment_date >= TRUNC(SYSDATE) - 30  -- Last 30 days
GROUP BY SUBSTR(a.appointment_time, 1, 2)
ORDER BY hour_slot;

-- Query 8: Patient Demographics and Health Statistics
SELECT 
    p.gender,
    CASE 
        WHEN calculate_age(p.date_of_birth) < 18 THEN 'Under 18'
        WHEN calculate_age(p.date_of_birth) BETWEEN 18 AND 35 THEN '18-35'
        WHEN calculate_age(p.date_of_birth) BETWEEN 36 AND 55 THEN '36-55'
        WHEN calculate_age(p.date_of_birth) BETWEEN 56 AND 70 THEN '56-70'
        ELSE 'Over 70'
    END AS age_group,
    p.blood_group,
    COUNT(*) AS patient_count,
    COUNT(DISTINCT a.appointment_id) AS total_visits,
    ROUND(AVG(b.total_amount), 2) AS avg_spending
FROM patients p
LEFT JOIN appointments a ON p.patient_id = a.patient_id AND a.status = 'COMPLETED'
LEFT JOIN billing b ON a.appointment_id = b.appointment_id AND b.payment_status = 'PAID'
WHERE p.status = 'ACTIVE'
GROUP BY p.gender, 
         CASE 
             WHEN calculate_age(p.date_of_birth) < 18 THEN 'Under 18'
             WHEN calculate_age(p.date_of_birth) BETWEEN 18 AND 35 THEN '18-35'
             WHEN calculate_age(p.date_of_birth) BETWEEN 36 AND 55 THEN '36-55'
             WHEN calculate_age(p.date_of_birth) BETWEEN 56 AND 70 THEN '56-70'
             ELSE 'Over 70'
         END,
         p.blood_group
ORDER BY patient_count DESC;

-- Query 9: Top Diagnoses and Treatment Patterns
SELECT 
    mr.diagnosis,
    COUNT(*) AS frequency,
    COUNT(DISTINCT mr.patient_id) AS unique_patients,
    COUNT(DISTINCT mr.doctor_id) AS doctors_involved,
    ROUND(AVG(b.total_amount), 2) AS avg_treatment_cost,
    LISTAGG(DISTINCT d.specialization, ', ') WITHIN GROUP (ORDER BY d.specialization) AS specializations
FROM medical_records mr
JOIN doctors d ON mr.doctor_id = d.doctor_id
LEFT JOIN appointments a ON mr.patient_id = a.patient_id AND mr.doctor_id = a.doctor_id
LEFT JOIN billing b ON a.appointment_id = b.appointment_id AND b.payment_status = 'PAID'
WHERE mr.diagnosis IS NOT NULL
GROUP BY mr.diagnosis
HAVING COUNT(*) >= 2  -- Only show diagnoses that appear more than once
ORDER BY frequency DESC;

-- Query 10: Financial Summary with Payment Analysis
SELECT 
    TO_CHAR(SYSDATE, 'YYYY') AS current_year,
    COUNT(DISTINCT p.patient_id) AS total_active_patients,
    COUNT(DISTINCT d.doctor_id) AS total_active_doctors,
    COUNT(b.bill_id) AS total_bills_generated,
    SUM(CASE WHEN b.payment_status = 'PAID' THEN b.total_amount ELSE 0 END) AS total_revenue,
    SUM(CASE WHEN b.payment_status = 'PENDING' THEN b.total_amount ELSE 0 END) AS pending_payments,
    SUM(CASE WHEN b.payment_status = 'PARTIAL' THEN b.total_amount ELSE 0 END) AS partial_payments,
    ROUND(SUM(CASE WHEN b.payment_status = 'PAID' THEN b.total_amount ELSE 0 END) / 
          NULLIF(COUNT(CASE WHEN b.payment_status = 'PAID' THEN 1 END), 0), 2) AS avg_paid_bill,
    ROUND(SUM(CASE WHEN b.payment_status = 'PAID' THEN b.total_amount ELSE 0 END) * 100.0 / 
          NULLIF(SUM(b.total_amount), 0), 2) AS collection_rate
FROM patients p
CROSS JOIN doctors d
LEFT JOIN billing b ON p.patient_id = b.patient_id
WHERE p.status = 'ACTIVE' AND d.status = 'ACTIVE'
AND (b.bill_date IS NULL OR EXTRACT(YEAR FROM b.bill_date) = EXTRACT(YEAR FROM SYSDATE));