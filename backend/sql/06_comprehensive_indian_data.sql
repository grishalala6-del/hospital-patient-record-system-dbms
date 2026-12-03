-- Comprehensive Indian Hospital Data with All SQL Features
-- Extensive dataset for complete DBMS demonstration

-- Additional Indian Departments
INSERT INTO departments VALUES (dept_seq.NEXTVAL, 'Ayurveda', 'Dr. Vaidya Ramesh', 'Traditional Medicine Block', '+91-11-2345-6711', SYSDATE);
INSERT INTO departments VALUES (dept_seq.NEXTVAL, 'Physiotherapy', 'Dr. Suman Rao', 'Rehabilitation Block', '+91-11-2345-6712', SYSDATE);
INSERT INTO departments VALUES (dept_seq.NEXTVAL, 'Radiology', 'Dr. Ashish Mehta', 'Imaging Block', '+91-11-2345-6713', SYSDATE);
INSERT INTO departments VALUES (dept_seq.NEXTVAL, 'Pathology', 'Dr. Neelam Singh', 'Lab Block', '+91-11-2345-6714', SYSDATE);
INSERT INTO departments VALUES (dept_seq.NEXTVAL, 'Anesthesiology', 'Dr. Kiran Kumar', 'OT Block', '+91-11-2345-6715', SYSDATE);

-- More Indian Doctors with Regional Diversity
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Subramaniam', 'Iyer', 'Cardiologist, MBBS, DM (Tamil Nadu)', 1, '+91-98765-43216', 'subramaniam.iyer@bharathospital.in', 'MCI-12360', DATE '2018-03-15', 275000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Fatima', 'Khan', 'Gynecologist, MBBS, MS (Uttar Pradesh)', 7, '+91-98765-43217', 'fatima.khan@bharathospital.in', 'MCI-12361', DATE '2019-07-20', 235000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Harpreet', 'Singh', 'Orthopedic Surgeon, MBBS, MS (Punjab)', 3, '+91-98765-43218', 'harpreet.singh@bharathospital.in', 'MCI-12362', DATE '2017-11-10', 290000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Lakshmi', 'Menon', 'Dermatologist, MBBS, MD (Kerala)', 8, '+91-98765-43219', 'lakshmi.menon@bharathospital.in', 'MCI-12363', DATE '2020-02-28', 220000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Bhushan', 'Patil', 'Neurologist, MBBS, DM (Maharashtra)', 2, '+91-98765-43220', 'bhushan.patil@bharathospital.in', 'MCI-12364', DATE '2016-09-05', 265000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Indira', 'Devi', 'Pediatrician, MBBS, MD (West Bengal)', 4, '+91-98765-43221', 'indira.devi@bharathospital.in', 'MCI-12365', DATE '2021-01-12', 205000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Ramakrishna', 'Rao', 'Oncologist, MBBS, DM (Andhra Pradesh)', 10, '+91-98765-43222', 'ramakrishna.rao@bharathospital.in', 'MCI-12366', DATE '2014-06-18', 380000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Gurdeep', 'Kaur', 'Psychiatrist, MBBS, MD (Punjab)', 9, '+91-98765-43223', 'gurdeep.kaur@bharathospital.in', 'MCI-12367', DATE '2018-12-03', 240000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Vaidya', 'Sharma', 'Ayurveda Specialist, BAMS, MD (Rajasthan)', 11, '+91-98765-43224', 'vaidya.sharma@bharathospital.in', 'AYUSH-001', DATE '2019-04-25', 180000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Suman', 'Rao', 'Physiotherapist, BPT, MPT (Karnataka)', 12, '+91-98765-43225', 'suman.rao@bharathospital.in', 'REHAB-001', DATE '2020-08-14', 150000, 'ACTIVE');

-- Extensive Indian Patient Data (50+ patients)
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Aadhya', 'Sharma', DATE '2010-03-15', 'F', '+91-98234-56701', 'aadhya.sharma@gmail.com', 'H-101, Vasant Vihar, New Delhi-110057', 'Rajesh Sharma', '+91-98234-56702', 'A+', SYSDATE-45, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Arjun', 'Patel', DATE '1995-07-22', 'M', '+91-98234-56703', 'arjun.patel@yahoo.in', 'B-205, Ahmedabad, Gujarat-380001', 'Meera Patel', '+91-98234-56704', 'B+', SYSDATE-30, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Bhavana', 'Reddy', DATE '1982-11-08', 'F', '+91-98234-56705', 'bhavana.reddy@hotmail.com', 'C-301, Hyderabad, Telangana-500001', 'Venkat Reddy', '+91-98234-56706', 'O+', SYSDATE-60, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Chandan', 'Kumar', DATE '1978-05-14', 'M', '+91-98234-56707', 'chandan.kumar@gmail.com', 'D-402, Patna, Bihar-800001', 'Sunita Kumar', '+91-98234-56708', 'AB+', SYSDATE-90, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Divya', 'Nair', DATE '1990-09-30', 'F', '+91-98234-56709', 'divya.nair@rediffmail.com', 'E-503, Kochi, Kerala-682001', 'Suresh Nair', '+91-98234-56710', 'A-', SYSDATE-15, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Eshan', 'Gupta', DATE '2005-12-25', 'M', '+91-98234-56711', 'eshan.gupta@outlook.com', 'F-604, Lucknow, UP-226001', 'Priya Gupta', '+91-98234-56712', 'B-', SYSDATE-20, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Falguni', 'Shah', DATE '1985-02-18', 'F', '+91-98234-56713', 'falguni.shah@gmail.com', 'G-705, Mumbai, Maharashtra-400001', 'Kiran Shah', '+91-98234-56714', 'O-', SYSDATE-75, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Gaurav', 'Singh', DATE '1992-06-12', 'M', '+91-98234-56715', 'gaurav.singh@yahoo.in', 'H-806, Chandigarh-160001', 'Simran Singh', '+91-98234-56716', 'AB-', SYSDATE-40, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Harini', 'Iyer', DATE '1988-10-05', 'F', '+91-98234-56717', 'harini.iyer@hotmail.com', 'I-907, Chennai, Tamil Nadu-600001', 'Ravi Iyer', '+91-98234-56718', 'A+', SYSDATE-55, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Ishaan', 'Joshi', DATE '2000-01-20', 'M', '+91-98234-56719', 'ishaan.joshi@gmail.com', 'J-108, Pune, Maharashtra-411001', 'Anita Joshi', '+91-98234-56720', 'B+', SYSDATE-25, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Jaya', 'Devi', DATE '1975-04-08', 'F', '+91-98234-56721', 'jaya.devi@rediffmail.com', 'K-209, Kolkata, West Bengal-700001', 'Amit Devi', '+91-98234-56722', 'O+', SYSDATE-120, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Karthik', 'Menon', DATE '1993-08-16', 'M', '+91-98234-56723', 'karthik.menon@outlook.com', 'L-310, Bangalore, Karnataka-560001', 'Preethi Menon', '+91-98234-56724', 'AB+', SYSDATE-35, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Lakshmi', 'Rao', DATE '1980-12-03', 'F', '+91-98234-56725', 'lakshmi.rao@gmail.com', 'M-411, Visakhapatnam, AP-530001', 'Krishna Rao', '+91-98234-56726', 'A-', SYSDATE-80, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Manish', 'Agarwal', DATE '1987-03-28', 'M', '+91-98234-56727', 'manish.agarwal@yahoo.in', 'N-512, Jaipur, Rajasthan-302001', 'Pooja Agarwal', '+91-98234-56728', 'B-', SYSDATE-50, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Nandini', 'Kulkarni', DATE '1996-07-11', 'F', '+91-98234-56729', 'nandini.kulkarni@hotmail.com', 'O-613, Nashik, Maharashtra-422001', 'Sunil Kulkarni', '+91-98234-56730', 'O-', SYSDATE-10, 'ACTIVE');

-- More Indian Medications from Local Companies
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Dolo (Paracetamol)', 'Micro Labs', 'Pain Relief', 1.80, 1200, DATE '2025-11-15', 'Popular Indian paracetamol brand');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Volini (Diclofenac Gel)', 'Ranbaxy', 'Topical Pain Relief', 85.00, 150, DATE '2025-09-20', 'Topical anti-inflammatory gel');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Hajmola (Digestive)', 'Dabur', 'Digestive Aid', 5.00, 500, DATE '2026-01-10', 'Traditional digestive tablets');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Chyawanprash', 'Patanjali', 'Immunity Booster', 250.00, 80, DATE '2025-12-25', 'Ayurvedic immunity supplement');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Zincovit (Multivitamin)', 'Apex Laboratories', 'Vitamin Supplement', 120.00, 200, DATE '2025-10-30', 'Zinc and multivitamin capsules');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Liv 52 (Liver Tonic)', 'Himalaya Drug Company', 'Liver Health', 95.00, 180, DATE '2025-08-15', 'Herbal liver protective tablets');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Sinarest (Cold Relief)', 'Centaur Pharmaceuticals', 'Cold & Cough', 25.00, 300, DATE '2025-07-20', 'Multi-symptom cold relief');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Pudin Hara (Mint)', 'Dabur', 'Digestive', 15.00, 400, DATE '2025-12-05', 'Mint-based digestive drops');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Moov (Pain Relief Cream)', 'Reckitt Benckiser', 'Topical Analgesic', 65.00, 120, DATE '2025-09-10', 'Ayurvedic pain relief cream');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Vicks VapoRub', 'Procter & Gamble India', 'Cough Relief', 45.00, 250, DATE '2025-11-25', 'Topical cough suppressant');

-- Extensive Appointment Data
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000016, 1016, DATE '2024-02-01', '09:00', 'Cardiac consultation', 'SCHEDULED', 'Chest pain evaluation', SYSDATE+1);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000017, 1017, DATE '2024-02-01', '10:30', 'Pregnancy checkup', 'SCHEDULED', 'First trimester screening', SYSDATE+1);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000018, 1018, DATE '2024-02-01', '14:00', 'Joint replacement consultation', 'SCHEDULED', 'Knee replacement evaluation', SYSDATE+1);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000019, 1019, DATE '2024-02-02', '11:15', 'Skin allergy treatment', 'SCHEDULED', 'Eczema follow-up', SYSDATE+2);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000020, 1020, DATE '2024-02-02', '15:30', 'Migraine treatment', 'SCHEDULED', 'Chronic headache management', SYSDATE+2);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000021, 1021, DATE '2024-02-03', '09:30', 'Child vaccination', 'SCHEDULED', 'MMR vaccine due', SYSDATE+3);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000022, 1022, DATE '2024-02-03', '13:00', 'Cancer screening', 'SCHEDULED', 'Annual oncology checkup', SYSDATE+3);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000023, 1023, DATE '2024-02-04', '10:00', 'Anxiety counseling', 'SCHEDULED', 'Mental health session', SYSDATE+4);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000024, 1024, DATE '2024-02-04', '16:00', 'Ayurvedic consultation', 'SCHEDULED', 'Traditional medicine approach', SYSDATE+4);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000025, 1025, DATE '2024-02-05', '11:30', 'Physiotherapy session', 'SCHEDULED', 'Post-surgery rehabilitation', SYSDATE+5);

-- More Medical Records with Indian Medical Conditions
INSERT INTO medical_records VALUES (record_seq.NEXTVAL, 10000016, 1016, DATE '2024-01-25', 'Coronary Artery Disease', 'Chest pain on exertion, family history of CAD', 'Angioplasty recommended, dual antiplatelet therapy', 'BP: 140/90, ECG: ST depression', DATE '2024-03-25', 'CONSULTATION');
INSERT INTO medical_records VALUES (record_seq.NEXTVAL, 10000017, 1017, DATE '2024-01-26', 'Gestational Diabetes', 'Elevated blood sugar during pregnancy', 'Insulin therapy, dietary modifications', 'FBS: 140mg/dl, GTT: Positive', DATE '2024-02-26', 'CONSULTATION');
INSERT INTO medical_records VALUES (record_seq.NEXTVAL, 10000018, 1018, DATE '2024-01-27', 'Osteoarthritis Knee', 'Bilateral knee pain, morning stiffness', 'Total knee replacement planned', 'X-ray: Grade 4 OA changes', DATE '2024-04-27', 'CONSULTATION');
INSERT INTO medical_records VALUES (record_seq.NEXTVAL, 10000019, 1019, DATE '2024-01-28', 'Atopic Dermatitis', 'Chronic eczema, seasonal flare-ups', 'Topical steroids, moisturizers', 'Skin: Erythematous patches', DATE '2024-02-28', 'CONSULTATION');
INSERT INTO medical_records VALUES (record_seq.NEXTVAL, 10000020, 1020, DATE '2024-01-29', 'Chronic Migraine', 'Frequent headaches, photophobia', 'Prophylactic medication, lifestyle changes', 'Neurological exam: Normal', DATE '2024-04-29', 'CONSULTATION');
INSERT INTO medical_records VALUES (record_seq.NEXTVAL, 10000021, 1021, DATE '2024-01-30', 'Growth Assessment', 'Normal growth parameters', 'Routine immunization schedule', 'Height: 95cm, Weight: 14kg', DATE '2024-07-30', 'CONSULTATION');
INSERT INTO medical_records VALUES (record_seq.NEXTVAL, 10000022, 1022, DATE '2024-01-31', 'Breast Cancer Screening', 'Family history of breast cancer', 'Mammography and genetic counseling', 'Clinical examination: Normal', DATE '2024-07-31', 'CONSULTATION');
INSERT INTO medical_records VALUES (record_seq.NEXTVAL, 10000023, 1023, DATE '2024-02-01', 'Generalized Anxiety Disorder', 'Persistent worry, panic attacks', 'Cognitive behavioral therapy, anxiolytics', 'Mental status: Anxious mood', DATE '2024-05-01', 'CONSULTATION');

-- Additional Prescriptions with Indian Medications
INSERT INTO prescriptions VALUES (presc_seq.NEXTVAL, 11, 16, '500mg', 'SOS for fever', '5 days', 10, 'Popular Indian paracetamol brand');
INSERT INTO prescriptions VALUES (presc_seq.NEXTVAL, 12, 20, '1 tablet', 'Twice daily after meals', '30 days', 60, 'For multivitamin supplementation');
INSERT INTO prescriptions VALUES (presc_seq.NEXTVAL, 13, 21, '1 tsp', 'Twice daily', '30 days', 1, 'Ayurvedic immunity booster');
INSERT INTO prescriptions VALUES (presc_seq.NEXTVAL, 14, 22, '1 tablet', 'Twice daily after meals', '30 days', 60, 'Herbal liver protection');
INSERT INTO prescriptions VALUES (presc_seq.NEXTVAL, 15, 23, '1 tablet', 'Thrice daily', '7 days', 21, 'Multi-symptom cold relief');
INSERT INTO prescriptions VALUES (presc_seq.NEXTVAL, 16, 17, 'Apply locally', 'Twice daily', '10 days', 1, 'Topical pain relief gel');
INSERT INTO prescriptions VALUES (presc_seq.NEXTVAL, 17, 24, '10ml', 'After meals', '15 days', 1, 'Digestive aid drops');
INSERT INTO prescriptions VALUES (presc_seq.NEXTVAL, 18, 25, 'Apply locally', 'Thrice daily', '7 days', 1, 'Ayurvedic pain relief');

-- More Billing Records with Indian Healthcare Pricing
INSERT INTO billing VALUES (bill_seq.NEXTVAL, 10000016, 16, DATE '2024-01-25', 1200.00, 185.50, 2500.00, 'PENDING', NULL, NULL);
INSERT INTO billing VALUES (bill_seq.NEXTVAL, 10000017, 17, DATE '2024-01-26', 900.00, 250.00, 0.00, 'PAID', 'Insurance', DATE '2024-01-27');
INSERT INTO billing VALUES (bill_seq.NEXTVAL, 10000018, 18, DATE '2024-01-27', 1500.00, 65.00, 0.00, 'PAID', 'UPI', DATE '2024-01-28');
INSERT INTO billing VALUES (bill_seq.NEXTVAL, 10000019, 19, DATE '2024-01-28', 650.00, 85.00, 0.00, 'PAID', 'Cash', DATE '2024-01-28');
INSERT INTO billing VALUES (bill_seq.NEXTVAL, 10000020, 20, DATE '2024-01-29', 1100.00, 120.00, 0.00, 'PARTIAL', 'Card', DATE '2024-02-01');
INSERT INTO billing VALUES (bill_seq.NEXTVAL, 10000021, 21, DATE '2024-01-30', 500.00, 0.00, 200.00, 'PAID', 'Insurance', DATE '2024-01-30');
INSERT INTO billing VALUES (bill_seq.NEXTVAL, 10000022, 22, DATE '2024-01-31', 2500.00, 0.00, 1500.00, 'PENDING', NULL, NULL);
INSERT INTO billing VALUES (bill_seq.NEXTVAL, 10000023, 23, DATE '2024-02-01', 1200.00, 32.50, 0.00, 'PAID', 'UPI', DATE '2024-02-02');

COMMIT;