USE master;
GO
IF DB_ID('VehicleServiceDB') IS NOT NULL
BEGIN
    ALTER DATABASE VehicleServiceDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE VehicleServiceDB;
END
GO
CREATE DATABASE VehicleServiceDB;
GO
USE VehicleServiceDB;
GO

/* ---------------------------- TABLES ---------------------------------- */
CREATE TABLE Customer (
    CID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    PNo VARCHAR(20) NULL,
    Email VARCHAR(100) NULL,
    Address VARCHAR(150) NULL
);

CREATE TABLE ServiceCenter (
    CenterID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Location VARCHAR(100) NULL,
    PNo VARCHAR(20) NULL
);

CREATE TABLE ServiceType (
    ST_ID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Description VARCHAR(150) NULL,
    BaseCost DECIMAL(10,2) NOT NULL CHECK (BaseCost >= 0)
);

CREATE TABLE Vehicle (
    VID INT PRIMARY KEY,
    CID INT NOT NULL REFERENCES Customer(CID),
    Year INT NOT NULL CHECK (Year BETWEEN 1900 AND 2100),
    Make VARCHAR(50) NOT NULL,
    Model VARCHAR(50) NOT NULL,
    RegNo VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE Employee (
    EID INT PRIMARY KEY,
    CenterID INT NOT NULL REFERENCES ServiceCenter(CenterID),
    Name VARCHAR(50) NOT NULL,
    Role VARCHAR(50) NOT NULL CHECK (Role IN ('Mechanic','Technician','Manager','Receptionist')),
    PNo VARCHAR(20) NULL
);

CREATE TABLE Appointment (
    AP_ID INT PRIMARY KEY,
    VID INT NOT NULL REFERENCES Vehicle(VID),
    EID INT NOT NULL REFERENCES Employee(EID),
    CenterID INT NOT NULL REFERENCES ServiceCenter(CenterID),
    ST_ID INT NOT NULL REFERENCES ServiceType(ST_ID),
    AppDate DATE NOT NULL,
    Status VARCHAR(30) NOT NULL CHECK (Status IN ('Pending','Confirmed','Completed','Cancelled'))
);

CREATE TABLE Invoice (
    INV_ID INT PRIMARY KEY,
    AP_ID INT NOT NULL REFERENCES Appointment(AP_ID),
    TotalAmount DECIMAL(10,2) NOT NULL CHECK (TotalAmount >= 0),
    IssueDate DATE NOT NULL
);

CREATE TABLE Payment (
    PayID INT PRIMARY KEY,
    INV_ID INT NOT NULL REFERENCES Invoice(INV_ID),
    Method VARCHAR(30) NOT NULL CHECK (Method IN ('Cash','Card','Online')),
    Amount DECIMAL(10,2) NOT NULL CHECK (Amount > 0)
);

CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    Username VARCHAR(50) NOT NULL UNIQUE,
    Password VARCHAR(50) NOT NULL
);
GO

/* ---------------------------- SAMPLE DATA ----------------------------- */
INSERT INTO Customer VALUES
(1, 'Ali Khan', '03001234567', 'ali@gmail.com', 'Islamabad'),
(2, 'Ahmed Raza', '03111234567', 'ahmed@gmail.com', 'Rawalpindi'),
(3, 'Usman Ali', '03221234567', 'usman@gmail.com', 'Islamabad'),
(4, 'Bilal Ahmed', '03331234567', 'bilal@gmail.com', 'Taxila'),
(5, 'Hamza Khan', '03441234567', 'hamza@gmail.com', 'Rawalpindi'),
(6, 'Zain Malik', '03051234567', 'zain@gmail.com', 'Lahore'),
(7, 'Fahad Ahmed', '03061234567', 'fahad@gmail.com', 'Peshawar'),
(8, 'Hassan Raza', '03071234567', 'hassan@gmail.com', 'Abbottabad'),
(9, 'Danish Khan', '03081234567', 'danish@gmail.com', 'Islamabad'),
(10, 'Saad Ali', '03091234567', 'saad@gmail.com', 'Rawalpindi'),
(11, 'Waqas Ahmed', '03101234567', 'waqas@gmail.com', 'Taxila'),
(12, 'Adeel Khan', '03111234568', 'adeel@gmail.com', 'Lahore'),
(13, 'Noman Raza', '03121234567', 'noman@gmail.com', 'Peshawar'),
(14, 'Shahzaib Ali', '03131234567', 'shahzaib@gmail.com', 'Islamabad'),
(15, 'Talha Khan', '03141234567', 'talha@gmail.com', 'Rawalpindi'),
(16, 'Muneeb Ahmed', '03151234567', 'muneeb@gmail.com', 'Abbottabad'),
(17, 'Arslan Raza', '03161234567', 'arslan@gmail.com', 'Taxila'),
(18, 'Junaid Khan', '03171234567', 'junaid@gmail.com', 'Islamabad'),
(19, 'Rashid Ahmed', '03181234567', 'rashid@gmail.com', 'Lahore'),
(20, 'Kamran Ali', '03191234567', 'kamran@gmail.com', 'Rawalpindi');

INSERT INTO ServiceCenter VALUES
(101, 'Auto Care Center', 'Islamabad', '0511111111'),
(102, 'Car Care Point', 'Rawalpindi', '0512222222'),
(103, 'Fast Service Center', 'Islamabad', '0513333333'),
(104, 'Vehicle Care', 'Taxila', '0514444444'),
(105, 'Smart Auto Service', 'Rawalpindi', '0515555555'),
(106, 'Premium Auto Care', 'Lahore', '0421111111'),
(107, 'Peshawar Auto Center', 'Peshawar', '0912222222'),
(108, 'Abbottabad Car Care', 'Abbottabad', '0992111111'),
(109, 'Islamabad Motors', 'Islamabad', '0516666666'),
(110, 'Rawal Auto Service', 'Rawalpindi', '0517777777'),
(111, 'Taxila Auto Point', 'Taxila', '0518888888'),
(112, 'Lahore Vehicle Care', 'Lahore', '0423333333'),
(113, 'Peshawar Service Hub', 'Peshawar', '0914444444'),
(114, 'Capital Auto Service', 'Islamabad', '0519999999'),
(115, 'Twin City Motors', 'Rawalpindi', '0511234567'),
(116, 'Abbottabad Auto Hub', 'Abbottabad', '0992123456'),
(117, 'Taxila Motors', 'Taxila', '0512345678'),
(118, 'Islamabad Car Clinic', 'Islamabad', '0513456789'),
(119, 'Lahore Auto Clinic', 'Lahore', '0424567890'),
(120, 'Rawalpindi Car Clinic', 'Rawalpindi', '0515678901');

INSERT INTO ServiceType VALUES
(201, 'Oil Change', 'Engine oil replacement', 3000),
(202, 'Brake Service', 'Brake inspection and repair', 5000),
(203, 'Engine Check', 'Complete engine inspection', 7000),
(204, 'Tire Service', 'Tire checking and replacement', 4000),
(205, 'AC Service', 'AC inspection and gas refill', 6000),
(206, 'Battery Service', 'Battery inspection and replacement', 3500),
(207, 'Wheel Alignment', 'Wheel alignment and balancing', 2500),
(208, 'Suspension Repair', 'Suspension inspection and repair', 8000),
(209, 'Transmission Service', 'Transmission inspection and service', 9000),
(210, 'Car Wash', 'Complete exterior and interior wash', 1500),
(211, 'Detailing', 'Complete vehicle detailing', 10000),
(212, 'Clutch Service', 'Clutch inspection and repair', 7500),
(213, 'Radiator Service', 'Radiator inspection and cleaning', 4500),
(214, 'Electrical Check', 'Complete electrical system inspection', 3000),
(215, 'Fuel System Service', 'Fuel system inspection and cleaning', 5500),
(216, 'AC Repair', 'Air conditioning repair', 6500),
(217, 'Brake Replacement', 'Brake pads and components replacement', 8500),
(218, 'Engine Tune Up', 'Engine tuning and performance check', 6000),
(219, 'Oil Filter Service', 'Oil and filter replacement', 3200),
(220, 'Full Vehicle Inspection', 'Complete vehicle inspection', 12000);

INSERT INTO Vehicle VALUES
(301, 1, 2020, 'Toyota', 'Corolla', 'ICT-123'),
(302, 2, 2019, 'Honda', 'Civic', 'RWP-456'),
(303, 3, 2021, 'Suzuki', 'Swift', 'ICT-789'),
(304, 4, 2018, 'Toyota', 'Yaris', 'TAX-321'),
(305, 5, 2022, 'Honda', 'City', 'RWP-654'),
(306, 6, 2021, 'Toyota', 'Camry', 'LHR-101'),
(307, 7, 2020, 'Honda', 'City', 'PSH-202'),
(308, 8, 2019, 'Suzuki', 'Alto', 'ABB-303'),
(309, 9, 2022, 'Toyota', 'Fortuner', 'ICT-404'),
(310, 10, 2018, 'Honda', 'Civic', 'RWP-505'),
(311, 11, 2021, 'Toyota', 'Yaris', 'TAX-606'),
(312, 12, 2020, 'Suzuki', 'Cultus', 'LHR-707'),
(313, 13, 2022, 'Kia', 'Sportage', 'PSH-808'),
(314, 14, 2019, 'Toyota', 'Corolla', 'ICT-909'),
(315, 15, 2021, 'Honda', 'BR-V', 'RWP-110'),
(316, 16, 2018, 'Suzuki', 'WagonR', 'ABB-211'),
(317, 17, 2020, 'Toyota', 'Vitz', 'TAX-312'),
(318, 18, 2022, 'Hyundai', 'Tucson', 'ICT-413'),
(319, 19, 2019, 'Kia', 'Picanto', 'LHR-514'),
(320, 20, 2021, 'Toyota', 'Hilux', 'RWP-615');

INSERT INTO Employee VALUES
(401, 101, 'Usman Ahmed', 'Mechanic', '03001111111'),
(402, 101, 'Bilal Khan', 'Technician', '03002222222'),
(403, 102, 'Hamza Ali', 'Mechanic', '03003333333'),
(404, 103, 'Saad Raza', 'Technician', '03004444444'),
(405, 104, 'Ahsan Malik', 'Mechanic', '03005555555'),
(406, 106, 'Imran Shah', 'Mechanic', '03006666666'),
(407, 107, 'Kamran Ahmed', 'Technician', '03007777777'),
(408, 108, 'Naveed Khan', 'Mechanic', '03008888888'),
(409, 109, 'Omer Raza', 'Technician', '03009999999'),
(410, 110, 'Asad Ali', 'Mechanic', '03101111111'),
(411, 111, 'Rizwan Ahmed', 'Technician', '03102222222'),
(412, 112, 'Faisal Khan', 'Mechanic', '03103333333'),
(413, 113, 'Shahid Ali', 'Technician', '03104444444'),
(414, 114, 'Irfan Malik', 'Mechanic', '03105555555'),
(415, 115, 'Adnan Raza', 'Technician', '03106666666'),
(416, 116, 'Salman Ahmed', 'Mechanic', '03107777777'),
(417, 117, 'Yasir Khan', 'Technician', '03108888888'),
(418, 118, 'Rauf Ali', 'Mechanic', '03109999999'),
(419, 119, 'Nadeem Shah', 'Technician', '03201111111'),
(420, 120, 'Farhan Ahmed', 'Mechanic', '03202222222');

INSERT INTO Appointment VALUES
(501, 301, 401, 101, 201, '2026-09-20', 'Completed'),
(502, 302, 402, 101, 202, '2026-09-21', 'Completed'),
(503, 303, 403, 102, 203, '2026-09-22', 'Pending'),
(504, 304, 404, 103, 204, '2026-09-23', 'Pending'),
(505, 305, 405, 104, 205, '2026-09-24', 'Confirmed'),
(506, 306, 406, 106, 206, '2026-09-25', 'Completed'),
(507, 307, 407, 107, 207, '2026-09-25', 'Completed'),
(508, 308, 408, 108, 208, '2026-09-26', 'Completed'),
(509, 309, 409, 109, 209, '2026-09-26', 'Pending'),
(510, 310, 410, 110, 210, '2026-09-26', 'Confirmed'),
(511, 311, 411, 111, 211, '2026-09-27', 'Completed'),
(512, 312, 412, 112, 212, '2026-09-27', 'Completed'),
(513, 313, 413, 113, 213, '2026-09-27', 'Pending'),
(514, 314, 414, 114, 214, '2026-09-28', 'Confirmed'),
(515, 315, 415, 115, 215, '2026-09-28', 'Completed'),
(516, 316, 416, 116, 216, '2026-09-28', 'Completed'),
(517, 317, 417, 117, 217, '2026-09-29', 'Pending'),
(518, 318, 418, 118, 218, '2026-09-29', 'Confirmed'),
(519, 319, 419, 119, 219, '2026-09-29', 'Completed'),
(520, 320, 420, 120, 220, '2026-09-29', 'Pending');

INSERT INTO Invoice VALUES
(601, 501, 3000, '2026-09-20'),
(602, 502, 5000, '2026-09-21'),
(603, 503, 7000, '2026-09-22'),
(604, 504, 4000, '2026-09-23'),
(605, 505, 6000, '2026-09-24'),
(606, 506, 3500, '2026-09-25'),
(607, 507, 2500, '2026-09-25'),
(608, 508, 8000, '2026-09-26'),
(609, 509, 9000, '2026-09-26'),
(610, 510, 1500, '2026-09-26'),
(611, 511, 10000, '2026-09-27'),
(612, 512, 7500, '2026-09-27'),
(613, 513, 4500, '2026-09-27'),
(614, 514, 3000, '2026-09-28'),
(615, 515, 5500, '2026-09-28'),
(616, 516, 6500, '2026-09-28'),
(617, 517, 8500, '2026-09-29'),
(618, 518, 6000, '2026-09-29'),
(619, 519, 3200, '2026-09-29'),
(620, 520, 12000, '2026-09-29');

INSERT INTO Payment VALUES
(701, 601, 'Cash', 3000),
(702, 602, 'Card', 5000),
(703, 603, 'Cash', 7000),
(704, 604, 'Online', 4000),
(705, 605, 'Card', 6000),
(706, 606, 'Cash', 3500),
(707, 607, 'Card', 2500),
(708, 608, 'Online', 8000),
(709, 609, 'Cash', 9000),
(710, 610, 'Card', 1500),
(711, 611, 'Online', 10000),
(712, 612, 'Cash', 7500),
(713, 613, 'Card', 4500),
(714, 614, 'Online', 3000),
(715, 615, 'Cash', 5500),
(716, 616, 'Card', 6500),
(717, 617, 'Online', 8500),
(718, 618, 'Cash', 6000),
(719, 619, 'Card', 3200),
(720, 620, 'Online', 12000);

INSERT INTO Users (Username, Password) VALUES ('admin', 'admin123');
GO

/* ------------------- SIMPLE PROCEDURE & FUNCTION ---------------------- */
CREATE OR ALTER PROCEDURE sp_Login
    @Username VARCHAR(50),
    @Password VARCHAR(50)
AS
BEGIN
    SELECT UserID, Username
    FROM Users
    WHERE Username = @Username AND Password = @Password;
END
GO

CREATE OR ALTER FUNCTION fn_TotalPaid (@InvID INT)
RETURNS DECIMAL(10,2)
AS
BEGIN
    DECLARE @Total DECIMAL(10,2);
    SELECT @Total = ISNULL(SUM(Amount), 0)
    FROM Payment
    WHERE INV_ID = @InvID;
    RETURN @Total;
END
GO
