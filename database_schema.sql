CREATE TABLE Patients (
	PatientID VARCHAR(50) PRIMARY KEY,
	FirstName VARCHAR(50) NOT NULL,
	LastName VARCHAR(50) NOT NULL,
	Email VARCHAR(100),
	PhoneNum VARCHAR(15),
	DateOfBirth DATE NOT NULL
);

CREATE TABLE Doctors (
	DoctorID VARCHAR(50) PRIMARY KEY,
	FirstName VARCHAR(50) NOT NULL,
	LastName VARCHAR(50) NOT NULL,
	Clinic VARCHAR(100) NOT NULL,
	ClinicPhoneNum VARCHAR(15) NOT NULL,
	NPINumber VARCHAR(10) NOT NULL UNIQUE
);

CREATE TABLE Staff (
	StaffID VARCHAR(50) PRIMARY KEY,
	FirstName VARCHAR(50) NOT NULL,
	LastName VARCHAR(50) NOT NULL,
	Email VARCHAR(100),
	PhoneNum VARCHAR(15),
	JobTitle VARCHAR(50) NOT NULL,
	LincenseNum VARCHAR(50) NULL,
	UNIQUE (StaffID, LincenseNumber)
);

CREATE TABLE Insurance (
	InsuranceID VARCHAR(50) PRIMARY KEY,
	PlanName VARCHAR(100) NOT NULL,
	PayersPhoneNum VARCHAR(15) NOT NULL,
	BIN VARCHAR(6),
);

CREATE TABLE Inventory (
	InventoryID VARCHAR(50) PRIMARY KEY,
	DrugName VARCHAR(100) NOT NULL,
	Brand VARCHAR(100) NOT NULL,
	QuantityInStore INT NOT NULL DEFAULT 0,
	Form ENUM(‘liquid’, ‘pill’, ‘cream’) NOT NULL,
);

CREATE TABLE PatientInsurance (
	PatientID INT NOT NULL,
	InsuranceID INT NOT NULL,
	IsPrimary BOOLEAN DEFAULT FALSE,
	PRIMARY KEY (PatientID, InsuranceID),
	FOREIGN KEY (PatientID) REFERENCES Patients(PatientID) ON DELETE CASCADE,
	FOREIGN KEY (InsuranceID) REFERENCES Insurance(InsuranceID) ON DELETE CASCADE
);

CREATE TABLE PrescriptionRecord (
	PrescriptionID VARCHAR(50) PRIMARY KEY,
	PatientID INT NOT NULL,
	DoctorID INT NOT NULL,
	InventoryID NOT NULL,
	SimpleInstructions TEXT NOT NULL,
	TotalRefills INT NOT NULL DEFAULT 0,
	FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
	FOREIGN KEY (DoctorID) REFERENCES Doctors(DoctorID),
	FOREIGN KEY (InventoryID) REFERENCES Inventory(InventoryID),
);

CREATE TABLE RefillRecord (
	RefillID VARCHAR(50) PRIMARY KEY,
	PrescriptionID INT NOT NULL,
	NumOfRefills INT NOT NULL,
	DateFilled DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
	QuantityDispensed INT NOT NULL,
	DaysSupply INT NOT NULL,
	FOREIGN KEY (PrescriptionID) REFERENCES PrescriptionRecords(PrescriptionID),
	FOREIGN KEY (StaffID) REFERENCES Staff(StaffID),
);

CREATE TABLE TransactionRecord (
	TransactionID VARCHAR(50) PRIMARY KEY,
	DateOfPurchase DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
	TotalCost DECIMAL(10,2) NOT NULL,
	QuantitySold INT NOT NULL,
	PaymentMethod ENUM(‘cash’, ‘card’) NOT NULL,
	PatientID NOT NULL,
	StaffID INT NOT NULL,
  InventoryID INT NOT NULL,
  PrescriptionID INT NULL,
  RefillID INT NULL,
  InsuranceID INT NULL,
  Copay DECIMAL(10,2) NULL DEFAULT 0.00,
  FOREIGN KEY (PatientID) REFERENCES Patients(PatientID),
  FOREIGN KEY (StaffID) REFERENCES Staff(StaffID),
  FOREIGN KEY (PrescriptionID) REFERENCES PrescriptionRecords(PrescriptionID),
	FOREIGN KEY (RefillID) REFERENCES RefillRecord(RefillID),
	FOREIGN KEY (InventoryID) REFERENCES Inventory(InventoryID),
  FOREIGN KEY (InsuranceID) REFERENCES Insurance(InsuranceID)
);

