# 🏥 Hospital Management System (HMS)

A **full UML system design and Java implementation** for a Hospital Management System. The project covers a multi-actor healthcare platform with use case diagrams, class diagram, ERD, and 4 sequence diagrams — alongside Java class stubs for all entities and management modules, plus a MySQL database schema.

---

## 📋 System Overview

The HMS manages the full lifecycle of hospital operations — patient registration, appointment scheduling, clinical consultations (in-person and telemedicine), lab testing, pharmaceutical dispensing, insurance processing, and financial billing — coordinated across 7 actor roles.

---

## 👥 Actors

| Actor | Responsibilities |
|-------|----------------|
| **Patient** | Register, schedule appointments, view medical history, receive prescriptions/results, make payments, submit insurance claims |
| **Doctor** | Diagnose patients, prescribe medication, order lab tests, update treatment plans, suggest consultation type |
| **Nurse** | Assist doctors, access patient records |
| **Lab Technician** | Perform tests, record and transmit test results |
| **Pharmacist** | Dispense medication, update pharmacy inventory |
| **Healthcare Provider** | Access patient records (base actor for Doctor and Nurse) |
| **Insurance Company** | Process insurance claims |

---

## 🧩 Use Cases (29 use cases)

### Patient
Register, Schedule Appointment, Choose Date/Time, Receive Appointment Reminders, Provide Personal and Medical Information, Clinical Consultation, Telemedicine Consultation, View Medical History, Receive Test Results, Receive Prescription, Make Payment, Online Payment, Hospital Payment, Submit Insurance Claim, Fill Evaluation Form

### Doctor
Access Patient Records, Suggest Consultation Type, Diagnose Patient Condition, Prescribe Medication (Paper/Electronic), Specify Dosage and Frequency, Update Treatment Plan, Order Lab Test

### Lab Technician
Perform Tests, Record Test Results, Receive Test Results

### Pharmacist
Dispense Medication, Update Inventory

### Insurance Company
Process Insurance, Submit Insurance Claim

---

## 🏗️ Class Hierarchy

```
HospitalManagementSystem
├── ManagementModules (base)
│   ├── ClinicalManagementModule
│   ├── LaboratoryManagementModule
│   ├── PharmaceuticalManagementModule
│   └── FinancialManagementModule
├── HealthcareProvider (base)
│   ├── Doctor
│   └── Nurse
├── Patient
├── LabTechnician
├── Pharmacist
├── Insurance
├── InsuranceContract
└── MedicalRecord
```

---

## ☕ Java Implementation

| Class | Key Methods |
|-------|-------------|
| `Patient` | `register()`, `scheduleAppointments()`, `receiveResults()`, `receivePrescription()`, `makePayment()`, `submitInsuranceClaim()`, `viewMedicalHistory()` |
| `Doctor` | `diagnosePatient()`, `prescribeMedication()`, `orderLabTests()`, `updateTreatmentPlan()`, `suggestConsultationType()` |
| `Nurse` | `assistDoctor()` |
| `LabTechnician` | `performTests()`, `recordTestResults()` |
| `Pharmacist` | `dispenceMedication()`, `updateInventory()` |
| `HealthcareProvider` | `accessPatientRecords()` |
| `Insurance` | `processInsurance()` |
| `ClinicalManagementModule` | `managePatientRecords()`, `managePatientAppointments()`, `manageTreatmentPlans()`, `allocatePatientBeds()`, `processPatientDischarge()` |
| `LaboratoryManagementModule` | `trackLabTests()`, `trackResults()`, `manageLabInventory()`, `trackEquipments()` |
| `PharmaceuticalManagementModule` | `manageMedicationInventory()`, `manageMedicationDispencing()`, `trackMedicationStock()`, `generateAlerts()` |
| `FinancialManagementModule` | `handleBilling()`, `handleInsuranceClaims()`, `generateInvoice()`, `trachPayments()` |
| `ManagementModules` | `generateReports()` |

---

## 🗄️ Database Schema

MySQL schema covering all core entities — `Patient`, `HealthcareProvider` (with discriminator for Doctor/Nurse), `LabTechnician`, `Pharmacist`, `Insurance`, `InsuranceContract`, `ManagementModules`, `HospitalManagementSystem`, `MedicalRecord`.

```bash
# Import schema
mysql -u root -p hospital_db < database/schema.sql
```

---

## 📊 UML Diagrams (7 diagrams)

| Diagram | Type | Description |
|---------|------|-------------|
| HMS Use Case Diagram | Use Case | All 7 actors and 29 use cases |
| Class Diagram | Class | Full class hierarchy with relationships |
| Entity Relationship Diagram | ERD | Database entity model |
| HMS Sequence Diagram | Sequence | Primary patient flow |
| HMS (sd2) | Sequence | Secondary interaction flow |
| HMSsd3 | Sequence | Lab/pharmaceutical flow |
| HMSsd4 | Sequence | Insurance/payment flow |

---

## 📁 Project Structure

```
hospital-management-system/
├── README.md
├── .gitignore
├── .gitattributes
├── src/main/java/
│   ├── HospitalManagementSystem.java    # Root system class
│   ├── ManagementModules.java           # Base module class
│   ├── ClinicalManagementModule.java    # Patient records, appointments, beds
│   ├── LaboratoryManagementModule.java  # Lab tests, equipment, compliance
│   ├── PharmaceuticalManagementModule.java # Medication inventory and dispensing
│   ├── FinancialManagementModule.java   # Billing, insurance, invoicing
│   ├── HealthcareProvider.java          # Base class for Doctor and Nurse
│   ├── Doctor.java                      # Diagnosis, prescription, lab orders
│   ├── Nurse.java                       # Doctor assistance
│   ├── Patient.java                     # Registration, appointments, payments
│   ├── LabTechnician.java               # Test performance and results
│   ├── Pharmacist.java                  # Medication dispensing and inventory
│   ├── Insurance.java                   # Insurance processing
│   ├── InsuranceContract.java           # Contract data entity
│   └── MedicalRecord.java               # Medical profile and room assignment
├── database/
│   └── schema.sql                       # MySQL CREATE TABLE statements
└── docs/diagrams/
    ├── entity-relationship-diagram.png  # ERD (view directly)
    └── hms.vpp                          # Visual Paradigm source (all 7 diagrams)
```

---

## 🛠️ Tech Stack

| Tool | Purpose |
|------|---------|
| Java | Class implementation stubs |
| MySQL | Database schema |
| Visual Paradigm | UML design (7 diagrams) |
| UML 2.x | Modelling standard |

---

## 👤 Author

**Hashir Tariq** — Software Engineering / Java Development / Healthcare Systems  
*Created: April 2024*

---

## 📄 License

MIT License — Open for educational and portfolio reference.
