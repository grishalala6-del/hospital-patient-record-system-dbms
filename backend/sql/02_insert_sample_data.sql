-- Indian Hospital Management System - Comprehensive Sample Data
-- DML Operations with Indian context and extensive data

-- Insert Departments (Indian Hospital Departments)
INSERT INTO departments VALUES (dept_seq.NEXTVAL, 'Cardiology', 'Dr. Rajesh Sharma', 'Main Block, 3rd Floor', '+91-11-2345-6701', SYSDATE);
INSERT INTO departments VALUES (dept_seq.NEXTVAL, 'Neurology', 'Dr. Priya Patel', 'Medical Block, 2nd Floor', '+91-11-2345-6702', SYSDATE);
INSERT INTO departments VALUES (dept_seq.NEXTVAL, 'Orthopedics', 'Dr. Amit Kumar', 'Surgical Block, 1st Floor', '+91-11-2345-6703', SYSDATE);
INSERT INTO departments VALUES (dept_seq.NEXTVAL, 'Pediatrics', 'Dr. Sunita Gupta', 'Children Block, Ground Floor', '+91-11-2345-6704', SYSDATE);
INSERT INTO departments VALUES (dept_seq.NEXTVAL, 'Emergency', 'Dr. Vikram Singh', 'Emergency Block, Ground Floor', '+91-11-2345-6705', SYSDATE);
INSERT INTO departments VALUES (dept_seq.NEXTVAL, 'General Medicine', 'Dr. Kavita Reddy', 'OPD Block, 1st Floor', '+91-11-2345-6706', SYSDATE);
INSERT INTO departments VALUES (dept_seq.NEXTVAL, 'Gynecology', 'Dr. Meera Joshi', 'Women Block, 2nd Floor', '+91-11-2345-6707', SYSDATE);
INSERT INTO departments VALUES (dept_seq.NEXTVAL, 'Dermatology', 'Dr. Arjun Nair', 'Skin Care Block, 1st Floor', '+91-11-2345-6708', SYSDATE);
INSERT INTO departments VALUES (dept_seq.NEXTVAL, 'Psychiatry', 'Dr. Deepak Agarwal', 'Mental Health Block, 3rd Floor', '+91-11-2345-6709', SYSDATE);
INSERT INTO departments VALUES (dept_seq.NEXTVAL, 'Oncology', 'Dr. Ravi Malhotra', 'Cancer Care Block, 4th Floor', '+91-11-2345-6710', SYSDATE);

-- Insert Doctors (Indian Names and Qualifications)
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Rajesh', 'Sharma', 'Senior Cardiologist, MBBS, MD, DM', 1, '+91-98765-43201', 'rajesh.sharma@aiimshospital.in', 'MCI-12345', DATE '2015-01-15', 250000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Priya', 'Patel', 'Neurologist, MBBS, MD, DM', 2, '+91-98765-43202', 'priya.patel@aiimshospital.in', 'MCI-12346', DATE '2016-03-20', 240000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Amit', 'Kumar', 'Orthopedic Surgeon, MBBS, MS Ortho', 3, '+91-98765-43203', 'amit.kumar@aiimshospital.in', 'MCI-12347', DATE '2014-06-10', 280000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Sunita', 'Gupta', 'Pediatrician, MBBS, MD Pediatrics', 4, '+91-98765-43204', 'sunita.gupta@aiimshospital.in', 'MCI-12348', DATE '2017-02-28', 220000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Vikram', 'Singh', 'Emergency Medicine, MBBS, MD Emergency', 5, '+91-98765-43205', 'vikram.singh@aiimshospital.in', 'MCI-12349', DATE '2013-09-12', 260000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Kavita', 'Reddy', 'General Physician, MBBS, MD Medicine', 6, '+91-98765-43206', 'kavita.reddy@aiimshospital.in', 'MCI-12350', DATE '2018-01-05', 200000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Meera', 'Joshi', 'Gynecologist, MBBS, MS Gynecology', 7, '+91-98765-43207', 'meera.joshi@aiimshospital.in', 'MCI-12351', DATE '2016-08-15', 230000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Arjun', 'Nair', 'Dermatologist, MBBS, MD Dermatology', 8, '+91-98765-43208', 'arjun.nair@aiimshospital.in', 'MCI-12352', DATE '2019-11-30', 210000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Deepak', 'Agarwal', 'Psychiatrist, MBBS, MD Psychiatry', 9, '+91-98765-43209', 'deepak.agarwal@aiimshospital.in', 'MCI-12353', DATE '2015-05-20', 225000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Ravi', 'Malhotra', 'Oncologist, MBBS, MD, DM Oncology', 10, '+91-98765-43210', 'ravi.malhotra@aiimshospital.in', 'MCI-12354', DATE '2012-07-18', 350000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Sanjay', 'Verma', 'Cardiologist, MBBS, MD, DM Cardiology', 1, '+91-98765-43211', 'sanjay.verma@aiimshospital.in', 'MCI-12355', DATE '2017-04-12', 245000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Neha', 'Chopra', 'Pediatrician, MBBS, MD Pediatrics', 4, '+91-98765-43212', 'neha.chopra@aiimshospital.in', 'MCI-12356', DATE '2019-09-08', 215000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Rohit', 'Bhatt', 'Orthopedic Surgeon, MBBS, MS Ortho', 3, '+91-98765-43213', 'rohit.bhatt@aiimshospital.in', 'MCI-12357', DATE '2016-12-03', 275000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Anita', 'Saxena', 'General Physician, MBBS, MD Medicine', 6, '+91-98765-43214', 'anita.saxena@aiimshospital.in', 'MCI-12358', DATE '2020-01-15', 195000, 'ACTIVE');
INSERT INTO doctors VALUES (doctor_seq.NEXTVAL, 'Kiran', 'Bedi', 'Neurologist, MBBS, MD, DM Neurology', 2, '+91-98765-43215', 'kiran.bedi@aiimshospital.in', 'MCI-12359', DATE '2014-08-22', 255000, 'ACTIVE');

-- Insert Patients (Indian Names and Demographics)
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Ramesh', 'Gupta', DATE '1975-05-15', 'M', '+91-98123-45601', 'ramesh.gupta@gmail.com', 'A-123, Lajpat Nagar, New Delhi-110024', 'Sunita Gupta', '+91-98123-45602', 'O+', SYSDATE-180, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Priyanka', 'Sharma', DATE '1988-08-22', 'F', '+91-98123-45603', 'priyanka.sharma@yahoo.in', 'B-456, Karol Bagh, New Delhi-110005', 'Raj Sharma', '+91-98123-45604', 'A+', SYSDATE-150, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Suresh', 'Kumar', DATE '1965-12-10', 'M', '+91-98123-45605', 'suresh.kumar@hotmail.com', 'C-789, Rohini, New Delhi-110085', 'Meera Kumar', '+91-98123-45606', 'B+', SYSDATE-120, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Anjali', 'Singh', DATE '1992-03-18', 'F', '+91-98123-45607', 'anjali.singh@gmail.com', 'D-321, Dwarka, New Delhi-110075', 'Vikram Singh', '+91-98123-45608', 'AB+', SYSDATE-90, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Manoj', 'Agarwal', DATE '1980-07-25', 'M', '+91-98123-45609', 'manoj.agarwal@rediffmail.com', 'E-654, Janakpuri, New Delhi-110058', 'Pooja Agarwal', '+91-98123-45610', 'O-', SYSDATE-60, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Kavita', 'Jain', DATE '1985-11-30', 'F', '+91-98123-45611', 'kavita.jain@outlook.com', 'F-987, Pitampura, New Delhi-110034', 'Rajesh Jain', '+91-98123-45612', 'A-', SYSDATE-30, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Deepak', 'Verma', DATE '1970-09-14', 'M', '+91-98123-45613', 'deepak.verma@gmail.com', 'G-147, Vasant Kunj, New Delhi-110070', 'Sunita Verma', '+91-98123-45614', 'B-', SYSDATE-200, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Ritu', 'Malhotra', DATE '1995-01-08', 'F', '+91-98123-45615', 'ritu.malhotra@yahoo.in', 'H-258, Saket, New Delhi-110017', 'Amit Malhotra', '+91-98123-45616', 'AB-', SYSDATE-45, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Ashok', 'Pandey', DATE '1960-04-20', 'M', '+91-98123-45617', 'ashok.pandey@gmail.com', 'I-369, Mayur Vihar, New Delhi-110091', 'Kamala Pandey', '+91-98123-45618', 'O+', SYSDATE-250, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Neetu', 'Kapoor', DATE '1978-06-12', 'F', '+91-98123-45619', 'neetu.kapoor@hotmail.com', 'J-741, Green Park, New Delhi-110016', 'Ravi Kapoor', '+91-98123-45620', 'A+', SYSDATE-75, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Vinod', 'Tiwari', DATE '1983-09-05', 'M', '+91-98123-45621', 'vinod.tiwari@gmail.com', 'K-852, Laxmi Nagar, New Delhi-110092', 'Seema Tiwari', '+91-98123-45622', 'B+', SYSDATE-100, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Geeta', 'Rani', DATE '1990-12-25', 'F', '+91-98123-45623', 'geeta.rani@yahoo.in', 'L-963, Tilak Nagar, New Delhi-110018', 'Sunil Rani', '+91-98123-45624', 'O-', SYSDATE-15, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Rajesh', 'Khanna', DATE '1972-02-14', 'M', '+91-98123-45625', 'rajesh.khanna@rediffmail.com', 'M-159, Punjabi Bagh, New Delhi-110026', 'Dimple Khanna', '+91-98123-45626', 'AB+', SYSDATE-300, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Sushma', 'Devi', DATE '1968-08-30', 'F', '+91-98123-45627', 'sushma.devi@gmail.com', 'N-357, Paschim Vihar, New Delhi-110063', 'Ram Devi', '+91-98123-45628', 'A-', SYSDATE-220, 'ACTIVE');
INSERT INTO patients VALUES (patient_seq.NEXTVAL, 'Mukesh', 'Yadav', DATE '1987-11-18', 'M', '+91-98123-45629', 'mukesh.yadav@outlook.com', 'O-468, Shahdara, New Delhi-110032', 'Rekha Yadav', '+91-98123-45630', 'B-', SYSDATE-80, 'ACTIVE');

-- Insert Medications (Indian Pharmaceutical Companies)
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Crocin (Paracetamol)', 'GlaxoSmithKline India', 'Pain Relief', 2.50, 1000, DATE '2025-12-31', 'Common fever and pain reliever');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Ecosprin (Aspirin)', 'USV Pvt Ltd', 'Cardio Protection', 1.75, 800, DATE '2025-10-15', 'Low dose aspirin for heart protection');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Telma (Telmisartan)', 'Glenmark Pharmaceuticals', 'Blood Pressure', 8.50, 500, DATE '2025-11-20', 'ARB for hypertension management');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Glycomet (Metformin)', 'USV Pvt Ltd', 'Diabetes', 4.25, 600, DATE '2025-09-30', 'Type 2 diabetes first-line treatment');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Augmentin (Amoxicillin+Clavulanate)', 'GlaxoSmithKline India', 'Antibiotic', 45.00, 300, DATE '2025-08-25', 'Broad spectrum antibiotic combination');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Brufen (Ibuprofen)', 'Abbott India', 'Pain Relief', 3.75, 750, DATE '2025-12-15', 'NSAID for pain and inflammation');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Pantop (Pantoprazole)', 'Aristo Pharmaceuticals', 'Acid Reducer', 6.50, 400, DATE '2025-07-10', 'Proton pump inhibitor for acidity');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Atorva (Atorvastatin)', 'Zydus Cadila', 'Cholesterol', 12.00, 350, DATE '2025-06-05', 'Statin for cholesterol management');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Thyronorm (Levothyroxine)', 'Abbott India', 'Thyroid', 2.80, 450, DATE '2025-05-20', 'Thyroid hormone replacement therapy');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Cetrizine', 'Cipla Ltd', 'Allergy', 1.50, 900, DATE '2025-11-30', 'Antihistamine for allergic reactions');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Azithral (Azithromycin)', 'Alembic Pharmaceuticals', 'Antibiotic', 25.00, 200, DATE '2025-09-15', 'Macrolide antibiotic for respiratory infections');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Combiflam (Ibuprofen+Paracetamol)', 'Sanofi India', 'Pain Relief', 4.50, 650, DATE '2025-10-25', 'Combination analgesic and antipyretic');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Shelcal (Calcium+Vitamin D3)', 'Torrent Pharmaceuticals', 'Bone Health', 8.75, 400, DATE '2025-08-10', 'Calcium and Vitamin D supplement');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Becosules (B-Complex)', 'Pfizer India', 'Vitamin Supplement', 3.25, 550, DATE '2025-12-20', 'B-complex vitamin supplement');
INSERT INTO medications VALUES (med_seq.NEXTVAL, 'Digene (Antacid)', 'Abbott India', 'Antacid', 2.00, 800, DATE '2025-11-05', 'Antacid for immediate acidity relief');

-- Insert Appointments (More comprehensive data)
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000001, 1001, DATE '2024-01-15', '09:00', 'Chest pain evaluation', 'COMPLETED', 'Patient reported chest discomfort for 2 days', SYSDATE-15);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000002, 1002, DATE '2024-01-16', '10:30', 'Chronic headache consultation', 'COMPLETED', 'Migraine symptoms for past month', SYSDATE-14);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000003, 1003, DATE '2024-01-17', '14:00', 'Knee pain assessment', 'COMPLETED', 'Sports injury follow-up after physiotherapy', SYSDATE-13);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000004, 1004, DATE '2024-01-18', '11:15', 'Child wellness check', 'COMPLETED', 'Routine pediatric examination and vaccination', SYSDATE-12);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000005, 1005, DATE '2024-01-19', '16:45', 'Emergency consultation', 'COMPLETED', 'Road accident victim with minor injuries', SYSDATE-11);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000006, 1006, DATE '2024-01-20', '09:30', 'Diabetes follow-up', 'COMPLETED', 'Blood sugar monitoring and medication review', SYSDATE-10);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000007, 1007, DATE '2024-01-21', '13:00', 'Pregnancy checkup', 'COMPLETED', 'Second trimester routine examination', SYSDATE-9);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000008, 1008, DATE '2024-01-22', '15:30', 'Skin allergy consultation', 'COMPLETED', 'Allergic reaction to new medication', SYSDATE-8);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000009, 1009, DATE '2024-01-23', '10:00', 'Depression counseling', 'COMPLETED', 'Follow-up session for anxiety and depression', SYSDATE-7);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000010, 1010, DATE '2024-01-24', '14:30', 'Cancer screening', 'COMPLETED', 'Routine oncology screening and blood tests', SYSDATE-6);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000001, 1011, DATE '2024-01-25', '09:30', 'Cardiac follow-up', 'SCHEDULED', 'Post-treatment cardiac evaluation', SYSDATE-5);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000011, 1006, DATE '2024-01-26', '13:00', 'General health checkup', 'SCHEDULED', 'Annual comprehensive health examination', SYSDATE-4);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000012, 1001, DATE '2024-01-27', '15:30', 'Heart consultation', 'SCHEDULED', 'Cardiac risk assessment and ECG', SYSDATE-3);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000013, 1004, DATE '2024-01-28', '11:00', 'Child vaccination', 'SCHEDULED', 'Routine immunization schedule', SYSDATE-2);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000014, 1003, DATE '2024-01-29', '16:00', 'Joint pain consultation', 'SCHEDULED', 'Arthritis evaluation and treatment plan', SYSDATE-1);
INSERT INTO appointments VALUES (apt_seq.NEXTVAL, 10000015, 1002, DATE '2024-01-30', '10:15', 'Neurological assessment', 'SCHEDULED', 'Memory issues and cognitive evaluation', SYSDATE);

-- Insert Medical Records (Comprehensive Indian medical scenarios)
INSERT INTO medical_records VALUES (record_seq.NEXTVAL, 10000001, 1001, DATE '2024-01-15', 'Unstable Angina', 'Chest pain, breathlessness, sweating', 'Prescribed Ecosprin, Telma, lifestyle modifications', 'BP: 150/95, HR: 88, Temp: 98.6°F', DATE '2024-02-15', 'CONSULTATION');
INSERT INTO medical_records VALUES (record_seq.NEXTVAL, 10000002, 1002, DATE '2024-01-16', 'Migraine with Aura', 'Severe headache, visual disturbances, nausea', 'Prescribed pain management, stress reduction techniques', 'BP: 125/80, HR: 72, Normal neurological exam', DATE '2024-02-16', 'CONSULTATION');
INSERT INTO medical_records VALUES (record_seq.NEXTVAL, 10000003, 1003, DATE '2024-01-17', 'Medial Meniscus Tear', 'Knee pain, swelling, limited mobility', 'Physiotherapy, anti-inflammatory medication', 'Swelling present, restricted ROM', DATE '2024-03-17', 'CONSULTATION');
INSERT INTO medical_records VALUES (record_seq.NEXTVAL, 10000004, 1004, DATE '2024-01-18', 'Normal Growth and Development', 'No complaints, routine checkup', 'Vaccinations updated, growth chart normal', 'Height: 110cm, Weight: 18kg, Vitals normal', DATE '2024-07-18', 'CONSULTATION');
INSERT INTO medical_records VALUES (record_seq.NEXTVAL, 10000005, 1005, DATE '2024-01-19', 'Multiple Abrasions', 'Road traffic accident, conscious, stable', 'Wound cleaning, tetanus prophylaxis, observation', 'BP: 130/85, HR: 95, Alert and oriented', NULL, 'EMERGENCY');
INSERT INTO medical_records VALUES (record_seq.NEXTVAL, 10000006, 1006, DATE '2024-01-20', 'Type 2 Diabetes Mellitus', 'Polyuria, polydipsia, fatigue', 'Glycomet started, dietary counseling', 'FBS: 180mg/dl, HbA1c: 8.2%, BP: 140/90', DATE '2024-04-20', 'CONSULTATION');
INSERT INTO medical_records VALUES (record_seq.NEXTVAL, 10000007, 1007, DATE '2024-01-21', 'Normal Pregnancy - 20 weeks', 'No complaints, routine antenatal visit', 'Iron and folic acid supplements, regular monitoring', 'BP: 110/70, Weight gain appropriate', DATE '2024-02-21', 'CONSULTATION');
INSERT INTO medical_records VALUES (record_seq.NEXTVAL, 10000008, 1008, DATE '2024-01-22', 'Drug-induced Dermatitis', 'Skin rash, itching after antibiotic use', 'Antihistamines, topical steroids, drug discontinuation', 'Generalized erythematous rash', DATE '2024-02-05', 'CONSULTATION');
INSERT INTO medical_records VALUES (record_seq.NEXTVAL, 10000009, 1009, DATE '2024-01-23', 'Major Depressive Disorder', 'Low mood, sleep disturbances, loss of interest', 'Counseling sessions, antidepressant therapy', 'Mental status: Depressed mood, poor concentration', DATE '2024-03-23', 'CONSULTATION');
INSERT INTO medical_records VALUES (record_seq.NEXTVAL, 10000010, 1010, DATE '2024-01-24', 'Routine Cancer Screening', 'No symptoms, family history of cancer', 'Blood tests normal, imaging studies scheduled', 'General examination normal', DATE '2024-07-24', 'CONSULTATION');

-- Insert Prescriptions (Indian medication prescriptions)
INSERT INTO prescriptions VALUES (presc_seq.NEXTVAL, 1, 2, '75mg', 'Once daily after dinner', '30 days', 30, 'Take with food, continue indefinitely');
INSERT INTO prescriptions VALUES (presc_seq.NEXTVAL, 1, 3, '40mg', 'Once daily morning', '30 days', 30, 'Take on empty stomach, monitor BP');
INSERT INTO prescriptions VALUES (presc_seq.NEXTVAL, 2, 6, '400mg', 'Twice daily after meals', '5 days', 10, 'Complete the course, take with food');
INSERT INTO prescriptions VALUES (presc_seq.NEXTVAL, 3, 6, '400mg', 'Three times daily', '7 days', 21, 'For pain and inflammation');
INSERT INTO prescriptions VALUES (presc_seq.NEXTVAL, 5, 5, '625mg', 'Three times daily', '7 days', 21, 'Complete antibiotic course');
INSERT INTO prescriptions VALUES (presc_seq.NEXTVAL, 6, 4, '500mg', 'Twice daily before meals', '30 days', 60, 'Monitor blood sugar levels');
INSERT INTO prescriptions VALUES (presc_seq.NEXTVAL, 7, 9, '25mcg', 'Once daily morning', '30 days', 30, 'Take on empty stomach');
INSERT INTO prescriptions VALUES (presc_seq.NEXTVAL, 8, 10, '10mg', 'Once daily at bedtime', '15 days', 15, 'Avoid alcohol, may cause drowsiness');
INSERT INTO prescriptions VALUES (presc_seq.NEXTVAL, 9, 14, '1 tablet', 'Twice daily after meals', '30 days', 60, 'For mood stabilization');
INSERT INTO prescriptions VALUES (presc_seq.NEXTVAL, 1, 1, '500mg', 'SOS for fever', '5 days', 10, 'Maximum 4 tablets per day');

-- Insert Billing Records (Indian pricing in INR)
INSERT INTO billing VALUES (bill_seq.NEXTVAL, 10000001, 1, DATE '2024-01-15', 800.00, 125.50, 0.00, 'PAID', 'UPI', DATE '2024-01-15');
INSERT INTO billing VALUES (bill_seq.NEXTVAL, 10000002, 2, DATE '2024-01-16', 600.00, 45.25, 0.00, 'PAID', 'Cash', DATE '2024-01-16');
INSERT INTO billing VALUES (bill_seq.NEXTVAL, 10000003, 3, DATE '2024-01-17', 1200.00, 85.75, 500.00, 'PAID', 'Card', DATE '2024-01-20');
INSERT INTO billing VALUES (bill_seq.NEXTVAL, 10000004, 4, DATE '2024-01-18', 500.00, 0.00, 200.00, 'PAID', 'Insurance', DATE '2024-01-18');
INSERT INTO billing VALUES (bill_seq.NEXTVAL, 10000005, 5, DATE '2024-01-19', 1500.00, 180.00, 800.00, 'PENDING', NULL, NULL);
INSERT INTO billing VALUES (bill_seq.NEXTVAL, 10000006, 6, DATE '2024-01-20', 700.00, 65.50, 0.00, 'PAID', 'UPI', DATE '2024-01-21');
INSERT INTO billing VALUES (bill_seq.NEXTVAL, 10000007, 7, DATE '2024-01-21', 900.00, 28.00, 0.00, 'PAID', 'Cash', DATE '2024-01-21');
INSERT INTO billing VALUES (bill_seq.NEXTVAL, 10000008, 8, DATE '2024-01-22', 650.00, 95.25, 0.00, 'PARTIAL', 'Card', DATE '2024-01-25');
INSERT INTO billing VALUES (bill_seq.NEXTVAL, 10000009, 9, DATE '2024-01-23', 1100.00, 32.50, 0.00, 'PAID', 'Insurance', DATE '2024-01-24');
INSERT INTO billing VALUES (bill_seq.NEXTVAL, 10000010, 10, DATE '2024-01-24', 2500.00, 0.00, 1200.00, 'PENDING', NULL, NULL);
INSERT INTO billing VALUES (bill_seq.NEXTVAL, 10000011, 11, DATE '2024-01-25', 800.00, 75.25, 0.00, 'PENDING', NULL, NULL);
INSERT INTO billing VALUES (bill_seq.NEXTVAL, 10000012, 12, DATE '2024-01-26', 600.00, 0.00, 0.00, 'SCHEDULED', NULL, NULL);

COMMIT;