# Hospital Management System - Setup Guide

## Prerequisites
- Oracle Database 11g or higher
- Web browser (Chrome, Firefox, Safari, Edge)
- Oracle SQL Developer or similar database client

## Database Setup

### Step 1: Create Database User
Connect to Oracle as system administrator and create a new user:

```sql
-- Connect as SYSTEM or SYS
CONNECT system/password@localhost:1521/xe

-- Create new user for hospital system
CREATE USER hospital_admin IDENTIFIED BY hospital123;

-- Grant necessary privileges
GRANT CONNECT, RESOURCE, DBA TO hospital_admin;
GRANT CREATE SESSION TO hospital_admin;
GRANT CREATE TABLE TO hospital_admin;
GRANT CREATE SEQUENCE TO hospital_admin;
GRANT CREATE PROCEDURE TO hospital_admin;
GRANT CREATE FUNCTION TO hospital_admin;
GRANT UNLIMITED TABLESPACE TO hospital_admin;

-- Verify user creation
SELECT username FROM dba_users WHERE username = 'HOSPITAL_ADMIN';
```

### Step 2: Connect as Hospital Admin
```sql
CONNECT hospital_admin/hospital123@localhost:1521/xe
```

### Step 3: Execute Database Scripts
Run the SQL scripts in the following order:

#### 3.1 Create Tables and Schema
```sql
@backend/sql/01_create_tables.sql
```

#### 3.2 Insert Sample Data
```sql
@backend/sql/02_insert_sample_data.sql
```

#### 3.3 Create Stored Procedures
```sql
@backend/procedures/01_stored_procedures.sql
```

#### 3.4 Create Functions
```sql
@backend/procedures/02_functions.sql
```

#### 3.5 Create Cursor Procedures
```sql
@backend/procedures/03_cursors.sql
```

#### 3.6 Test All Functionality (Optional)
```sql
@backend/sql/04_test_procedures.sql
```

### Step 4: Verify Installation
Check that all objects were created successfully:

```sql
-- Check tables
SELECT table_name FROM user_tables ORDER BY table_name;

-- Check sequences
SELECT sequence_name FROM user_sequences ORDER BY sequence_name;

-- Check procedures and functions
SELECT object_name, object_type FROM user_objects 
WHERE object_type IN ('PROCEDURE', 'FUNCTION') 
ORDER BY object_type, object_name;

-- Check indexes
SELECT index_name, table_name FROM user_indexes 
WHERE index_name NOT LIKE 'SYS_%' 
ORDER BY table_name;
```

Expected output:
- **Tables**: 8 tables (departments, doctors, patients, medications, appointments, medical_records, prescriptions, billing)
- **Sequences**: 8 sequences (dept_seq, doctor_seq, patient_seq, etc.)
- **Procedures**: 6 procedures (register_patient, schedule_appointment, etc.)
- **Functions**: 8 functions (calculate_age, get_doctor_patient_count, etc.)
- **Indexes**: 5 custom indexes for performance

## Frontend Setup

### Step 1: File Structure Verification
Ensure your project structure looks like this:
```
dbms_project_grisha_dipanshu_aryan/
├── frontend/
│   ├── index.html
│   ├── css/
│   │   └── style.css
│   └── js/
│       └── app.js
├── backend/
│   ├── sql/
│   └── procedures/
└── docs/
```

### Step 2: Launch Application
1. Navigate to the `frontend` folder
2. Open `index.html` in a modern web browser
3. The application should load with the dashboard view

### Step 3: Test Frontend Functionality
- Navigate between different sections using the top menu
- Try the search functionality in Patients and Doctors sections
- Generate different reports in the Reports section
- Test the "Add New Patient" modal

## Database Connection Configuration

If you need to connect the frontend to the actual database (for production use), you would need to:

### Option 1: Oracle APEX (Recommended for Oracle)
1. Install Oracle APEX
2. Create an APEX application
3. Configure database connections
4. Import the HTML/CSS/JS as static files

### Option 2: Node.js Backend (Alternative)
1. Install Node.js and Oracle Instant Client
2. Create Express.js server
3. Use oracledb npm package
4. Create REST APIs for database operations

### Option 3: PHP Backend (Alternative)
1. Install PHP and Oracle extensions
2. Configure OCI8 extension
3. Create PHP scripts for database operations
4. Modify frontend to call PHP endpoints

## Testing the System

### Test 1: Basic CRUD Operations
```sql
-- Test patient registration
DECLARE
    v_patient_id NUMBER;
BEGIN
    register_patient('Test', 'User', DATE '1990-01-01', 'M',
                    '555-TEST', 'test@example.com', '123 Test St',
                    'Emergency Contact', '555-0000', 'O+', v_patient_id);
    DBMS_OUTPUT.PUT_LINE('Patient ID: ' || v_patient_id);
END;
/

-- Test appointment scheduling
DECLARE
    v_appointment_id NUMBER;
BEGIN
    schedule_appointment(10000001, 1001, SYSDATE + 1, '10:00',
                        'Test appointment', v_appointment_id);
    DBMS_OUTPUT.PUT_LINE('Appointment ID: ' || v_appointment_id);
END;
/
```

### Test 2: Complex Queries
```sql
-- Test joins and aggregates
SELECT 
    p.first_name || ' ' || p.last_name as patient_name,
    COUNT(a.appointment_id) as appointments,
    SUM(b.total_amount) as total_spent
FROM patients p
LEFT JOIN appointments a ON p.patient_id = a.patient_id
LEFT JOIN billing b ON a.appointment_id = b.appointment_id
GROUP BY p.patient_id, p.first_name, p.last_name
ORDER BY total_spent DESC;
```

### Test 3: Functions and Procedures
```sql
-- Test functions
SELECT calculate_age(DATE '1985-05-15') as age FROM dual;
SELECT get_doctor_patient_count(1001) as patient_count FROM dual;

-- Test cursor procedures
BEGIN
    generate_doctor_monthly_report(1, 2024);
END;
/
```

## Troubleshooting

### Common Issues and Solutions

#### Issue 1: "Table or view does not exist"
**Solution**: Ensure you're connected as the correct user (hospital_admin) and all scripts have been executed.

#### Issue 2: "Insufficient privileges"
**Solution**: Grant additional privileges to hospital_admin:
```sql
GRANT ALL PRIVILEGES TO hospital_admin;
```

#### Issue 3: "Sequence does not exist"
**Solution**: Re-run the table creation script which includes sequence creation.

#### Issue 4: "PL/SQL compilation errors"
**Solution**: Check for syntax errors and ensure all referenced tables exist:
```sql
SELECT * FROM user_errors WHERE type IN ('PROCEDURE', 'FUNCTION');
```

#### Issue 5: Frontend not loading properly
**Solution**: 
- Ensure all files are in correct directories
- Check browser console for JavaScript errors
- Verify CSS and JS files are loading correctly

### Performance Optimization

#### Enable DBMS_OUTPUT
```sql
SET SERVEROUTPUT ON SIZE 1000000;
```

#### Check Execution Plans
```sql
EXPLAIN PLAN FOR
SELECT * FROM patients p
JOIN appointments a ON p.patient_id = a.patient_id;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);
```

#### Monitor Database Performance
```sql
-- Check table statistics
SELECT table_name, num_rows, last_analyzed 
FROM user_tables 
ORDER BY table_name;

-- Update statistics if needed
BEGIN
    DBMS_STATS.GATHER_SCHEMA_STATS('HOSPITAL_ADMIN');
END;
/
```

## Security Considerations

### Database Security
1. Use strong passwords for database users
2. Limit privileges to minimum required
3. Enable audit trails for sensitive operations
4. Regular backup and recovery procedures

### Application Security
1. Input validation on all forms
2. SQL injection prevention
3. Session management
4. Role-based access control

## Backup and Recovery

### Create Backup
```sql
-- Export schema
expdp hospital_admin/hospital123 schemas=hospital_admin directory=DATA_PUMP_DIR dumpfile=hospital_backup.dmp logfile=hospital_backup.log

-- Or use traditional export
exp hospital_admin/hospital123 file=hospital_backup.dmp log=hospital_backup.log
```

### Restore from Backup
```sql
-- Import schema
impdp hospital_admin/hospital123 schemas=hospital_admin directory=DATA_PUMP_DIR dumpfile=hospital_backup.dmp logfile=hospital_restore.log

-- Or use traditional import
imp hospital_admin/hospital123 file=hospital_backup.dmp log=hospital_restore.log
```

## Support and Maintenance

### Regular Maintenance Tasks
1. Update table statistics weekly
2. Monitor database performance
3. Check for expired medications
4. Archive old records
5. Update user passwords regularly

### Monitoring Queries
```sql
-- Check system performance
SELECT * FROM v$session WHERE username = 'HOSPITAL_ADMIN';

-- Monitor table sizes
SELECT table_name, num_rows, blocks 
FROM user_tables 
ORDER BY blocks DESC;

-- Check for locked objects
SELECT object_name, object_type 
FROM user_objects 
WHERE status = 'INVALID';
```

---

## Contact Information
For technical support or questions about this setup:
- Team: Grisha, Dipanshu, Aryan
- Project: Hospital Patient Record System
- Course: Database Management Systems

---

**Note**: This setup guide assumes a development environment. For production deployment, additional security measures, performance tuning, and monitoring should be implemented.