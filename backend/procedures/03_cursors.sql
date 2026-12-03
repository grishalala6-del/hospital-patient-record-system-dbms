-- PL/SQL Cursors for Hospital Management System

-- Cursor Example 1: Generate Monthly Doctor Report
CREATE OR REPLACE PROCEDURE generate_doctor_monthly_report(
    p_month NUMBER,
    p_year NUMBER
) AS
    CURSOR doctor_cursor IS
        SELECT d.doctor_id, d.first_name, d.last_name, d.specialization,
               COUNT(a.appointment_id) as total_appointments,
               SUM(CASE WHEN a.status = 'COMPLETED' THEN 1 ELSE 0 END) as completed_appointments,
               NVL(SUM(b.consultation_fee), 0) as total_revenue
        FROM doctors d
        LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
            AND EXTRACT(MONTH FROM a.appointment_date) = p_month
            AND EXTRACT(YEAR FROM a.appointment_date) = p_year
        LEFT JOIN billing b ON a.appointment_id = b.appointment_id
            AND b.payment_status = 'PAID'
        WHERE d.status = 'ACTIVE'
        GROUP BY d.doctor_id, d.first_name, d.last_name, d.specialization
        ORDER BY total_revenue DESC;
        
    v_doctor_rec doctor_cursor%ROWTYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== MONTHLY DOCTOR REPORT FOR ' || p_month || '/' || p_year || ' ===');
    DBMS_OUTPUT.PUT_LINE('');
    
    OPEN doctor_cursor;
    LOOP
        FETCH doctor_cursor INTO v_doctor_rec;
        EXIT WHEN doctor_cursor%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('Doctor: ' || v_doctor_rec.first_name || ' ' || v_doctor_rec.last_name);
        DBMS_OUTPUT.PUT_LINE('Specialization: ' || v_doctor_rec.specialization);
        DBMS_OUTPUT.PUT_LINE('Total Appointments: ' || v_doctor_rec.total_appointments);
        DBMS_OUTPUT.PUT_LINE('Completed Appointments: ' || v_doctor_rec.completed_appointments);
        DBMS_OUTPUT.PUT_LINE('Revenue Generated: $' || v_doctor_rec.total_revenue);
        DBMS_OUTPUT.PUT_LINE('----------------------------------------');
    END LOOP;
    CLOSE doctor_cursor;
    
    DBMS_OUTPUT.PUT_LINE('Report generated successfully');
EXCEPTION
    WHEN OTHERS THEN
        IF doctor_cursor%ISOPEN THEN
            CLOSE doctor_cursor;
        END IF;
        RAISE_APPLICATION_ERROR(-20012, 'Error generating doctor report: ' || SQLERRM);
END generate_doctor_monthly_report;
/

-- Cursor Example 2: Patient Medical History Report
CREATE OR REPLACE PROCEDURE generate_patient_history(p_patient_id NUMBER) AS
    CURSOR patient_history_cursor IS
        SELECT mr.visit_date, mr.diagnosis, mr.symptoms, mr.treatment,
               d.first_name || ' ' || d.last_name as doctor_name,
               d.specialization,
               mr.record_type
        FROM medical_records mr
        JOIN doctors d ON mr.doctor_id = d.doctor_id
        WHERE mr.patient_id = p_patient_id
        ORDER BY mr.visit_date DESC;
        
    CURSOR prescription_cursor(p_record_id NUMBER) IS
        SELECT m.med_name, p.dosage, p.frequency, p.duration, p.instructions
        FROM prescriptions p
        JOIN medications m ON p.med_id = m.med_id
        WHERE p.record_id = p_record_id;
        
    v_patient_name VARCHAR2(100);
    v_history_rec patient_history_cursor%ROWTYPE;
    v_prescription_rec prescription_cursor%ROWTYPE;
    v_record_id NUMBER;
BEGIN
    -- Get patient name
    SELECT first_name || ' ' || last_name
    INTO v_patient_name
    FROM patients
    WHERE patient_id = p_patient_id;
    
    DBMS_OUTPUT.PUT_LINE('=== MEDICAL HISTORY FOR ' || v_patient_name || ' ===');
    DBMS_OUTPUT.PUT_LINE('');
    
    OPEN patient_history_cursor;
    LOOP
        FETCH patient_history_cursor INTO v_history_rec;
        EXIT WHEN patient_history_cursor%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('Visit Date: ' || TO_CHAR(v_history_rec.visit_date, 'DD-MON-YYYY'));
        DBMS_OUTPUT.PUT_LINE('Doctor: ' || v_history_rec.doctor_name || ' (' || v_history_rec.specialization || ')');
        DBMS_OUTPUT.PUT_LINE('Type: ' || v_history_rec.record_type);
        DBMS_OUTPUT.PUT_LINE('Diagnosis: ' || v_history_rec.diagnosis);
        DBMS_OUTPUT.PUT_LINE('Symptoms: ' || v_history_rec.symptoms);
        DBMS_OUTPUT.PUT_LINE('Treatment: ' || v_history_rec.treatment);
        DBMS_OUTPUT.PUT_LINE('----------------------------------------');
    END LOOP;
    CLOSE patient_history_cursor;
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Patient not found');
    WHEN OTHERS THEN
        IF patient_history_cursor%ISOPEN THEN
            CLOSE patient_history_cursor;
        END IF;
        RAISE_APPLICATION_ERROR(-20013, 'Error generating patient history: ' || SQLERRM);
END generate_patient_history;
/

-- Cursor Example 3: Medication Inventory Report
CREATE OR REPLACE PROCEDURE generate_inventory_report AS
    CURSOR inventory_cursor IS
        SELECT med_id, med_name, manufacturer, category, 
               stock_quantity, unit_price, expiry_date,
               (stock_quantity * unit_price) as total_value,
               check_medication_expiry(med_id) as expiry_status
        FROM medications
        ORDER BY 
            CASE check_medication_expiry(med_id)
                WHEN 'EXPIRED' THEN 1
                WHEN 'EXPIRING_SOON' THEN 2
                ELSE 3
            END,
            stock_quantity ASC;
            
    v_inventory_rec inventory_cursor%ROWTYPE;
    v_total_inventory_value NUMBER := 0;
    v_expired_count NUMBER := 0;
    v_expiring_soon_count NUMBER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== MEDICATION INVENTORY REPORT ===');
    DBMS_OUTPUT.PUT_LINE('');
    
    OPEN inventory_cursor;
    LOOP
        FETCH inventory_cursor INTO v_inventory_rec;
        EXIT WHEN inventory_cursor%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('Medication: ' || v_inventory_rec.med_name);
        DBMS_OUTPUT.PUT_LINE('Manufacturer: ' || v_inventory_rec.manufacturer);
        DBMS_OUTPUT.PUT_LINE('Category: ' || v_inventory_rec.category);
        DBMS_OUTPUT.PUT_LINE('Stock: ' || v_inventory_rec.stock_quantity);
        DBMS_OUTPUT.PUT_LINE('Unit Price: $' || v_inventory_rec.unit_price);
        DBMS_OUTPUT.PUT_LINE('Total Value: $' || v_inventory_rec.total_value);
        DBMS_OUTPUT.PUT_LINE('Expiry Date: ' || TO_CHAR(v_inventory_rec.expiry_date, 'DD-MON-YYYY'));
        DBMS_OUTPUT.PUT_LINE('Status: ' || v_inventory_rec.expiry_status);
        
        -- Update counters
        v_total_inventory_value := v_total_inventory_value + v_inventory_rec.total_value;
        
        IF v_inventory_rec.expiry_status = 'EXPIRED' THEN
            v_expired_count := v_expired_count + 1;
        ELSIF v_inventory_rec.expiry_status = 'EXPIRING_SOON' THEN
            v_expiring_soon_count := v_expiring_soon_count + 1;
        END IF;
        
        DBMS_OUTPUT.PUT_LINE('----------------------------------------');
    END LOOP;
    CLOSE inventory_cursor;
    
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('=== INVENTORY SUMMARY ===');
    DBMS_OUTPUT.PUT_LINE('Total Inventory Value: $' || v_total_inventory_value);
    DBMS_OUTPUT.PUT_LINE('Expired Medications: ' || v_expired_count);
    DBMS_OUTPUT.PUT_LINE('Medications Expiring Soon: ' || v_expiring_soon_count);
    
EXCEPTION
    WHEN OTHERS THEN
        IF inventory_cursor%ISOPEN THEN
            CLOSE inventory_cursor;
        END IF;
        RAISE_APPLICATION_ERROR(-20014, 'Error generating inventory report: ' || SQLERRM);
END generate_inventory_report;
/

-- Cursor Example 4: Outstanding Bills Report
CREATE OR REPLACE PROCEDURE generate_outstanding_bills_report AS
    CURSOR outstanding_cursor IS
        SELECT b.bill_id, b.patient_id, 
               p.first_name || ' ' || p.last_name as patient_name,
               p.phone, b.bill_date, b.total_amount, b.payment_status,
               TRUNC(SYSDATE - b.bill_date) as days_outstanding
        FROM billing b
        JOIN patients p ON b.patient_id = p.patient_id
        WHERE b.payment_status IN ('PENDING', 'PARTIAL')
        ORDER BY b.bill_date ASC;
        
    v_outstanding_rec outstanding_cursor%ROWTYPE;
    v_total_outstanding NUMBER := 0;
    v_count NUMBER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=== OUTSTANDING BILLS REPORT ===');
    DBMS_OUTPUT.PUT_LINE('');
    
    OPEN outstanding_cursor;
    LOOP
        FETCH outstanding_cursor INTO v_outstanding_rec;
        EXIT WHEN outstanding_cursor%NOTFOUND;
        
        v_count := v_count + 1;
        v_total_outstanding := v_total_outstanding + v_outstanding_rec.total_amount;
        
        DBMS_OUTPUT.PUT_LINE('Bill ID: ' || v_outstanding_rec.bill_id);
        DBMS_OUTPUT.PUT_LINE('Patient: ' || v_outstanding_rec.patient_name);
        DBMS_OUTPUT.PUT_LINE('Phone: ' || v_outstanding_rec.phone);
        DBMS_OUTPUT.PUT_LINE('Bill Date: ' || TO_CHAR(v_outstanding_rec.bill_date, 'DD-MON-YYYY'));
        DBMS_OUTPUT.PUT_LINE('Amount: $' || v_outstanding_rec.total_amount);
        DBMS_OUTPUT.PUT_LINE('Status: ' || v_outstanding_rec.payment_status);
        DBMS_OUTPUT.PUT_LINE('Days Outstanding: ' || v_outstanding_rec.days_outstanding);
        DBMS_OUTPUT.PUT_LINE('----------------------------------------');
    END LOOP;
    CLOSE outstanding_cursor;
    
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('=== SUMMARY ===');
    DBMS_OUTPUT.PUT_LINE('Total Outstanding Bills: ' || v_count);
    DBMS_OUTPUT.PUT_LINE('Total Outstanding Amount: $' || v_total_outstanding);
    
EXCEPTION
    WHEN OTHERS THEN
        IF outstanding_cursor%ISOPEN THEN
            CLOSE outstanding_cursor;
        END IF;
        RAISE_APPLICATION_ERROR(-20015, 'Error generating outstanding bills report: ' || SQLERRM);
END generate_outstanding_bills_report;
/