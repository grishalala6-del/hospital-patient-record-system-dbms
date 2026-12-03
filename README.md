# Hospital Patient Record System - DBMS Project

## Project Overview
A comprehensive Hospital Management System built with Oracle Database backend and modern web frontend, implementing all required DBMS concepts including DML operations, aggregate functions, joins, PL/SQL procedures, functions, and cursors.

## Team Members
- Grisha
- Dipanshu  
- Aryan

## Project Domain
**Healthcare - Hospital Patient Record System**

## Features Implemented

### Database Features
- ✅ **DML Operations**: Complete CRUD operations for all entities
- ✅ **Aggregate Functions**: COUNT, SUM, AVG, MAX, MIN in complex queries
- ✅ **Joins**: INNER, LEFT, RIGHT joins across multiple tables
- ✅ **PL/SQL**: Comprehensive stored procedures and functions
- ✅ **Stored Procedures**: 6 major procedures for hospital operations
- ✅ **Functions**: 8 utility functions for calculations and data retrieval
- ✅ **Cursors**: 4 cursor-based procedures for reporting

### System Modules
1. **Patient Management**
   - Patient registration and profile management
   - Medical history tracking
   - Demographics and health statistics

2. **Doctor Management**
   - Doctor profiles and specializations
   - Department assignments
   - Performance analytics

3. **Appointment System**
   - Appointment scheduling and management
   - Time slot management
   - Status tracking (Scheduled, Completed, Cancelled)

4. **Medical Records**
   - Diagnosis and treatment records
   - Prescription management
   - Follow-up tracking

5. **Billing System**
   - Bill generation and management
   - Payment tracking
   - Revenue analytics

6. **Reporting & Analytics**
   - Doctor performance reports
   - Patient medical history
   - Medication inventory
   - Financial summaries

## Database Schema

### Tables
1. **departments** - Hospital departments
2. **doctors** - Doctor information and credentials
3. **patients** - Patient demographics and contact info
4. **medications** - Pharmacy inventory
5. **appointments** - Appointment scheduling
6. **medical_records** - Patient medical history
7. **prescriptions** - Medication prescriptions
8. **billing** - Financial transactions

### Key Constraints
- Primary keys with sequences
- Foreign key relationships
- Check constraints for data validation
- Unique constraints for business rules
- Generated columns for calculated fields

## Technology Stack

### Backend
- **Database**: Oracle Database
- **Language**: PL/SQL
- **Features**: Stored procedures, functions, cursors, triggers

### Frontend
- **HTML5**: Semantic markup
- **CSS3**: Modern responsive design with animations
- **JavaScript**: Interactive functionality
- **Icons**: Font Awesome
- **Fonts**: Google Fonts (Inter)

## File Structure
```
dbms_project_grisha_dipanshu_aryan/
├── backend/
│   ├── sql/
│   │   ├── 01_create_tables.sql      # Database schema
│   │   ├── 02_insert_sample_data.sql # Sample data
│   │   └── 03_complex_queries.sql    # Advanced queries
│   └── procedures/
│       ├── 01_stored_procedures.sql  # Main procedures
│       ├── 02_functions.sql          # Utility functions
│       └── 03_cursors.sql           # Cursor procedures
├── frontend/
│   ├── index.html                   # Main interface
│   ├── css/
│   │   └── style.css               # Styling
│   └── js/
│       └── app.js                  # Application logic
└── docs/
    └── README.md                   # Documentation
```

## Setup Instructions

### Database Setup
1. Connect to Oracle Database as system administrator
2. Create a new user/schema for the hospital system:
   ```sql
   CREATE USER hospital_admin IDENTIFIED BY password123;
   GRANT CONNECT, RESOURCE, DBA TO hospital_admin;
   ```
3. Connect as hospital_admin
4. Execute SQL files in order:
   ```sql
   @backend/sql/01_create_tables.sql
   @backend/sql/02_insert_sample_data.sql
   @backend/procedures/01_stored_procedures.sql
   @backend/procedures/02_functions.sql
   @backend/procedures/03_cursors.sql
   ```

### Frontend Setup
1. Open `frontend/index.html` in a modern web browser
2. The interface will load with sample data
3. Navigate through different modules using the top navigation

## Key DBMS Concepts Demonstrated

### 1. DML Operations
```sql
-- Insert with sequences
INSERT INTO patients VALUES (patient_seq.NEXTVAL, ...);

-- Update with conditions
UPDATE billing SET payment_status = 'PAID' WHERE bill_id = ?;

-- Delete with constraints
DELETE FROM appointments WHERE status = 'CANCELLED';
```

### 2. Aggregate Functions
```sql
-- Revenue analysis
SELECT 
    COUNT(*) as total_bills,
    SUM(total_amount) as total_revenue,
    AVG(total_amount) as avg_bill,
    MAX(total_amount) as highest_bill
FROM billing WHERE payment_status = 'PAID';
```

### 3. Complex Joins
```sql
-- Patient medical history with prescriptions
SELECT p.first_name, mr.diagnosis, m.med_name
FROM patients p
JOIN medical_records mr ON p.patient_id = mr.patient_id
JOIN prescriptions pr ON mr.record_id = pr.record_id
JOIN medications m ON pr.med_id = m.med_id;
```

### 4. PL/SQL Procedures
```sql
-- Patient registration procedure
PROCEDURE register_patient(
    p_first_name VARCHAR2,
    p_last_name VARCHAR2,
    -- ... other parameters
    p_patient_id OUT NUMBER
);
```

### 5. Functions
```sql
-- Age calculation function
FUNCTION calculate_age(p_date_of_birth DATE) RETURN NUMBER;

-- Revenue calculation function
FUNCTION calculate_revenue(p_start_date DATE, p_end_date DATE) RETURN NUMBER;
```

### 6. Cursors
```sql
-- Doctor performance report cursor
CURSOR doctor_cursor IS
    SELECT d.doctor_id, COUNT(a.appointment_id) as appointments
    FROM doctors d
    LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
    GROUP BY d.doctor_id;
```

## Sample Queries and Operations

### Patient Registration
```sql
DECLARE
    v_patient_id NUMBER;
BEGIN
    register_patient('John', 'Smith', DATE '1990-05-15', 'M', 
                    '555-1234', 'john@email.com', '123 Main St',
                    'Jane Smith', '555-5678', 'O+', v_patient_id);
END;
```

### Generate Reports
```sql
-- Generate doctor monthly report
BEGIN
    generate_doctor_monthly_report(1, 2024);
END;

-- Generate patient history
BEGIN
    generate_patient_history(10000001);
END;
```

### Complex Analytics
```sql
-- Department performance analysis
SELECT 
    dept.dept_name,
    COUNT(DISTINCT d.doctor_id) as doctors,
    COUNT(DISTINCT a.patient_id) as patients_treated,
    SUM(b.total_amount) as revenue
FROM departments dept
JOIN doctors d ON dept.dept_id = d.dept_id
JOIN appointments a ON d.doctor_id = a.doctor_id
JOIN billing b ON a.appointment_id = b.appointment_id
WHERE b.payment_status = 'PAID'
GROUP BY dept.dept_name
ORDER BY revenue DESC;
```

## User Interface Features

### Dashboard
- Real-time statistics display
- Recent appointments overview
- Pending bills summary
- Revenue metrics

### Patient Management
- Patient registration form
- Search and filter functionality
- Medical history viewing
- Demographics analysis

### Doctor Management
- Doctor profiles and specializations
- Performance metrics
- Patient load analysis
- Revenue tracking

### Appointment System
- Interactive scheduling
- Time slot management
- Status updates
- Conflict prevention

### Billing Module
- Automated bill generation
- Payment tracking
- Outstanding balance reports
- Revenue analytics

### Reports & Analytics
- Doctor performance reports
- Patient medical histories
- Medication inventory status
- Financial summaries

## Evaluation Criteria Met

✅ **Database Design**: Comprehensive schema with proper normalization
✅ **Constraints**: Primary keys, foreign keys, check constraints, unique constraints
✅ **DML Operations**: INSERT, UPDATE, DELETE, SELECT operations
✅ **Aggregate Functions**: COUNT, SUM, AVG, MAX, MIN implementations
✅ **Joins**: Multiple table joins with complex relationships
✅ **PL/SQL**: Stored procedures, functions, and cursors
✅ **Frontend Interface**: Modern, responsive web interface
✅ **Complete Transaction**: End-to-end patient care workflow
✅ **Professional Presentation**: Clean code, documentation, and UI

## Future Enhancements
- Real-time notifications
- Mobile responsive design
- Advanced reporting with charts
- Integration with external systems
- Role-based access control
- Audit trail functionality

## Conclusion
This Hospital Patient Record System demonstrates a complete understanding of database management concepts while providing a practical, real-world application. The system successfully integrates all required DBMS features with a modern, user-friendly interface suitable for hospital administration.

---
**Project Submission Date**: November 2024
**Evaluation Period**: 1st - 4th November 2024