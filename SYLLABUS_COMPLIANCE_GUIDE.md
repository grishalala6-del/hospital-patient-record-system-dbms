# DBMS Project - Syllabus Compliance Guide

## 📚 **Strict Adherence to Course Syllabus**

This project implements **ONLY** the concepts taught in your DBMS course as per the official syllabus.

---

## **UNIT-I: Introduction to Database System Concepts and Architecture**

### ✅ **Concepts Demonstrated:**
- **Database System Environment**: Hospital Management System as real-world database application
- **Data Models**: Relational model implementation with 8 tables
- **Schemas and Instances**: Database schema design with sample data instances
- **Three-Schema Architecture**: 
  - **External Schema**: User views (Patient view, Doctor view)
  - **Conceptual Schema**: Complete database design
  - **Internal Schema**: Physical storage with indexes
- **Data Independence**: Changes to internal storage don't affect application

### **Implementation Files:**
- `01_create_tables.sql` - Schema definition
- `02_insert_sample_data.sql` - Data instances

---

## **UNIT-II: The Relational Data Model and SQL**

### ✅ **Concepts Demonstrated:**

#### **Relational Model Concepts:**
- **Relations**: 8 tables (patients, doctors, appointments, etc.)
- **Attributes**: Proper column definitions with domains
- **Tuples**: Rows of data in each table
- **Primary Keys**: Unique identifiers for each table
- **Foreign Keys**: Referential integrity between tables

#### **SQL Data Definition (DDL):**
```sql
-- Table creation with constraints
CREATE TABLE patients (
    patient_id NUMBER(8) PRIMARY KEY,
    first_name VARCHAR2(50) NOT NULL,
    gender CHAR(1) CHECK (gender IN ('M', 'F')),
    phone VARCHAR2(15) UNIQUE
);
```

#### **SQL Data Management (DML):**
```sql
-- INSERT Operations
INSERT INTO patients VALUES (...);

-- UPDATE Operations  
UPDATE patients SET phone = '...' WHERE patient_id = 1;

-- DELETE Operations
DELETE FROM appointments WHERE status = 'CANCELLED';

-- SELECT Operations
SELECT * FROM patients WHERE gender = 'F';
```

#### **Relational Algebra Operations:**
- **Selection (σ)**: `WHERE` clauses
- **Projection (π)**: `SELECT` specific columns
- **Join (⋈)**: `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`
- **Union (∪)**: `UNION` operator
- **Intersection (∩)**: `INTERSECT` operator
- **Difference (-)**: `MINUS` operator

### **Implementation Files:**
- `09_syllabus_aligned_queries.sql` - All relational algebra operations

---

## **UNIT-III: Database Design and Normalization**

### ✅ **Concepts Demonstrated:**

#### **Functional Dependencies:**
- **Patient Table**: `patient_id → first_name, last_name, date_of_birth, gender`
- **Doctor Table**: `doctor_id → first_name, last_name, specialization, dept_id`
- **Appointment Table**: `appointment_id → patient_id, doctor_id, appointment_date`

#### **Normal Forms:**

**1NF (First Normal Form):**
- ✅ All attributes have atomic values
- ✅ No repeating groups
```sql
-- GOOD: Each column has single value
CREATE TABLE patients (
    patient_id NUMBER,
    first_name VARCHAR2(50),  -- Single first name
    phone VARCHAR2(15)        -- Single phone number
);
```

**2NF (Second Normal Form):**
- ✅ In 1NF + No partial dependencies
- ✅ All non-key attributes fully dependent on primary key
```sql
-- Separate tables eliminate partial dependencies
CREATE TABLE appointments (
    appointment_id NUMBER PRIMARY KEY,
    patient_id NUMBER,
    doctor_id NUMBER,
    appointment_date DATE
);
```

**3NF (Third Normal Form):**
- ✅ In 2NF + No transitive dependencies
- ✅ Doctor department stored in separate departments table
```sql
CREATE TABLE doctors (
    doctor_id NUMBER PRIMARY KEY,
    first_name VARCHAR2(50),
    dept_id NUMBER REFERENCES departments(dept_id)
);
```

**BCNF (Boyce-Codd Normal Form):**
- ✅ Every determinant is a candidate key
- ✅ Our tables satisfy BCNF requirements

### **Implementation Files:**
- `01_create_tables.sql` - Normalized table design
- `09_syllabus_aligned_queries.sql` - Normal form examples

---

## **UNIT-IV: Storage, Indexing, and Query Processing**

### ✅ **Concepts Demonstrated:**

#### **Indexing:**
```sql
-- B+ Tree Index (default)
CREATE INDEX idx_patient_name ON patients(last_name, first_name);

-- Bitmap Index for low cardinality
CREATE BITMAP INDEX idx_patient_gender ON patients(gender);

-- Composite Index
CREATE INDEX idx_appointment_patient_doctor ON appointments(patient_id, doctor_id);
```

#### **Query Processing and Optimization:**
```sql
-- Using EXPLAIN PLAN
EXPLAIN PLAN FOR
SELECT p.first_name, a.appointment_date
FROM patients p
JOIN appointments a ON p.patient_id = a.patient_id
WHERE p.gender = 'F';

-- Display execution plan
SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);
```

#### **Query Optimization Techniques:**
```sql
-- Index hints
SELECT /*+ INDEX(p, idx_patient_name) */ 
    first_name, last_name 
FROM patients p 
WHERE last_name LIKE 'S%';

-- Hash join hints
SELECT /*+ USE_HASH(p, a) */
    p.first_name, COUNT(a.appointment_id)
FROM patients p
LEFT JOIN appointments a ON p.patient_id = a.patient_id
GROUP BY p.first_name;
```

### **Implementation Files:**
- `08_performance_optimization.sql` - Indexing strategies
- `09_syllabus_aligned_queries.sql` - Query optimization

---

## **UNIT-V: Transaction Processing, Concurrency Control and Recovery**

### ✅ **Concepts Demonstrated:**

#### **ACID Properties:**

**Atomicity:**
```sql
BEGIN
    INSERT INTO patients VALUES (...);
    INSERT INTO appointments VALUES (...);
    COMMIT; -- All or nothing
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK; -- All operations undone
END;
```

**Consistency:**
```sql
-- Constraints ensure consistency
ALTER TABLE appointments 
ADD CONSTRAINT chk_future_appointment 
CHECK (appointment_date >= TRUNC(SYSDATE));
```

**Isolation:**
```sql
-- Locking for isolation
SELECT * FROM patients WHERE patient_id = 1 FOR UPDATE;
```

**Durability:**
```sql
COMMIT; -- Changes permanently saved
```

#### **Serializability:**
- Proper transaction ordering to maintain serializable schedules
- Conflict-free execution of concurrent transactions

#### **Two-Phase Locking:**
```sql
-- Shared lock for reading
SELECT * FROM patients WHERE patient_id = 1 FOR UPDATE;

-- Exclusive lock for writing  
UPDATE patients SET phone = '...' WHERE patient_id = 1;
```

#### **Recovery Techniques:**
```sql
-- Savepoints for partial rollback
SAVEPOINT before_update;
UPDATE patients SET phone = '...' WHERE patient_id = 1;
ROLLBACK TO before_update; -- Partial recovery
```

### **Implementation Files:**
- `09_syllabus_aligned_queries.sql` - Transaction examples
- `01_stored_procedures.sql` - Transaction handling in procedures

---

## 🎯 **Syllabus Coverage Summary**

| Unit | Concept | Implementation | Status |
|------|---------|----------------|---------|
| **I** | Database Concepts | Hospital Management System | ✅ Complete |
| **I** | Data Models | Relational model with 8 tables | ✅ Complete |
| **I** | Three-Schema Architecture | External/Conceptual/Internal views | ✅ Complete |
| **II** | SQL DDL | CREATE TABLE with constraints | ✅ Complete |
| **II** | SQL DML | INSERT, UPDATE, DELETE, SELECT | ✅ Complete |
| **II** | Relational Algebra | All operations in SQL | ✅ Complete |
| **II** | Joins | INNER, LEFT, RIGHT, FULL OUTER | ✅ Complete |
| **III** | Functional Dependencies | Proper FD analysis | ✅ Complete |
| **III** | Normal Forms | 1NF, 2NF, 3NF, BCNF | ✅ Complete |
| **III** | Normalization | Decomposition examples | ✅ Complete |
| **IV** | Indexing | B+Tree, Bitmap, Composite | ✅ Complete |
| **IV** | Query Processing | EXPLAIN PLAN analysis | ✅ Complete |
| **IV** | Query Optimization | Hints and techniques | ✅ Complete |
| **V** | ACID Properties | Complete implementation | ✅ Complete |
| **V** | Concurrency Control | Locking mechanisms | ✅ Complete |
| **V** | Recovery | Savepoints and rollback | ✅ Complete |

---

## 📋 **Files Aligned with Syllabus**

### **Core Syllabus Files:**
1. `01_create_tables.sql` - **Units I, II, III** (Schema, DDL, Normalization)
2. `02_insert_sample_data.sql` - **Unit II** (DML Operations)
3. `09_syllabus_aligned_queries.sql` - **Units II, III, IV, V** (All concepts)

### **Supporting Files:**
- `03_complex_queries.sql` - Advanced SQL (Unit II)
- `08_performance_optimization.sql` - Indexing (Unit IV)
- `01_stored_procedures.sql` - Transaction handling (Unit V)

### **Documentation:**
- `README.md` - Project overview
- `SETUP_GUIDE.md` - Installation instructions
- This file - Syllabus compliance

---

## 🏆 **Evaluation Readiness**

### **What to Demonstrate:**
1. **Relational Model** - Show 8 normalized tables
2. **SQL Operations** - Run DML and DDL examples
3. **Joins** - Demonstrate all join types
4. **Normalization** - Explain 1NF through BCNF
5. **Indexing** - Show index creation and EXPLAIN PLAN
6. **Transactions** - Demonstrate ACID properties

### **Key Queries to Run:**
```sql
-- Relational Algebra
SELECT p.first_name, d.specialization 
FROM patients p 
JOIN appointments a ON p.patient_id = a.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id;

-- Aggregation
SELECT blood_group, COUNT(*) 
FROM patients 
GROUP BY blood_group;

-- Subquery
SELECT first_name FROM patients 
WHERE patient_id IN (SELECT patient_id FROM appointments);

-- Transaction
BEGIN
    UPDATE patients SET phone = '...' WHERE patient_id = 1;
    COMMIT;
END;
```

---

## ✅ **Syllabus Compliance Checklist**

- [x] **No advanced PL/SQL** beyond basic transaction handling
- [x] **No complex procedures/functions** not in syllabus
- [x] **No advanced Oracle features** like partitioning, materialized views
- [x] **Focus on core concepts** from Units I-V only
- [x] **Standard SQL operations** as taught in curriculum
- [x] **Proper normalization** following textbook examples
- [x] **Basic indexing** and query optimization
- [x] **Transaction processing** with ACID properties

**Your project now strictly follows the DBMS syllabus while maintaining the Indian hospital context!** 🇮🇳📚