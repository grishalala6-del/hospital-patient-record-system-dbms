-- Complete SQL Features Demonstration for Indian Hospital System
-- Every SQL concept and advanced feature implementation

-- =====================================================
-- 1. SUBQUERIES - All Types (Scalar, Row, Table)
-- =====================================================

-- Scalar Subquery: Find patients with above-average bills
SELECT p.first_name || ' ' || p.last_name as patient_name,
       b.total_amount,
       (SELECT AVG(total_amount) FROM billing WHERE payment_status = 'PAID') as avg_bill
FROM patients p
JOIN billing b ON p.patient_id = b.patient_id
WHERE b.total_amount > (SELECT AVG(total_amount) FROM billing WHERE payment_status = 'PAID')
ORDER BY b.total_amount DESC;

-- Correlated Subquery: Doctors with above-department-average revenue
SELECT d.first_name || ' ' || d.last_name as doctor_name,
       d.specialization,
       dept.dept_name,
       (SELECT SUM(b.consultation_fee) 
        FROM appointments a 
        JOIN billing b ON a.appointment_id = b.appointment_id 
        WHERE a.doctor_id = d.doctor_id AND b.payment_status = 'PAID') as doctor_revenue
FROM doctors d
JOIN departments dept ON d.dept_id = dept.dept_id
WHERE (SELECT SUM(b.consultation_fee) 
       FROM appointments a 
       JOIN billing b ON a.appointment_id = b.appointment_id 
       WHERE a.doctor_id = d.doctor_id AND b.payment_status = 'PAID') > 
      (SELECT AVG(dept_revenue) FROM (
          SELECT SUM(b.consultation_fee) as dept_revenue
          FROM doctors d2
          JOIN appointments a2 ON d2.doctor_id = a2.doctor_id
          JOIN billing b ON a2.appointment_id = b.appointment_id
          WHERE d2.dept_id = d.dept_id AND b.payment_status = 'PAID'
          GROUP BY d2.doctor_id
      ));

-- EXISTS Subquery: Patients with multiple visits
SELECT p.patient_id, p.first_name || ' ' || p.last_name as patient_name
FROM patients p
WHERE EXISTS (
    SELECT 1 FROM appointments a1
    WHERE a1.patient_id = p.patient_id
    AND EXISTS (
        SELECT 1 FROM appointments a2
        WHERE a2.patient_id = p.patient_id
        AND a2.appointment_id != a1.appointment_id
    )
);

