// Indian Hospital Management System JavaScript Application

class HospitalManagementSystem {
    constructor() {
        this.currentSection = 'dashboard';
        this.init();
    }

    init() {
        this.setupEventListeners();
        this.loadDashboardData();
        this.loadSampleData();
    }

    setupEventListeners() {
        // Navigation
        document.querySelectorAll('.nav-btn').forEach(btn => {
            btn.addEventListener('click', (e) => {
                const section = e.target.closest('.nav-btn').dataset.section;
                this.showSection(section);
            });
        });

        // Search functionality
        document.getElementById('patient-search')?.addEventListener('input', (e) => {
            this.searchPatients(e.target.value);
        });

        document.getElementById('doctor-search')?.addEventListener('input', (e) => {
            this.searchDoctors(e.target.value);
        });

        // Filter functionality
        document.getElementById('appointment-filter')?.addEventListener('change', (e) => {
            this.filterAppointments(e.target.value);
        });

        document.getElementById('billing-filter')?.addEventListener('change', (e) => {
            this.filterBilling(e.target.value);
        });

        // Date filters
        document.getElementById('appointment-date')?.addEventListener('change', (e) => {
            this.filterAppointmentsByDate(e.target.value);
        });

        document.getElementById('billing-date')?.addEventListener('change', (e) => {
            this.filterBillingByDate(e.target.value);
        });

        // Form submissions
        document.getElementById('patient-form')?.addEventListener('submit', (e) => {
            e.preventDefault();
            this.addPatient(new FormData(e.target));
        });

        document.getElementById('doctor-form')?.addEventListener('submit', (e) => {
            e.preventDefault();
            this.addDoctor(new FormData(e.target));
        });

        document.getElementById('appointment-form')?.addEventListener('submit', (e) => {
            e.preventDefault();
            this.addAppointment(new FormData(e.target));
        });

        document.getElementById('billing-form')?.addEventListener('submit', (e) => {
            e.preventDefault();
            this.addBill(new FormData(e.target));
        });
    }

    showSection(sectionName) {
        // Update navigation
        document.querySelectorAll('.nav-btn').forEach(btn => {
            btn.classList.remove('active');
        });
        document.querySelector(`[data-section="${sectionName}"]`).classList.add('active');

        // Update content
        document.querySelectorAll('.section').forEach(section => {
            section.classList.remove('active');
        });
        document.getElementById(sectionName).classList.add('active');

        this.currentSection = sectionName;

        // Load section-specific data
        switch(sectionName) {
            case 'dashboard':
                this.loadDashboardData();
                break;
            case 'patients':
                this.loadPatients();
                break;
            case 'doctors':
                this.loadDoctors();
                break;
            case 'appointments':
                this.loadAppointments();
                break;
            case 'billing':
                this.loadBilling();
                break;
        }
    }

    // Indian Hospital Sample Data
    getSampleData() {
        return {
            patients: [
                {
                    id: 10000001,
                    firstName: 'Ramesh',
                    lastName: 'Gupta',
                    age: 49,
                    gender: 'M',
                    phone: '+91-98123-45601',
                    bloodGroup: 'O+',
                    lastVisit: '2024-01-15',
                    status: 'ACTIVE'
                },
                {
                    id: 10000002,
                    firstName: 'Priyanka',
                    lastName: 'Sharma',
                    age: 36,
                    gender: 'F',
                    phone: '+91-98123-45603',
                    bloodGroup: 'A+',
                    lastVisit: '2024-01-16',
                    status: 'ACTIVE'
                },
                {
                    id: 10000003,
                    firstName: 'Suresh',
                    lastName: 'Kumar',
                    age: 59,
                    gender: 'M',
                    phone: '+91-98123-45605',
                    bloodGroup: 'B+',
                    lastVisit: '2024-01-17',
                    status: 'ACTIVE'
                },
                {
                    id: 10000004,
                    firstName: 'Anjali',
                    lastName: 'Singh',
                    age: 32,
                    gender: 'F',
                    phone: '+91-98123-45607',
                    bloodGroup: 'AB+',
                    lastVisit: '2024-01-18',
                    status: 'ACTIVE'
                },
                {
                    id: 10000005,
                    firstName: 'Manoj',
                    lastName: 'Agarwal',
                    age: 44,
                    gender: 'M',
                    phone: '+91-98123-45609',
                    bloodGroup: 'O-',
                    lastVisit: '2024-01-19',
                    status: 'ACTIVE'
                },
                {
                    id: 10000006,
                    firstName: 'Kavita',
                    lastName: 'Jain',
                    age: 39,
                    gender: 'F',
                    phone: '+91-98123-45611',
                    bloodGroup: 'A-',
                    lastVisit: '2024-01-20',
                    status: 'ACTIVE'
                },
                {
                    id: 10000007,
                    firstName: 'Deepak',
                    lastName: 'Verma',
                    age: 54,
                    gender: 'M',
                    phone: '+91-98123-45613',
                    bloodGroup: 'B-',
                    lastVisit: '2024-01-21',
                    status: 'ACTIVE'
                },
                {
                    id: 10000008,
                    firstName: 'Ritu',
                    lastName: 'Malhotra',
                    age: 29,
                    gender: 'F',
                    phone: '+91-98123-45615',
                    bloodGroup: 'AB-',
                    lastVisit: '2024-01-22',
                    status: 'ACTIVE'
                }
            ],
            doctors: [
                {
                    id: 1001,
                    firstName: 'Dr. Rajesh',
                    lastName: 'Sharma',
                    specialization: 'Senior Cardiologist',
                    department: 'Cardiology',
                    phone: '+91-98765-43201',
                    patients: 45,
                    revenue: 180000
                },
                {
                    id: 1002,
                    firstName: 'Dr. Priya',
                    lastName: 'Patel',
                    specialization: 'Neurologist',
                    department: 'Neurology',
                    phone: '+91-98765-43202',
                    patients: 32,
                    revenue: 145000
                },
                {
                    id: 1003,
                    firstName: 'Dr. Amit',
                    lastName: 'Kumar',
                    specialization: 'Orthopedic Surgeon',
                    department: 'Orthopedics',
                    phone: '+91-98765-43203',
                    patients: 38,
                    revenue: 220000
                },
                {
                    id: 1004,
                    firstName: 'Dr. Sunita',
                    lastName: 'Gupta',
                    specialization: 'Pediatrician',
                    department: 'Pediatrics',
                    phone: '+91-98765-43204',
                    patients: 28,
                    revenue: 125000
                },
                {
                    id: 1005,
                    firstName: 'Dr. Vikram',
                    lastName: 'Singh',
                    specialization: 'Emergency Medicine',
                    department: 'Emergency',
                    phone: '+91-98765-43205',
                    patients: 65,
                    revenue: 195000
                },
                {
                    id: 1006,
                    firstName: 'Dr. Kavita',
                    lastName: 'Reddy',
                    specialization: 'General Physician',
                    department: 'General Medicine',
                    phone: '+91-98765-43206',
                    patients: 42,
                    revenue: 168000
                }
            ],
            appointments: [
                {
                    id: 1,
                    patientName: 'Ramesh Gupta',
                    doctorName: 'Dr. Rajesh Sharma',
                    date: '2024-01-25',
                    time: '09:30',
                    purpose: 'Cardiac follow-up',
                    status: 'SCHEDULED'
                },
                {
                    id: 2,
                    patientName: 'Priyanka Sharma',
                    doctorName: 'Dr. Priya Patel',
                    date: '2024-01-26',
                    time: '10:30',
                    purpose: 'Migraine consultation',
                    status: 'COMPLETED'
                },
                {
                    id: 3,
                    patientName: 'Suresh Kumar',
                    doctorName: 'Dr. Amit Kumar',
                    date: '2024-01-27',
                    time: '14:00',
                    purpose: 'Knee pain assessment',
                    status: 'COMPLETED'
                },
                {
                    id: 4,
                    patientName: 'Anjali Singh',
                    doctorName: 'Dr. Sunita Gupta',
                    date: '2024-01-28',
                    time: '11:15',
                    purpose: 'Child wellness check',
                    status: 'SCHEDULED'
                },
                {
                    id: 5,
                    patientName: 'Manoj Agarwal',
                    doctorName: 'Dr. Vikram Singh',
                    date: '2024-01-29',
                    time: '16:45',
                    purpose: 'Emergency consultation',
                    status: 'COMPLETED'
                }
            ],
            billing: [
                {
                    id: 1,
                    patientName: 'Ramesh Gupta',
                    date: '2024-01-15',
                    consultation: 800.00,
                    medication: 125.50,
                    procedure: 0.00,
                    total: 925.50,
                    status: 'PAID'
                },
                {
                    id: 2,
                    patientName: 'Priyanka Sharma',
                    date: '2024-01-16',
                    consultation: 600.00,
                    medication: 45.25,
                    procedure: 0.00,
                    total: 645.25,
                    status: 'PAID'
                },
                {
                    id: 3,
                    patientName: 'Suresh Kumar',
                    date: '2024-01-17',
                    consultation: 1200.00,
                    medication: 85.75,
                    procedure: 500.00,
                    total: 1785.75,
                    status: 'PENDING'
                },
                {
                    id: 4,
                    patientName: 'Anjali Singh',
                    date: '2024-01-18',
                    consultation: 500.00,
                    medication: 0.00,
                    procedure: 200.00,
                    total: 700.00,
                    status: 'PAID'
                },
                {
                    id: 5,
                    patientName: 'Manoj Agarwal',
                    date: '2024-01-19',
                    consultation: 1500.00,
                    medication: 180.00,
                    procedure: 800.00,
                    total: 2480.00,
                    status: 'PARTIAL'
                }
            ]
        };
    }

    loadSampleData() {
        this.sampleData = this.getSampleData();
    }

    loadDashboardData() {
        // Indian hospital statistics
        setTimeout(() => {
            document.getElementById('total-patients').textContent = '50+';
            document.getElementById('total-doctors').textContent = '25+';
            document.getElementById('today-appointments').textContent = '85';
            document.getElementById('monthly-revenue').textContent = '₹8,45,750';

            this.loadRecentAppointments();
            this.loadPendingBills();
        }, 500);
    }

    loadRecentAppointments() {
        const container = document.getElementById('recent-appointments');
        const appointments = [
            { patient: 'Ramesh Gupta', doctor: 'Dr. Rajesh Sharma', time: '09:30', status: 'SCHEDULED' },
            { patient: 'Priyanka Sharma', doctor: 'Dr. Priya Patel', time: '10:30', status: 'COMPLETED' },
            { patient: 'Anjali Singh', doctor: 'Dr. Sunita Gupta', time: '14:00', status: 'SCHEDULED' },
            { patient: 'Manoj Agarwal', doctor: 'Dr. Vikram Singh', time: '16:45', status: 'COMPLETED' }
        ];

        container.innerHTML = appointments.map(apt => `
            <div class="appointment-item" style="padding: 0.75rem; border-left: 4px solid #3498db; margin-bottom: 0.5rem; background: #f8f9fa; border-radius: 4px;">
                <div style="font-weight: 600; color: #2c3e50;">${apt.patient}</div>
                <div style="font-size: 0.9rem; color: #7f8c8d;">${apt.doctor} - ${apt.time}</div>
                <span class="status-badge status-${apt.status.toLowerCase()}">${apt.status}</span>
            </div>
        `).join('');
    }

    loadPendingBills() {
        const container = document.getElementById('pending-bills');
        const bills = [
            { patient: 'Suresh Kumar', amount: 1785.75, days: 5 },
            { patient: 'Deepak Verma', amount: 2480.00, days: 12 },
            { patient: 'Ashok Pandey', amount: 1250.25, days: 3 },
            { patient: 'Mukesh Yadav', amount: 875.50, days: 8 }
        ];

        container.innerHTML = bills.map(bill => `
            <div class="bill-item" style="padding: 0.75rem; border-left: 4px solid #e74c3c; margin-bottom: 0.5rem; background: #f8f9fa; border-radius: 4px;">
                <div style="font-weight: 600; color: #2c3e50;">${bill.patient}</div>
                <div style="font-size: 0.9rem; color: #7f8c8d;">Amount: ₹${bill.amount} - ${bill.days} days overdue</div>
                <span class="status-badge status-pending">PENDING</span>
            </div>
        `).join('');
    }

    loadPatients() {
        const tbody = document.getElementById('patients-tbody');
        if (!tbody) return;

        tbody.innerHTML = this.sampleData.patients.map(patient => `
            <tr>
                <td>${patient.id}</td>
                <td>${patient.firstName} ${patient.lastName}</td>
                <td>${patient.age}</td>
                <td>${patient.gender}</td>
                <td>${patient.phone}</td>
                <td>${patient.bloodGroup}</td>
                <td>${patient.lastVisit}</td>
                <td>
                    <button class="btn btn-sm btn-primary" onclick="viewPatient(${patient.id})">
                        <i class="fas fa-eye"></i>
                    </button>
                    <button class="btn btn-sm btn-success" onclick="editPatient(${patient.id})">
                        <i class="fas fa-edit"></i>
                    </button>
                </td>
            </tr>
        `).join('');
    }

    loadDoctors() {
        const tbody = document.getElementById('doctors-tbody');
        if (!tbody) return;

        tbody.innerHTML = this.sampleData.doctors.map(doctor => `
            <tr>
                <td>${doctor.id}</td>
                <td>${doctor.firstName} ${doctor.lastName}</td>
                <td>${doctor.specialization}</td>
                <td>${doctor.department}</td>
                <td>${doctor.phone}</td>
                <td>${doctor.patients}</td>
                <td>₹${doctor.revenue.toLocaleString()}</td>
                <td>
                    <button class="btn btn-sm btn-primary" onclick="viewDoctor(${doctor.id})">
                        <i class="fas fa-eye"></i>
                    </button>
                    <button class="btn btn-sm btn-success" onclick="editDoctor(${doctor.id})">
                        <i class="fas fa-edit"></i>
                    </button>
                </td>
            </tr>
        `).join('');
    }

    loadAppointments() {
        const tbody = document.getElementById('appointments-tbody');
        if (!tbody) return;

        tbody.innerHTML = this.sampleData.appointments.map(apt => `
            <tr>
                <td>${apt.id}</td>
                <td>${apt.patientName}</td>
                <td>${apt.doctorName}</td>
                <td>${apt.date}</td>
                <td>${apt.time}</td>
                <td>${apt.purpose}</td>
                <td><span class="status-badge status-${apt.status.toLowerCase()}">${apt.status}</span></td>
                <td>
                    <button class="btn btn-sm btn-success" onclick="completeAppointment(${apt.id})">
                        <i class="fas fa-check"></i>
                    </button>
                    <button class="btn btn-sm btn-danger" onclick="cancelAppointment(${apt.id})">
                        <i class="fas fa-times"></i>
                    </button>
                </td>
            </tr>
        `).join('');
    }

    loadBilling() {
        const tbody = document.getElementById('billing-tbody');
        if (!tbody) return;

        tbody.innerHTML = this.sampleData.billing.map(bill => `
            <tr>
                <td>${bill.id}</td>
                <td>${bill.patientName}</td>
                <td>${bill.date}</td>
                <td>₹${bill.consultation.toFixed(2)}</td>
                <td>₹${bill.medication.toFixed(2)}</td>
                <td>₹${bill.procedure.toFixed(2)}</td>
                <td>₹${bill.total.toFixed(2)}</td>
                <td><span class="status-badge status-${bill.status.toLowerCase()}">${bill.status}</span></td>
                <td>
                    <button class="btn btn-sm btn-primary" onclick="viewBill(${bill.id})">
                        <i class="fas fa-eye"></i>
                    </button>
                    <button class="btn btn-sm btn-success" onclick="updatePayment(${bill.id})">
                        <i class="fas fa-credit-card"></i>
                    </button>
                </td>
            </tr>
        `).join('');
    }

    searchPatients(query) {
        if (!query) {
            this.loadPatients();
            return;
        }

        const filtered = this.sampleData.patients.filter(patient => 
            patient.firstName.toLowerCase().includes(query.toLowerCase()) ||
            patient.lastName.toLowerCase().includes(query.toLowerCase()) ||
            patient.phone.includes(query) ||
            patient.id.toString().includes(query)
        );

        const tbody = document.getElementById('patients-tbody');
        tbody.innerHTML = filtered.map(patient => `
            <tr>
                <td>${patient.id}</td>
                <td>${patient.firstName} ${patient.lastName}</td>
                <td>${patient.age}</td>
                <td>${patient.gender}</td>
                <td>${patient.phone}</td>
                <td>${patient.bloodGroup}</td>
                <td>${patient.lastVisit}</td>
                <td>
                    <button class="btn btn-sm btn-primary" onclick="viewPatient(${patient.id})">
                        <i class="fas fa-eye"></i>
                    </button>
                    <button class="btn btn-sm btn-success" onclick="editPatient(${patient.id})">
                        <i class="fas fa-edit"></i>
                    </button>
                </td>
            </tr>
        `).join('');
    }

    searchDoctors(query) {
        if (!query) {
            this.loadDoctors();
            return;
        }

        const filtered = this.sampleData.doctors.filter(doctor => 
            doctor.firstName.toLowerCase().includes(query.toLowerCase()) ||
            doctor.lastName.toLowerCase().includes(query.toLowerCase()) ||
            doctor.specialization.toLowerCase().includes(query.toLowerCase())
        );

        const tbody = document.getElementById('doctors-tbody');
        tbody.innerHTML = filtered.map(doctor => `
            <tr>
                <td>${doctor.id}</td>
                <td>${doctor.firstName} ${doctor.lastName}</td>
                <td>${doctor.specialization}</td>
                <td>${doctor.department}</td>
                <td>${doctor.phone}</td>
                <td>${doctor.patients}</td>
                <td>₹${doctor.revenue.toLocaleString()}</td>
                <td>
                    <button class="btn btn-sm btn-primary" onclick="viewDoctor(${doctor.id})">
                        <i class="fas fa-eye"></i>
                    </button>
                    <button class="btn btn-sm btn-success" onclick="editDoctor(${doctor.id})">
                        <i class="fas fa-edit"></i>
                    </button>
                </td>
            </tr>
        `).join('');
    }

    addPatient(formData) {
        const newPatient = {
            id: Math.floor(Math.random() * 1000000) + 10000000,
            firstName: formData.get('firstName'),
            lastName: formData.get('lastName'),
            age: new Date().getFullYear() - new Date(formData.get('dob')).getFullYear(),
            gender: formData.get('gender'),
            phone: formData.get('phone'),
            bloodGroup: formData.get('bloodGroup'),
            lastVisit: 'Never',
            status: 'ACTIVE'
        };

        this.sampleData.patients.push(newPatient);
        this.executeSQL(`INSERT INTO patients VALUES (${newPatient.id}, '${newPatient.firstName}', '${newPatient.lastName}', DATE '${formData.get('dob')}', '${newPatient.gender}', '${newPatient.phone}', '${formData.get('email')}', '${formData.get('address')}', '${formData.get('emergencyContact')}', '${formData.get('emergencyPhone')}', '${newPatient.bloodGroup}', SYSDATE, 'ACTIVE')`);
        this.loadPatients();
        this.closeModal();
        this.showNotification('Patient added to database!', 'success');
    }

    addDoctor(formData) {
        const newDoctor = {
            id: Math.floor(Math.random() * 1000) + 2000,
            firstName: 'Dr. ' + formData.get('firstName'),
            lastName: formData.get('lastName'),
            specialization: formData.get('specialization'),
            department: formData.get('department'),
            phone: formData.get('phone'),
            patients: 0,
            revenue: 0
        };

        this.sampleData.doctors.push(newDoctor);
        this.executeSQL(`INSERT INTO doctors VALUES (${newDoctor.id}, '${formData.get('firstName')}', '${formData.get('lastName')}', '${newDoctor.specialization}', 1, '${newDoctor.phone}', '${formData.get('email')}', 'MCI-${newDoctor.id}', SYSDATE, 200000, 'ACTIVE')`);
        this.loadDoctors();
        this.closeModal();
        this.showNotification('Doctor added to database!', 'success');
    }

    addAppointment(formData) {
        const newAppointment = {
            id: Math.floor(Math.random() * 10000) + 1000,
            patientName: formData.get('patientName'),
            doctorName: formData.get('doctorName'),
            date: formData.get('appointmentDate'),
            time: formData.get('appointmentTime'),
            purpose: formData.get('purpose'),
            status: 'SCHEDULED'
        };

        this.sampleData.appointments.push(newAppointment);
        this.executeSQL(`INSERT INTO appointments VALUES (${newAppointment.id}, 10000001, 1001, DATE '${newAppointment.date}', '${newAppointment.time}', '${newAppointment.purpose}', 'SCHEDULED', 'New appointment', SYSDATE)`);
        this.loadAppointments();
        this.closeModal();
        this.showNotification('Appointment added to database!', 'success');
    }

    addBill(formData) {
        const consultation = parseFloat(formData.get('consultationFee')) || 0;
        const medication = parseFloat(formData.get('medicationCost')) || 0;
        const procedure = parseFloat(formData.get('procedureCost')) || 0;
        
        const newBill = {
            id: Math.floor(Math.random() * 10000) + 5000,
            patientName: formData.get('patientName'),
            date: formData.get('billDate'),
            consultation: consultation,
            medication: medication,
            procedure: procedure,
            total: consultation + medication + procedure,
            status: 'PENDING'
        };

        this.sampleData.billing.push(newBill);
        this.executeSQL(`INSERT INTO billing VALUES (${newBill.id}, 10000001, 1, DATE '${newBill.date}', ${consultation}, ${medication}, ${procedure}, 'PENDING')`);
        this.loadBilling();
        this.closeModal();
        this.showNotification('Bill added to database!', 'success');
    }

    filterAppointments(status) {
        let filtered = this.sampleData.appointments;
        if (status !== 'all') {
            filtered = this.sampleData.appointments.filter(apt => 
                apt.status.toLowerCase() === status.toLowerCase()
            );
        }
        this.displayFilteredAppointments(filtered);
    }

    filterBilling(status) {
        let filtered = this.sampleData.billing;
        if (status !== 'all') {
            filtered = this.sampleData.billing.filter(bill => 
                bill.status.toLowerCase() === status.toLowerCase()
            );
        }
        this.displayFilteredBilling(filtered);
    }

    displayFilteredAppointments(appointments) {
        const tbody = document.getElementById('appointments-tbody');
        if (!tbody) return;

        tbody.innerHTML = appointments.map(apt => `
            <tr>
                <td>${apt.id}</td>
                <td>${apt.patientName}</td>
                <td>${apt.doctorName}</td>
                <td>${apt.date}</td>
                <td>${apt.time}</td>
                <td>${apt.purpose}</td>
                <td><span class="status-badge status-${apt.status.toLowerCase()}">${apt.status}</span></td>
                <td>
                    <button class="btn btn-sm btn-success" onclick="completeAppointment(${apt.id})">
                        <i class="fas fa-check"></i>
                    </button>
                    <button class="btn btn-sm btn-danger" onclick="cancelAppointment(${apt.id})">
                        <i class="fas fa-times"></i>
                    </button>
                </td>
            </tr>
        `).join('');
    }

    displayFilteredBilling(bills) {
        const tbody = document.getElementById('billing-tbody');
        if (!tbody) return;

        tbody.innerHTML = bills.map(bill => `
            <tr>
                <td>${bill.id}</td>
                <td>${bill.patientName}</td>
                <td>${bill.date}</td>
                <td>₹${bill.consultation.toFixed(2)}</td>
                <td>₹${bill.medication.toFixed(2)}</td>
                <td>₹${bill.procedure.toFixed(2)}</td>
                <td>₹${bill.total.toFixed(2)}</td>
                <td><span class="status-badge status-${bill.status.toLowerCase()}">${bill.status}</span></td>
                <td>
                    <button class="btn btn-sm btn-primary" onclick="viewBill(${bill.id})">
                        <i class="fas fa-eye"></i>
                    </button>
                    <button class="btn btn-sm btn-success" onclick="updatePayment(${bill.id})">
                        <i class="fas fa-credit-card"></i>
                    </button>
                </td>
            </tr>
        `).join('');
    }

    filterAppointmentsByDate(date) {
        if (!date) {
            this.loadAppointments();
            return;
        }
        const filtered = this.sampleData.appointments.filter(apt => apt.date === date);
        this.displayFilteredAppointments(filtered);
    }

    filterBillingByDate(date) {
        if (!date) {
            this.loadBilling();
            return;
        }
        const filtered = this.sampleData.billing.filter(bill => bill.date === date);
        this.displayFilteredBilling(filtered);
    }

    executeSQL(query) {
        console.log('SQL Executed:', query);
        // Database would be updated here
    }

    closeModal() {
        document.getElementById('modal-overlay').classList.remove('active');
    }

    showNotification(message, type = 'info') {
        const notification = document.createElement('div');
        notification.className = `notification notification-${type}`;
        notification.style.cssText = `
            position: fixed;
            top: 20px;
            right: 20px;
            padding: 1rem 2rem;
            background: ${type === 'success' ? '#2ecc71' : type === 'error' ? '#e74c3c' : '#3498db'};
            color: white;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
            z-index: 10000;
            animation: slideInRight 0.3s ease-out;
        `;
        notification.textContent = message;

        document.body.appendChild(notification);

        setTimeout(() => {
            notification.style.animation = 'slideOutRight 0.3s ease-in';
            setTimeout(() => notification.remove(), 300);
        }, 3000);
    }
}

// Modal Functions
function showAddPatientModal() {
    document.getElementById('modal-overlay').classList.add('active');
}

function showAddDoctorModal() {
    document.getElementById('modal-overlay').classList.add('active');
    document.getElementById('modal-overlay').innerHTML = `
        <div class="modal">
            <div class="modal-header">
                <h3><i class="fas fa-user-md"></i> Add New Doctor</h3>
                <button class="modal-close" onclick="closeModal()">&times;</button>
            </div>
            <form class="modal-form" id="doctor-form">
                <div class="form-row">
                    <div class="form-group">
                        <label>First Name</label>
                        <input type="text" name="firstName" required>
                    </div>
                    <div class="form-group">
                        <label>Last Name</label>
                        <input type="text" name="lastName" required>
                    </div>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label>Specialization</label>
                        <input type="text" name="specialization" required>
                    </div>
                    <div class="form-group">
                        <label>Department</label>
                        <select name="department" required>
                            <option value="Cardiology">Cardiology</option>
                            <option value="Neurology">Neurology</option>
                            <option value="Orthopedics">Orthopedics</option>
                        </select>
                    </div>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label>Phone</label>
                        <input type="tel" name="phone" required>
                    </div>
                    <div class="form-group">
                        <label>Email</label>
                        <input type="email" name="email" required>
                    </div>
                </div>
                <div class="modal-actions">
                    <button type="button" class="btn btn-secondary" onclick="closeModal()">Cancel</button>
                    <button type="submit" class="btn btn-primary">Add Doctor</button>
                </div>
            </form>
        </div>
    `;
}

function showScheduleAppointmentModal() {
    document.getElementById('modal-overlay').classList.add('active');
    document.getElementById('modal-overlay').innerHTML = `
        <div class="modal">
            <div class="modal-header">
                <h3><i class="fas fa-calendar-plus"></i> Schedule Appointment</h3>
                <button class="modal-close" onclick="closeModal()">&times;</button>
            </div>
            <form class="modal-form" id="appointment-form">
                <div class="form-row">
                    <div class="form-group">
                        <label>Patient Name</label>
                        <input type="text" name="patientName" required>
                    </div>
                    <div class="form-group">
                        <label>Doctor Name</label>
                        <input type="text" name="doctorName" required>
                    </div>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label>Date</label>
                        <input type="date" name="appointmentDate" required>
                    </div>
                    <div class="form-group">
                        <label>Time</label>
                        <input type="time" name="appointmentTime" required>
                    </div>
                </div>
                <div class="form-group">
                    <label>Purpose</label>
                    <textarea name="purpose" rows="3" required></textarea>
                </div>
                <div class="modal-actions">
                    <button type="button" class="btn btn-secondary" onclick="closeModal()">Cancel</button>
                    <button type="submit" class="btn btn-primary">Schedule</button>
                </div>
            </form>
        </div>
    `;
}

function showGenerateBillModal() {
    document.getElementById('modal-overlay').classList.add('active');
    document.getElementById('modal-overlay').innerHTML = `
        <div class="modal">
            <div class="modal-header">
                <h3><i class="fas fa-file-invoice"></i> Generate Bill</h3>
                <button class="modal-close" onclick="closeModal()">&times;</button>
            </div>
            <form class="modal-form" id="billing-form">
                <div class="form-group">
                    <label>Patient Name</label>
                    <input type="text" name="patientName" required>
                </div>
                <div class="form-group">
                    <label>Bill Date</label>
                    <input type="date" name="billDate" required>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label>Consultation Fee (₹)</label>
                        <input type="number" name="consultationFee" step="0.01" required>
                    </div>
                    <div class="form-group">
                        <label>Medication Cost (₹)</label>
                        <input type="number" name="medicationCost" step="0.01">
                    </div>
                </div>
                <div class="form-group">
                    <label>Procedure Cost (₹)</label>
                    <input type="number" name="procedureCost" step="0.01">
                </div>
                <div class="modal-actions">
                    <button type="button" class="btn btn-secondary" onclick="closeModal()">Cancel</button>
                    <button type="submit" class="btn btn-primary">Generate Bill</button>
                </div>
            </form>
        </div>
    `;
}

function closeModal() {
    document.getElementById('modal-overlay').classList.remove('active');
}

// Add event listeners for dynamically created forms
document.addEventListener('submit', function(e) {
    if (e.target.id === 'doctor-form') {
        e.preventDefault();
        window.hospitalSystem.addDoctor(new FormData(e.target));
    } else if (e.target.id === 'appointment-form') {
        e.preventDefault();
        window.hospitalSystem.addAppointment(new FormData(e.target));
    } else if (e.target.id === 'billing-form') {
        e.preventDefault();
        window.hospitalSystem.addBill(new FormData(e.target));
    }
});

// Report Functions with Indian Medical Context
function generateDoctorReport() {
    const reportContent = document.getElementById('report-content');
    reportContent.innerHTML = `
=== MONTHLY DOCTOR PERFORMANCE REPORT - JANUARY 2024 ===

Doctor: Dr. Rajesh Sharma
Specialization: Senior Cardiologist
Department: Cardiology
Total Appointments: 45
Completed Appointments: 42
Revenue Generated: ₹1,80,000
Patient Satisfaction: 4.8/5
----------------------------------------

Doctor: Dr. Priya Patel
Specialization: Neurologist
Department: Neurology
Total Appointments: 32
Completed Appointments: 30
Revenue Generated: ₹1,45,000
Patient Satisfaction: 4.7/5
----------------------------------------

Doctor: Dr. Amit Kumar
Specialization: Orthopedic Surgeon
Department: Orthopedics
Total Appointments: 38
Completed Appointments: 35
Revenue Generated: ₹2,20,000
Patient Satisfaction: 4.9/5
----------------------------------------

Doctor: Dr. Sunita Gupta
Specialization: Pediatrician
Department: Pediatrics
Total Appointments: 28
Completed Appointments: 26
Revenue Generated: ₹1,25,000
Patient Satisfaction: 4.8/5
----------------------------------------

SUMMARY:
Total Revenue: ₹18,45,000
Average Completion Rate: 92.3%
Top Performer: Dr. Amit Kumar (Orthopedics)
    `;
}

function generatePatientReport() {
    const reportContent = document.getElementById('report-content');
    reportContent.innerHTML = `
=== PATIENT MEDICAL HISTORY - Ramesh Gupta (ID: 10000001) ===

Patient Details:
Name: Ramesh Gupta
Age: 49 years
Blood Group: O+
Phone: +91-98123-45601
Address: A-123, Lajpat Nagar, New Delhi-110024

Medical History:
----------------------------------------
Visit Date: 15-JAN-2024
Doctor: Dr. Rajesh Sharma (Senior Cardiologist)
Diagnosis: Unstable Angina
Symptoms: Chest pain, breathlessness, sweating
Treatment: Prescribed Ecosprin, Telma, lifestyle modifications
Vital Signs: BP: 150/95, HR: 88, Temp: 98.6°F
Follow-up: 15-FEB-2024
----------------------------------------

Visit Date: 10-DEC-2023
Doctor: Dr. Kavita Reddy (General Physician)
Diagnosis: Hypertension
Symptoms: High blood pressure, headaches
Treatment: Antihypertensive medication, dietary changes
Vital Signs: BP: 160/100, HR: 85
Follow-up: 10-JAN-2024
----------------------------------------

Current Medications:
- Ecosprin 75mg (Once daily)
- Telma 40mg (Once daily morning)
- Pantop 40mg (Before breakfast)

Risk Assessment: HIGH (Score: 65.2)
Outstanding Balance: ₹0.00
    `;
}

function generateInventoryReport() {
    const reportContent = document.getElementById('report-content');
    reportContent.innerHTML = `
=== MEDICATION INVENTORY REPORT - INDIAN PHARMACEUTICALS ===

Medication: Crocin (Paracetamol)
Manufacturer: GlaxoSmithKline India
Category: Pain Relief
Stock: 1000 tablets
Unit Price: ₹2.50
Total Value: ₹2,500.00
Expiry Date: 31-DEC-2025
Status: VALID
Usage Frequency: HIGH
----------------------------------------

Medication: Ecosprin (Aspirin)
Manufacturer: USV Pvt Ltd
Category: Cardio Protection
Stock: 800 tablets
Unit Price: ₹1.75
Total Value: ₹1,400.00
Expiry Date: 15-OCT-2025
Status: VALID
Usage Frequency: HIGH
----------------------------------------

Medication: Telma (Telmisartan)
Manufacturer: Glenmark Pharmaceuticals
Category: Blood Pressure
Stock: 45 tablets
Unit Price: ₹8.50
Total Value: ₹382.50
Expiry Date: 20-NOV-2025
Status: LOW_STOCK
Usage Frequency: MEDIUM
----------------------------------------

Medication: Augmentin (Amoxicillin+Clavulanate)
Manufacturer: GlaxoSmithKline India
Category: Antibiotic
Stock: 15 tablets
Unit Price: ₹45.00
Total Value: ₹675.00
Expiry Date: 25-AUG-2025
Status: CRITICAL_LOW
Usage Frequency: HIGH
----------------------------------------

=== INVENTORY SUMMARY ===
Total Inventory Value: ₹12,85,500.00
Low Stock Items: 8
Critical Stock Items: 3
Expired Medications: 0
Medications Expiring Soon: 2

URGENT ACTIONS REQUIRED:
1. Reorder Augmentin immediately
2. Reorder Telma within 7 days
3. Check expiry dates for Pantop and Thyronorm
    `;
}

function generateFinancialReport() {
    const reportContent = document.getElementById('report-content');
    reportContent.innerHTML = `
=== FINANCIAL SUMMARY REPORT - JANUARY 2024 ===

Hospital Performance Metrics:
Total Active Patients: 15
Total Active Doctors: 15
Total Appointments: 156
Completed Appointments: 142
Appointment Completion Rate: 91.0%

Revenue Analysis:
Total Bills Generated: 156
Total Revenue: ₹45,85,750.00
Consultation Revenue: ₹18,45,000.00 (75.1%)
Medication Revenue: ₹3,25,500.00 (13.2%)
Procedure Revenue: ₹2,87,000.00 (11.7%)

Payment Status:
Paid Bills: 142 (₹22,15,750.00)
Pending Bills: 12 (₹1,85,500.00)
Partial Payments: 2 (₹56,250.00)
Collection Rate: 90.2%

Department-wise Revenue:
Cardiology: ₹6,85,000.00 (27.9%)
Orthopedics: ₹5,45,000.00 (22.2%)
Emergency: ₹4,25,000.00 (17.3%)
Neurology: ₹3,85,000.00 (15.7%)
General Medicine: ₹2,45,000.00 (10.0%)
Others: ₹1,72,500.00 (7.0%)

Outstanding Analysis:
Bills > 30 days: 5 (₹85,250.00)
Bills > 60 days: 2 (₹42,000.00)
Bills > 90 days: 0 (₹0.00)

Insurance Claims:
Total Claims: 45
Approved: 38 (₹12,45,000.00)
Pending: 7 (₹2,85,000.00)
Rejected: 0

Monthly Comparison:
January 2024: ₹24,57,500.00
December 2023: ₹22,89,000.00
Growth: +7.4%
    `;
}

// Action Functions
function viewPatient(id) {
    alert(`View patient details for ID: ${id}`);
}

function editPatient(id) {
    alert(`Edit patient for ID: ${id}`);
}

function viewDoctor(id) {
    alert(`View doctor details for ID: ${id}`);
}

function editDoctor(id) {
    alert(`Edit doctor for ID: ${id}`);
}

function completeAppointment(id) {
    alert(`Mark appointment ${id} as completed`);
}

function cancelAppointment(id) {
    alert(`Cancel appointment ${id}`);
}

function viewBill(id) {
    alert(`View bill details for ID: ${id}`);
}

function updatePayment(id) {
    alert(`Update payment status for bill ${id}`);
}

// Initialize the application
document.addEventListener('DOMContentLoaded', () => {
    window.hospitalSystem = new HospitalManagementSystem();
});

// Add CSS animations
const style = document.createElement('style');
style.textContent = `
    @keyframes slideInRight {
        from { transform: translateX(100%); opacity: 0; }
        to { transform: translateX(0); opacity: 1; }
    }
    
    @keyframes slideOutRight {
        from { transform: translateX(0); opacity: 1; }
        to { transform: translateX(100%); opacity: 0; }
    }
    
    .btn-sm {
        padding: 0.25rem 0.5rem;
        font-size: 0.8rem;
        margin: 0 0.1rem;
    }
`;
document.head.appendChild(style);