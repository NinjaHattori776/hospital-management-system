CREATE TABLE Patient (ID int(10) NOT NULL AUTO_INCREMENT, Name varchar(255), Email varchar(255), Number int(10) NOT NULL, Id int(10) NOT NULL, Age int(10) NOT NULL, Nationality varchar(255), PRIMARY KEY (ID));
CREATE TABLE HealthcareProvider (ID int(10) NOT NULL AUTO_INCREMENT, Name varchar(255), Id varchar(255), DepartmentNumber varchar(255), Email varchar(255), Number int(10) NOT NULL, Discriminator varchar(255) NOT NULL, PRIMARY KEY (ID));
CREATE TABLE LabTechnician (ID int(10) NOT NULL AUTO_INCREMENT, Name varchar(255), Id varchar(255), DepartmentID varchar(255), PRIMARY KEY (ID));
CREATE TABLE Pharmacist (ID int(10) NOT NULL AUTO_INCREMENT, Name varchar(255), Id varchar(255), DepartmentID varchar(255), PRIMARY KEY (ID));
CREATE TABLE Class (ID int(10) NOT NULL AUTO_INCREMENT, MedicalProfileNumber int(10) NOT NULL, TratmentRoomNumber varchar(255), PRIMARY KEY (ID));
CREATE TABLE Insurance (ID int(10) NOT NULL AUTO_INCREMENT, CompanyID varchar(255), ContactNumber int(10) NOT NULL, PRIMARY KEY (ID));
CREATE TABLE ManagementModules (ID int(10) NOT NULL AUTO_INCREMENT, ModuleType varchar(255), DepartmentNumber varchar(255), Discriminator varchar(255) NOT NULL, PRIMARY KEY (ID));
CREATE TABLE InsuranceContract (ID int(10) NOT NULL AUTO_INCREMENT, InsuranceID int(10) NOT NULL, ContractNumber int(10) NOT NULL, PRIMARY KEY (ID));
CREATE TABLE HospitalManagementSystem (ID int(10) NOT NULL AUTO_INCREMENT, HospitalName varchar(255), Number int(10) NOT NULL, Email varchar(255), RegistrationNumber varchar(255), PRIMARY KEY (ID));
