INSERT INTO Patients (PatientID, FirstName, LastName, dob, Email, phoneNum) VALUES
(1000, 'Tom', 'Hanks', '1956-07-09', 'tom.hank1@gmail.com', 2125550114),
(1001, 'Meryl', 'Streep', '1949-06-22', 'meryl.streep2@yahoo.com', 3105550182),
(1002, 'Morgan', 'Freeman', '1937-06-01', 'morgan.freeman3@gmail.com', 4155550139),
(1003, 'Cate', 'Blanchett', '1969-05-14', 'cate.blanchett4@psu.edu', 3125550167),
(1004, 'Leonardo', 'DiCaprio', '1974-11-11', 'leo.caprio5@gmail.com', 5125550105),
(1005, 'Kate', 'Winslet', '1975-10-05', 'kate.winslet6@gmail.com', 4045550148),
(1006, 'Steven', 'Spielberg', '1946-12-18', 'steve.s20@gmail.com', 6175550123),
(1007, 'Denzel', 'Washington', '1954-12-28', 'den.washy@gmail.com', 3055550176),
(1008, 'Scarlett', 'Johansson', '1984-11-22', 'scarjohn@gmail.com', 7205550150),
(1009, 'Brad', 'Pitt', '1963-12-18', 'bradpitt201@gmail.com', 6304567234);

INSERT INTO Doctors (DoctorID, FirstName, LastName, Clinic, ClinicPhoneNum, NPINumber) VALUES
(2000, 'Justin', 'Reich', 'Oakridge Family Health Clinic', 5123451234, 1000000021),
(2001, 'Jordan', 'Lee', 'Harborview Primary Care', 3105550182, 1000000020),
(2002, 'Sam', 'Patel', 'Silverleaf Wellness & Urgent Care', 4145550139,	1000000038),
(2003, 'Taylor', 'Morgan', 'Pinecrest Medical Group', 3125550167, 1000000046),
(2004, 'Casey', 'Nguyen', 'Meadowbrook Community Health', 5125550105, 1000000053),
(2005, 'Morgan', 'Vance', 'Clearwater Pediatric Clinic', 2065550191, 1000000061),
(2006, 'Riley', 'Brooks',	'Summit Ridge Outpatient Center', 4045550149, 1000000079),
(2007, 'Devon', 'Kowalski',	'Willow Creek Internal Medicine', 6275550123, 1000000087),
(2008, 'Quinn', 'Alvarez',	'Bayside Diagnostic & Care Clinic', 3055550176, 1000000095),
(2009, 'Avery', 'Chen',	'Northstar Holistic Health Partners', 7205550150, 1000000103),;

INSERT INTO Staff (StaffID, FirstName, LastName, Email, PhoneNum, JobTitle, licenseNum, Unique (StaffID, LicenseNumber) VALUES
