CREATE DATABASE FreelanceMarketplace;
USE FreelanceMarketplace;

CREATE TABLE Client (
    Client_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(254) NOT NULL UNIQUE,
    Phone VARCHAR(15),
    Organization VARCHAR(100)
);

CREATE TABLE Freelancer (
    Freelancer_ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(254) NOT NULL UNIQUE,
    Phone VARCHAR(15),
    Experience DECIMAL(4,1) NOT NULL,
    Rate DECIMAL(10,2) NOT NULL,
    Availability VARCHAR(30),
    Status VARCHAR(30),
    CONSTRAINT chk_experience CHECK (Experience >= 0),
    CONSTRAINT chk_freelancer_rate CHECK (Rate >= 0)
);

CREATE TABLE Category (
    Category_ID INT PRIMARY KEY AUTO_INCREMENT,
    Category_Name VARCHAR(100) NOT NULL UNIQUE,
    Description TEXT
);

CREATE TABLE Skill (
    Skill_ID INT PRIMARY KEY AUTO_INCREMENT,
    Skill_Name VARCHAR(100) NOT NULL UNIQUE,
    Skill_Description TEXT
);

CREATE TABLE Project (
    Project_ID INT PRIMARY KEY AUTO_INCREMENT,
    Title VARCHAR(150) NOT NULL,
    Description TEXT,
    Budget DECIMAL(10,2) NOT NULL,
    Deadline DATE,
    Status VARCHAR(30),
    Posted_Date DATE,
    Client_ID INT NOT NULL,
    Category_ID INT NOT NULL,
    CONSTRAINT chk_project_budget CHECK (Budget > 0),
    FOREIGN KEY (Client_ID) REFERENCES Client(Client_ID),
    FOREIGN KEY (Category_ID) REFERENCES Category(Category_ID)
);

CREATE TABLE Proposal (
    Proposal_ID INT PRIMARY KEY AUTO_INCREMENT,
    Bid_Amount DECIMAL(10,2) NOT NULL,
    Message TEXT,
    Submission_Date DATE,
    Status VARCHAR(30),
    Freelancer_ID INT NOT NULL,
    Project_ID INT NOT NULL,
    CONSTRAINT chk_proposal_bid CHECK (Bid_Amount > 0),
    CONSTRAINT uq_project_freelancer UNIQUE (Project_ID, Freelancer_ID),
    CONSTRAINT uq_project_proposal UNIQUE (Project_ID, Proposal_ID),
    FOREIGN KEY (Freelancer_ID) REFERENCES Freelancer(Freelancer_ID),
    FOREIGN KEY (Project_ID) REFERENCES Project(Project_ID)
);

CREATE TABLE Contract (
    Contract_ID INT PRIMARY KEY AUTO_INCREMENT,
    Start_Date DATE NOT NULL,
    End_Date DATE,
    Total_Amount DECIMAL(10,2) NOT NULL,
    Status VARCHAR(30),
    Proposal_ID INT NOT NULL,
    Project_ID INT NOT NULL,
    CONSTRAINT uq_contract_project UNIQUE (Project_ID),
    CONSTRAINT uq_contract_proposal UNIQUE (Proposal_ID),
    CONSTRAINT chk_contract_amount CHECK (Total_Amount > 0),
    CONSTRAINT chk_contract_dates
        CHECK (End_Date IS NULL OR End_Date >= Start_Date),
    FOREIGN KEY (Project_ID, Proposal_ID)
        REFERENCES Proposal(Project_ID, Proposal_ID)
);

CREATE TABLE Milestone (
    Milestone_ID INT PRIMARY KEY AUTO_INCREMENT,
    Title VARCHAR(100) NOT NULL,
    Description TEXT,
    Due_Date DATE,
    Amount DECIMAL(10,2) NOT NULL,
    Status VARCHAR(30),
    Contract_ID INT NOT NULL,
    CONSTRAINT chk_milestone_amount CHECK (Amount >= 0),
    FOREIGN KEY (Contract_ID) REFERENCES Contract(Contract_ID)
);

CREATE TABLE Submission (
    Submission_ID INT PRIMARY KEY AUTO_INCREMENT,
    Submission_Date DATE,
    File_Reference VARCHAR(255),
    Status VARCHAR(30),
    Remarks TEXT,
    Milestone_ID INT NOT NULL,
    Freelancer_ID INT NOT NULL,
    FOREIGN KEY (Milestone_ID) REFERENCES Milestone(Milestone_ID),
    FOREIGN KEY (Freelancer_ID) REFERENCES Freelancer(Freelancer_ID)
);

CREATE TABLE Payment (
    Payment_ID INT PRIMARY KEY AUTO_INCREMENT,
    Amount DECIMAL(10,2) NOT NULL,
    Payment_Date DATE,
    Method VARCHAR(50),
    Status VARCHAR(30),
    Client_ID INT NOT NULL,
    Contract_ID INT NOT NULL,
    CONSTRAINT chk_payment_amount CHECK (Amount > 0),
    FOREIGN KEY (Client_ID) REFERENCES Client(Client_ID),
    FOREIGN KEY (Contract_ID) REFERENCES Contract(Contract_ID)
);

CREATE TABLE Review (
    Review_ID INT PRIMARY KEY AUTO_INCREMENT,
    Rating INT NOT NULL,
    Comment TEXT,
    Review_Date DATE NOT NULL,
    Client_ID INT,
    Freelancer_ID INT,
    Contract_ID INT,
    CONSTRAINT uq_review_contract UNIQUE (Contract_ID),
    CONSTRAINT chk_review_rating CHECK (Rating BETWEEN 1 AND 5),
    FOREIGN KEY (Client_ID) REFERENCES Client(Client_ID),
    FOREIGN KEY (Freelancer_ID) REFERENCES Freelancer(Freelancer_ID),
    FOREIGN KEY (Contract_ID) REFERENCES Contract(Contract_ID)
);

CREATE TABLE Project_Skill (
    Project_ID INT,
    Skill_ID INT,
    Required_Level VARCHAR(20),
    Priority VARCHAR(20),
    PRIMARY KEY (Project_ID, Skill_ID),
    FOREIGN KEY (Project_ID) REFERENCES Project(Project_ID),
    FOREIGN KEY (Skill_ID) REFERENCES Skill(Skill_ID)
);

CREATE TABLE Freelancer_Skill (
    Freelancer_ID INT,
    Skill_ID INT,
    Proficiency VARCHAR(20),
    PRIMARY KEY (Freelancer_ID, Skill_ID),
    FOREIGN KEY (Freelancer_ID) REFERENCES Freelancer(Freelancer_ID),
    FOREIGN KEY (Skill_ID) REFERENCES Skill(Skill_ID)
);

INSERT INTO Client (Name, Email, Phone, Organization) VALUES
('Rahul Sharma', 'rahul@gmail.com', '9876543210', 'Tech Solutions'),
('Priya Verma', 'priya@gmail.com', '9876543211', 'Creative Studio'),
('Aman Gupta', 'aman@gmail.com', '9876543212', 'Digital Works');

INSERT INTO Freelancer
(Name, Email, Phone, Experience, Rate, Availability, Status) VALUES
('Aarav Mehta', 'aarav@gmail.com', '9876500001', 2, 500.00, 'Available', 'Active'),
('Neha Singh', 'neha@gmail.com', '9876500002', 4, 800.00, 'Busy', 'Active'),
('Rohan Das', 'rohan@gmail.com', '9876500003', 1, 300.00, 'Available', 'Active'),
('Devansh Joshi', 'devansh.cloud@freelance.in', '9877788990',
 2.0, 1100.00, 'Unavailable', 'Active');

INSERT INTO Category (Category_Name, Description) VALUES
('Web Development', 'Website development'),
('App Development', 'Mobile application development'),
('Graphic Design', 'Creative designing');

INSERT INTO Skill (Skill_Name, Skill_Description) VALUES
('Java', 'Java programming'),
('Python', 'Python programming'),
('HTML', 'Web development'),
('Figma', 'UI and graphic design');

INSERT INTO Project
(Title, Description, Budget, Deadline, Status, Posted_Date, Client_ID, Category_ID)
VALUES
('Website Design', 'Create business website', 20000, '2027-01-15',
 'In Progress', '2026-12-10', 1, 1),
('Mobile App', 'Create shopping app', 50000, '2027-02-15',
 'In Progress', '2026-12-11', 2, 2),
('Portfolio Website', 'Create portfolio', 15000, '2027-01-20',
 'In Progress', '2026-12-12', 3, 1);

INSERT INTO Proposal
(Bid_Amount, Message, Submission_Date, Status, Freelancer_ID, Project_ID)
VALUES
(18000, 'I can build this website', '2026-12-12', 'Accepted', 1, 1),
(45000, 'I can develop this app', '2026-12-12', 'Accepted', 2, 2),
(12000, 'I can create this portfolio', '2026-12-12', 'Accepted', 3, 3);

INSERT INTO Contract
(Start_Date, End_Date, Total_Amount, Status, Proposal_ID, Project_ID)
VALUES
('2026-12-13', '2027-01-15', 18000, 'Active', 1, 1),
('2026-12-14', '2027-02-15', 45000, 'Active', 2, 2),
('2026-12-15', '2027-01-20', 12000, 'Active', 3, 3);

INSERT INTO Milestone
(Title, Description, Due_Date, Amount, Status, Contract_ID)
VALUES
('Design', 'Complete website design', '2026-12-25', 6000, 'Submitted', 1),
('Development', 'Develop mobile app', '2027-01-20', 20000, 'Submitted', 2),
('Final Delivery', 'Deliver portfolio', '2027-01-15', 5000, 'Submitted', 3);

INSERT INTO Submission
(Submission_Date, File_Reference, Status, Remarks, Milestone_ID, Freelancer_ID)
VALUES
('2026-12-20', 'website.pdf', 'Submitted', 'Design completed', 1, 1),
('2026-12-22', 'app.zip', 'Submitted', 'App submitted', 2, 2),
('2026-12-23', 'portfolio.pdf', 'Submitted', 'Portfolio ready', 3, 3);

INSERT INTO Payment
(Amount, Payment_Date, Method, Status, Client_ID, Contract_ID)
VALUES
(6000, '2026-12-21', 'UPI', 'Completed', 1, 1),
(10000, '2026-12-23', 'Card', 'Completed', 2, 2),
(5000, '2026-12-24', 'UPI', 'Completed', 3, 3);

INSERT INTO Review
(Rating, Comment, Review_Date, Client_ID, Freelancer_ID, Contract_ID)
VALUES
(5, 'Excellent work', '2026-12-25', 1, 1, 1),
(4, 'Good work', '2026-12-26', 2, 2, 2),
(5, 'Very professional', '2026-12-27', 3, 3, 3);

INSERT INTO Project_Skill
(Project_ID, Skill_ID, Required_Level, Priority) VALUES
(1, 3, 'Advanced', 'High'),
(2, 2, 'Advanced', 'High'),
(3, 1, 'Intermediate', 'Medium'),
(1, 1, 'Advanced', 'High'),
(2, 4, 'Advanced', 'High');

INSERT INTO Freelancer_Skill
(Freelancer_ID, Skill_ID, Proficiency) VALUES
(1, 3, 'Expert'),
(2, 2, 'Advanced'),
(3, 1, 'Intermediate'),
(1, 1, 'Expert'),
(1, 2, 'Advanced'),
(3, 4, 'Expert');

SHOW TABLES;
SELECT COUNT(*) AS Total_Tables
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_TYPE = 'BASE TABLE';

SELECT * FROM Client;
SELECT * FROM Freelancer;
SELECT * FROM Category;
SELECT * FROM Skill;
SELECT * FROM Project;
SELECT * FROM Project_Skill;
SELECT * FROM Freelancer_Skill;
SELECT * FROM Proposal;
SELECT * FROM Contract;
SELECT * FROM Milestone;
SELECT * FROM Submission;
SELECT * FROM Payment;
SELECT * FROM Review;

DESCRIBE Client;
DESCRIBE Freelancer;
DESCRIBE Category;
DESCRIBE Skill;
DESCRIBE Project;
DESCRIBE Project_Skill;
DESCRIBE Freelancer_Skill;
DESCRIBE Proposal;
DESCRIBE Contract;
DESCRIBE Milestone;
DESCRIBE Submission;
DESCRIBE Payment;
DESCRIBE Review;

SELECT TABLE_NAME, COLUMN_NAME, COLUMN_KEY, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
ORDER BY TABLE_NAME, ORDINAL_POSITION;

SELECT TABLE_NAME, CONSTRAINT_NAME, CONSTRAINT_TYPE
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = DATABASE()
ORDER BY TABLE_NAME, CONSTRAINT_TYPE;

SELECT TABLE_NAME, COLUMN_NAME, REFERENCED_TABLE_NAME,
       REFERENCED_COLUMN_NAME, CONSTRAINT_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = DATABASE()
  AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME, CONSTRAINT_NAME;

SELECT TABLE_NAME, COLUMN_NAME, CONSTRAINT_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = DATABASE()
  AND CONSTRAINT_NAME = 'PRIMARY'
ORDER BY TABLE_NAME, ORDINAL_POSITION;

SELECT TABLE_NAME, INDEX_NAME,
       GROUP_CONCAT(COLUMN_NAME ORDER BY SEQ_IN_INDEX) AS Key_Columns
FROM INFORMATION_SCHEMA.STATISTICS
WHERE TABLE_SCHEMA = DATABASE()
  AND NON_UNIQUE = 0
GROUP BY TABLE_NAME, INDEX_NAME
ORDER BY TABLE_NAME;

SELECT TABLE_NAME, COLUMN_NAME, IS_NULLABLE, COLUMN_KEY
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE()
ORDER BY TABLE_NAME, ORDINAL_POSITION;

SELECT TABLE_NAME, ENGINE, TABLE_ROWS
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = DATABASE()
ORDER BY TABLE_NAME;

SELECT COUNT(*) AS Total_Attributes
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = DATABASE();

SELECT SUM(TABLE_ROWS) AS Approximate_Total_Rows
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_TYPE = 'BASE TABLE';

SELECT TABLE_NAME, CONSTRAINT_NAME, CHECK_CLAUSE
FROM INFORMATION_SCHEMA.CHECK_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = DATABASE();

SELECT 'Client' AS Table_Name, COUNT(*) AS Total_Rows FROM Client
UNION ALL SELECT 'Freelancer', COUNT(*) FROM Freelancer
UNION ALL SELECT 'Category', COUNT(*) FROM Category
UNION ALL SELECT 'Skill', COUNT(*) FROM Skill
UNION ALL SELECT 'Project', COUNT(*) FROM Project
UNION ALL SELECT 'Project_Skill', COUNT(*) FROM Project_Skill
UNION ALL SELECT 'Freelancer_Skill', COUNT(*) FROM Freelancer_Skill
UNION ALL SELECT 'Proposal', COUNT(*) FROM Proposal
UNION ALL SELECT 'Contract', COUNT(*) FROM Contract
UNION ALL SELECT 'Milestone', COUNT(*) FROM Milestone
UNION ALL SELECT 'Submission', COUNT(*) FROM Submission
UNION ALL SELECT 'Payment', COUNT(*) FROM Payment
UNION ALL SELECT 'Review', COUNT(*) FROM Review;

SELECT
    (SELECT COUNT(*) FROM Project) AS Total_Projects,
    (SELECT COUNT(*) FROM Proposal) AS Total_Proposals,
    (SELECT COUNT(*) FROM Contract) AS Total_Contracts,
    (SELECT COUNT(*) FROM Milestone) AS Total_Milestones,
    (SELECT COUNT(*) FROM Submission) AS Total_Submissions,
    (SELECT COUNT(*) FROM Payment) AS Total_Payments,
    (SELECT COUNT(*) FROM Review) AS Total_Reviews;

SELECT Category_Name, COUNT(*) AS Duplicate_Count
FROM Category
GROUP BY Category_Name
HAVING COUNT(*) > 1;

SELECT Email, COUNT(*) AS Duplicate_Count
FROM Client
GROUP BY Email
HAVING COUNT(*) > 1;

SELECT Email, COUNT(*) AS Duplicate_Count
FROM Freelancer
GROUP BY Email
HAVING COUNT(*) > 1;

SELECT Skill_Name, COUNT(*) AS Duplicate_Count
FROM Skill
GROUP BY Skill_Name
HAVING COUNT(*) > 1;

SELECT Project_ID, Freelancer_ID, COUNT(*) AS Duplicate_Count
FROM Proposal
GROUP BY Project_ID, Freelancer_ID
HAVING COUNT(*) > 1;

SELECT Project_ID, Skill_ID, COUNT(*) AS Duplicate_Count
FROM Project_Skill
GROUP BY Project_ID, Skill_ID
HAVING COUNT(*) > 1;

SELECT Freelancer_ID, Skill_ID, COUNT(*) AS Duplicate_Count
FROM Freelancer_Skill
GROUP BY Freelancer_ID, Skill_ID
HAVING COUNT(*) > 1;

SELECT 'Project' AS Table_Name, COUNT(*) AS Invalid_Rows
FROM Project
WHERE Client_ID IS NULL OR Category_ID IS NULL OR Budget IS NULL
UNION ALL
SELECT 'Freelancer', COUNT(*)
FROM Freelancer
WHERE Email IS NULL OR Experience IS NULL OR Rate IS NULL
UNION ALL
SELECT 'Proposal', COUNT(*)
FROM Proposal
WHERE Bid_Amount IS NULL OR Project_ID IS NULL OR Freelancer_ID IS NULL
UNION ALL
SELECT 'Contract', COUNT(*)
FROM Contract
WHERE Project_ID IS NULL OR Proposal_ID IS NULL OR Start_Date IS NULL
UNION ALL
SELECT 'Milestone', COUNT(*)
FROM Milestone
WHERE Contract_ID IS NULL OR Amount IS NULL
UNION ALL
SELECT 'Submission', COUNT(*)
FROM Submission
WHERE Milestone_ID IS NULL OR Freelancer_ID IS NULL
UNION ALL
SELECT 'Payment', COUNT(*)
FROM Payment
WHERE Amount IS NULL OR Client_ID IS NULL OR Contract_ID IS NULL
UNION ALL
SELECT 'Review', COUNT(*)
FROM Review
WHERE Contract_ID IS NULL OR Rating IS NULL OR Review_Date IS NULL;

SELECT 'Project_Skill' AS Table_Name, COUNT(*) AS Invalid_Rows
FROM Project_Skill ps
LEFT JOIN Project p ON ps.Project_ID = p.Project_ID
LEFT JOIN Skill s ON ps.Skill_ID = s.Skill_ID
WHERE p.Project_ID IS NULL OR s.Skill_ID IS NULL
UNION ALL
SELECT 'Freelancer_Skill', COUNT(*)
FROM Freelancer_Skill fs
LEFT JOIN Freelancer f ON fs.Freelancer_ID = f.Freelancer_ID
LEFT JOIN Skill s ON fs.Skill_ID = s.Skill_ID
WHERE f.Freelancer_ID IS NULL OR s.Skill_ID IS NULL;

SELECT p.Project_ID, p.Title AS Project_Name, c.Name AS Client_Name,
       cat.Category_Name, p.Budget
FROM Project p
JOIN Client c ON p.Client_ID = c.Client_ID
JOIN Category cat ON p.Category_ID = cat.Category_ID;

SELECT pr.Proposal_ID, p.Title AS Project_Name,
       f.Name AS Freelancer_Name, pr.Bid_Amount, pr.Status
FROM Proposal pr
JOIN Project p ON pr.Project_ID = p.Project_ID
JOIN Freelancer f ON pr.Freelancer_ID = f.Freelancer_ID;

SELECT ct.Contract_ID, p.Title AS Project_Name, pr.Proposal_ID,
       ct.Total_Amount, ct.Status
FROM Contract ct
JOIN Project p ON ct.Project_ID = p.Project_ID
JOIN Proposal pr
  ON pr.Project_ID = ct.Project_ID
 AND pr.Proposal_ID = ct.Proposal_ID;

SELECT ct.Contract_ID, m.Milestone_ID, m.Title,
       m.Amount, m.Status
FROM Contract ct
JOIN Milestone m ON ct.Contract_ID = m.Contract_ID;

SELECT s.Submission_ID, m.Title AS Milestone_Name,
       f.Name AS Freelancer_Name, s.Status, s.File_Reference
FROM Submission s
JOIN Milestone m ON s.Milestone_ID = m.Milestone_ID
JOIN Freelancer f ON s.Freelancer_ID = f.Freelancer_ID;

SELECT pay.Payment_ID, c.Name AS Client_Name, ct.Contract_ID,
       pay.Amount, pay.Method, pay.Status
FROM Payment pay
JOIN Client c ON pay.Client_ID = c.Client_ID
JOIN Contract ct ON pay.Contract_ID = ct.Contract_ID;

SELECT r.Review_ID, c.Name AS Client_Name, f.Name AS Freelancer_Name,
       r.Rating, r.Comment
FROM Review r
JOIN Client c ON r.Client_ID = c.Client_ID
JOIN Freelancer f ON r.Freelancer_ID = f.Freelancer_ID;

SELECT ps.Project_ID, p.Title AS Project_Name, s.Skill_Name,
       ps.Required_Level, ps.Priority
FROM Project_Skill ps
JOIN Project p ON ps.Project_ID = p.Project_ID
JOIN Skill s ON ps.Skill_ID = s.Skill_ID;

SELECT fs.Freelancer_ID, f.Name AS Freelancer_Name,
       s.Skill_Name, fs.Proficiency
FROM Freelancer_Skill fs
JOIN Freelancer f ON fs.Freelancer_ID = f.Freelancer_ID
JOIN Skill s ON fs.Skill_ID = s.Skill_ID;

SELECT ct.Contract_ID, ct.Project_ID, ct.Proposal_ID,
       pr.Freelancer_ID, pr.Bid_Amount
FROM Contract ct
JOIN Proposal pr
  ON pr.Project_ID = ct.Project_ID
 AND pr.Proposal_ID = ct.Proposal_ID;

SELECT ct.Contract_ID, p.Client_ID, pr.Freelancer_ID
FROM Contract ct
JOIN Project p ON ct.Project_ID = p.Project_ID
JOIN Proposal pr
  ON pr.Project_ID = ct.Project_ID
 AND pr.Proposal_ID = ct.Proposal_ID;

SELECT p.Project_ID
FROM Project p
LEFT JOIN Category c ON p.Category_ID = c.Category_ID
WHERE c.Category_ID IS NULL;

SELECT pr.Proposal_ID
FROM Proposal pr
LEFT JOIN Project p ON pr.Project_ID = p.Project_ID
WHERE p.Project_ID IS NULL;

SELECT pr.Proposal_ID
FROM Proposal pr
LEFT JOIN Freelancer f ON pr.Freelancer_ID = f.Freelancer_ID
WHERE f.Freelancer_ID IS NULL;

SELECT ct.Contract_ID
FROM Contract ct
LEFT JOIN Proposal pr
  ON pr.Project_ID = ct.Project_ID
 AND pr.Proposal_ID = ct.Proposal_ID
WHERE pr.Proposal_ID IS NULL;

SELECT m.Milestone_ID
FROM Milestone m
LEFT JOIN Contract ct ON m.Contract_ID = ct.Contract_ID
WHERE ct.Contract_ID IS NULL;

SELECT s.Submission_ID
FROM Submission s
LEFT JOIN Milestone m ON s.Milestone_ID = m.Milestone_ID
LEFT JOIN Freelancer f ON s.Freelancer_ID = f.Freelancer_ID
WHERE m.Milestone_ID IS NULL OR f.Freelancer_ID IS NULL;

SELECT pay.Payment_ID
FROM Payment pay
LEFT JOIN Client c ON pay.Client_ID = c.Client_ID
LEFT JOIN Contract ct ON pay.Contract_ID = ct.Contract_ID
WHERE c.Client_ID IS NULL OR ct.Contract_ID IS NULL;

SELECT r.Review_ID
FROM Review r
LEFT JOIN Client c ON r.Client_ID = c.Client_ID
LEFT JOIN Freelancer f ON r.Freelancer_ID = f.Freelancer_ID
LEFT JOIN Contract ct ON r.Contract_ID = ct.Contract_ID
WHERE c.Client_ID IS NULL
   OR f.Freelancer_ID IS NULL
   OR ct.Contract_ID IS NULL;

CREATE VIEW Project_Details AS
SELECT p.Project_ID, p.Title, p.Budget, p.Status,
       c.Name AS Client_Name, cat.Category_Name
FROM Project p
JOIN Client c ON p.Client_ID = c.Client_ID
JOIN Category cat ON p.Category_ID = cat.Category_ID;

CREATE VIEW Freelancer_Details AS
SELECT f.Freelancer_ID, f.Name, f.Email, f.Experience, f.Rate,
       s.Skill_Name, fs.Proficiency
FROM Freelancer f
JOIN Freelancer_Skill fs ON f.Freelancer_ID = fs.Freelancer_ID
JOIN Skill s ON fs.Skill_ID = s.Skill_ID;

CREATE VIEW Contract_Details AS
SELECT ct.Contract_ID, p.Title AS Project_Name,
       f.Name AS Freelancer_Name, ct.Start_Date, ct.End_Date,
       ct.Total_Amount, ct.Status
FROM Contract ct
JOIN Project p ON ct.Project_ID = p.Project_ID
JOIN Proposal pr
  ON pr.Project_ID = ct.Project_ID
 AND pr.Proposal_ID = ct.Proposal_ID
JOIN Freelancer f ON pr.Freelancer_ID = f.Freelancer_ID;

CREATE VIEW Payment_Details AS
SELECT pay.Payment_ID, c.Name AS Client_Name,
       p.Title AS Project_Name, pay.Amount, pay.Payment_Date,
       pay.Method, pay.Status
FROM Payment pay
JOIN Client c ON pay.Client_ID = c.Client_ID
JOIN Contract ct ON pay.Contract_ID = ct.Contract_ID
JOIN Project p ON ct.Project_ID = p.Project_ID;

CREATE VIEW Milestone_Details AS
SELECT m.Milestone_ID, m.Title AS Milestone_Name,
       p.Title AS Project_Name, m.Due_Date, m.Amount, m.Status
FROM Milestone m
JOIN Contract ct ON m.Contract_ID = ct.Contract_ID
JOIN Project p ON ct.Project_ID = p.Project_ID;

CREATE VIEW Proposal_Details AS
SELECT pr.Proposal_ID, p.Title AS Project_Name,
       f.Name AS Freelancer_Name, pr.Bid_Amount,
       pr.Submission_Date, pr.Status
FROM Proposal pr
JOIN Project p ON pr.Project_ID = p.Project_ID
JOIN Freelancer f ON pr.Freelancer_ID = f.Freelancer_ID;

CREATE VIEW Review_Details AS
SELECT r.Review_ID, c.Name AS Client_Name,
       f.Name AS Freelancer_Name, r.Rating, r.Comment, r.Review_Date
FROM Review r
JOIN Client c ON r.Client_ID = c.Client_ID
JOIN Freelancer f ON r.Freelancer_ID = f.Freelancer_ID;

CREATE VIEW Submission_Details AS
SELECT s.Submission_ID, f.Name AS Freelancer_Name,
       m.Title AS Milestone_Name, s.Submission_Date,
       s.File_Reference, s.Status, s.Remarks
FROM Submission s
JOIN Freelancer f ON s.Freelancer_ID = f.Freelancer_ID
JOIN Milestone m ON s.Milestone_ID = m.Milestone_ID;

CREATE VIEW Project_Skill_Details AS
SELECT p.Project_ID, p.Title AS Project_Name,
       s.Skill_Name, ps.Required_Level, ps.Priority
FROM Project_Skill ps
JOIN Project p ON ps.Project_ID = p.Project_ID
JOIN Skill s ON ps.Skill_ID = s.Skill_ID;

CREATE VIEW Freelancer_Skill_Details AS
SELECT f.Freelancer_ID, f.Name AS Freelancer_Name,
       s.Skill_Name, fs.Proficiency
FROM Freelancer_Skill fs
JOIN Freelancer f ON fs.Freelancer_ID = f.Freelancer_ID
JOIN Skill s ON fs.Skill_ID = s.Skill_ID;

SELECT * FROM Project_Details;
SELECT * FROM Freelancer_Details;
SELECT * FROM Contract_Details;
SELECT * FROM Payment_Details;
SELECT * FROM Milestone_Details;
SELECT * FROM Proposal_Details;
SELECT * FROM Review_Details;
SELECT * FROM Submission_Details;
SELECT * FROM Project_Skill_Details;
SELECT * FROM Freelancer_Skill_Details;

SELECT TABLE_NAME AS View_Name
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_SCHEMA = DATABASE()
ORDER BY TABLE_NAME;

DELIMITER $$

CREATE FUNCTION Get_Client_Total_Payment(p_client_id INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_total DECIMAL(10,2);

    SELECT COALESCE(SUM(Amount), 0)
    INTO v_total
    FROM Payment
    WHERE Client_ID = p_client_id
      AND Status = 'Completed';

    RETURN v_total;
END$$

CREATE FUNCTION Get_Freelancer_Rating(p_freelancer_id INT)
RETURNS DECIMAL(3,2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_average DECIMAL(3,2);

    SELECT COALESCE(AVG(Rating), 0)
    INTO v_average
    FROM Review
    WHERE Freelancer_ID = p_freelancer_id;

    RETURN v_average;
END$$

CREATE FUNCTION fn_ContractBalance(p_contract_id INT)
RETURNS DECIMAL(12,2)
READS SQL DATA
BEGIN
    DECLARE v_total_amount DECIMAL(12,2) DEFAULT 0;
    DECLARE v_paid_amount DECIMAL(12,2) DEFAULT 0;
    DECLARE v_found INT DEFAULT 0;

    SELECT COUNT(*) INTO v_found
    FROM Contract
    WHERE Contract_ID = p_contract_id;

    IF v_found = 0 THEN
        RETURN NULL;
    END IF;

    SELECT Total_Amount INTO v_total_amount
    FROM Contract
    WHERE Contract_ID = p_contract_id;

    SELECT COALESCE(SUM(Amount), 0) INTO v_paid_amount
    FROM Payment
    WHERE Contract_ID = p_contract_id;

    RETURN v_total_amount - v_paid_amount;
END$$

CREATE FUNCTION fn_FreelancerRecordedEarnings(p_freelancer_id INT)
RETURNS DECIMAL(12,2)
READS SQL DATA
BEGIN
    DECLARE v_total_earnings DECIMAL(12,2) DEFAULT 0;

    SELECT COALESCE(SUM(pay.Amount), 0)
    INTO v_total_earnings
    FROM Payment pay
    JOIN Contract ct ON ct.Contract_ID = pay.Contract_ID
    JOIN Proposal pr
      ON pr.Project_ID = ct.Project_ID
     AND pr.Proposal_ID = ct.Proposal_ID
    WHERE pr.Freelancer_ID = p_freelancer_id;

    RETURN v_total_earnings;
END$$

DELIMITER ;

SELECT Get_Client_Total_Payment(1);
SELECT Get_Freelancer_Rating(1);
SELECT fn_ContractBalance(1);
SELECT fn_FreelancerRecordedEarnings(1);

DELIMITER $$

CREATE PROCEDURE Update_Project_Status(
    IN p_project_id INT,
    IN p_new_status VARCHAR(30)
)
BEGIN
    UPDATE Project
    SET Status = p_new_status
    WHERE Project_ID = p_project_id;
END$$

CREATE PROCEDURE Get_Freelancer_Projects(IN p_freelancer_id INT)
BEGIN
    SELECT f.Name AS Freelancer_Name, p.Title AS Project_Name,
           pr.Bid_Amount, pr.Status
    FROM Proposal pr
    JOIN Freelancer f ON pr.Freelancer_ID = f.Freelancer_ID
    JOIN Project p ON pr.Project_ID = p.Project_ID
    WHERE pr.Freelancer_ID = p_freelancer_id;
END$$

CREATE PROCEDURE Display_All_Freelancers()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_name VARCHAR(100);

    DECLARE cur CURSOR FOR
        SELECT Name FROM Freelancer;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO v_name;

        IF v_done = 1 THEN
            LEAVE read_loop;
        END IF;

        SELECT v_name AS Freelancer_Name;
    END LOOP;

    CLOSE cur;
END$$

CREATE PROCEDURE Display_All_Projects()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_title VARCHAR(150);
    DECLARE v_result TEXT DEFAULT '';

    DECLARE cur CURSOR FOR
        SELECT Title FROM Project;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO v_title;

        IF v_done = 1 THEN
            LEAVE read_loop;
        END IF;

        SET v_result = CONCAT(v_result, v_title, ', ');
    END LOOP;

    CLOSE cur;

    SELECT v_result AS All_Projects;
END$$

CREATE PROCEDURE Get_Project_Details(IN p_project_id INT)
BEGIN
    DECLARE v_found INT DEFAULT 0;

    SELECT COUNT(*) INTO v_found
    FROM Project
    WHERE Project_ID = p_project_id;

    IF v_found = 0 THEN
        SELECT 'Project not found' AS Message;
    ELSE
        SELECT * FROM Project
        WHERE Project_ID = p_project_id;
    END IF;
END$$

CREATE PROCEDURE Get_Freelancer_Details(IN p_freelancer_id INT)
BEGIN
    DECLARE v_found INT DEFAULT 0;

    SELECT COUNT(*) INTO v_found
    FROM Freelancer
    WHERE Freelancer_ID = p_freelancer_id;

    IF v_found = 0 THEN
        SELECT 'Freelancer not found' AS Message;
    ELSE
        SELECT * FROM Freelancer
        WHERE Freelancer_ID = p_freelancer_id;
    END IF;
END$$

CREATE PROCEDURE sp_FreelancerProposalActivity()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_freelancer_id INT;
    DECLARE v_name VARCHAR(120);
    DECLARE v_total INT;

    DECLARE proposal_cursor CURSOR FOR
        SELECT f.Freelancer_ID, f.Name, COUNT(p.Proposal_ID)
        FROM Freelancer f
        LEFT JOIN Proposal p ON p.Freelancer_ID = f.Freelancer_ID
        GROUP BY f.Freelancer_ID, f.Name
        ORDER BY f.Freelancer_ID;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

    DROP TEMPORARY TABLE IF EXISTS temp_proposal_activity;

    CREATE TEMPORARY TABLE temp_proposal_activity (
        Freelancer_ID INT,
        Freelancer_Name VARCHAR(120),
        Proposal_Count INT
    );

    OPEN proposal_cursor;

    proposal_loop: LOOP
        FETCH proposal_cursor
        INTO v_freelancer_id, v_name, v_total;

        IF v_done = 1 THEN
            LEAVE proposal_loop;
        END IF;

        INSERT INTO temp_proposal_activity
        VALUES (v_freelancer_id, v_name, v_total);
    END LOOP;

    CLOSE proposal_cursor;

    SELECT * FROM temp_proposal_activity
    ORDER BY Freelancer_ID;
END$$

CREATE PROCEDURE sp_MilestoneDetailsReport()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_milestone_id INT;
    DECLARE v_contract_id INT;
    DECLARE v_title VARCHAR(255);
    DECLARE v_due_date DATE;
    DECLARE v_amount DECIMAL(12,2);
    DECLARE v_status VARCHAR(30);

    DECLARE milestone_cursor CURSOR FOR
        SELECT Milestone_ID, Contract_ID, Title,
               Due_Date, Amount, Status
        FROM Milestone
        ORDER BY Due_Date, Milestone_ID;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

    DROP TEMPORARY TABLE IF EXISTS temp_milestone_report;

    CREATE TEMPORARY TABLE temp_milestone_report (
        Milestone_ID INT,
        Contract_ID INT,
        Milestone_Title VARCHAR(255),
        Due_Date DATE,
        Amount DECIMAL(12,2),
        Milestone_Status VARCHAR(30)
    );

    OPEN milestone_cursor;

    milestone_loop: LOOP
        FETCH milestone_cursor
        INTO v_milestone_id, v_contract_id, v_title,
             v_due_date, v_amount, v_status;

        IF v_done = 1 THEN
            LEAVE milestone_loop;
        END IF;

        INSERT INTO temp_milestone_report
        VALUES (v_milestone_id, v_contract_id, v_title,
                v_due_date, v_amount, v_status);
    END LOOP;

    CLOSE milestone_cursor;

    SELECT * FROM temp_milestone_report
    ORDER BY Due_Date, Milestone_ID;
END$$

CREATE PROCEDURE sp_AcceptProposal(
    IN p_proposal_id INT,
    IN p_start_date DATE,
    IN p_end_date DATE
)
main: BEGIN
    DECLARE v_project_id INT DEFAULT NULL;
    DECLARE v_bid_amount DECIMAL(12,2) DEFAULT NULL;
    DECLARE v_proposal_status VARCHAR(30) DEFAULT NULL;
    DECLARE v_project_status VARCHAR(30) DEFAULT NULL;
    DECLARE v_found INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT COUNT(*) INTO v_found
    FROM Proposal
    WHERE Proposal_ID = p_proposal_id;

    IF v_found = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Proposal does not exist';
    END IF;

    SELECT Project_ID, Bid_Amount, Status
    INTO v_project_id, v_bid_amount, v_proposal_status
    FROM Proposal
    WHERE Proposal_ID = p_proposal_id
    FOR UPDATE;

    SELECT Status INTO v_project_status
    FROM Project
    WHERE Project_ID = v_project_id
    FOR UPDATE;

    IF v_proposal_status <> 'Pending' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Only a Pending proposal can be accepted';
    END IF;

    IF v_project_status <> 'Open' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'The project must be Open';
    END IF;

    IF p_start_date IS NULL OR p_end_date IS NULL
       OR p_end_date < p_start_date THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Enter valid contract dates';
    END IF;

    UPDATE Proposal
    SET Status = 'Accepted'
    WHERE Proposal_ID = p_proposal_id;

    INSERT INTO Contract
        (Project_ID, Proposal_ID, Start_Date,
         End_Date, Total_Amount, Status)
    VALUES
        (v_project_id, p_proposal_id, p_start_date,
         p_end_date, v_bid_amount, 'Active');

    UPDATE Project
    SET Status = 'In Progress'
    WHERE Project_ID = v_project_id;

    COMMIT;

    SELECT 'Proposal accepted and contract created' AS Result,
           v_project_id AS Project_ID,
           p_proposal_id AS Proposal_ID;
END$$

CREATE PROCEDURE sp_RecordClientPayment(
    IN p_contract_id INT,
    IN p_client_id INT,
    IN p_amount DECIMAL(12,2),
    IN p_method VARCHAR(100)
)
main: BEGIN
    DECLARE v_contract_amount DECIMAL(12,2) DEFAULT NULL;
    DECLARE v_project_client INT DEFAULT NULL;
    DECLARE v_paid_amount DECIMAL(12,2) DEFAULT 0;
    DECLARE v_found INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    IF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Payment amount must be greater than zero';
    END IF;

    SELECT COUNT(*) INTO v_found
    FROM Contract
    WHERE Contract_ID = p_contract_id;

    IF v_found = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Contract does not exist';
    END IF;

    SELECT ct.Total_Amount, pr.Client_ID
    INTO v_contract_amount, v_project_client
    FROM Contract ct
    JOIN Project pr ON pr.Project_ID = ct.Project_ID
    WHERE ct.Contract_ID = p_contract_id
    FOR UPDATE;

    IF v_project_client <> p_client_id THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Client does not own this contract';
    END IF;

    SELECT COALESCE(SUM(Amount), 0)
    INTO v_paid_amount
    FROM Payment
    WHERE Contract_ID = p_contract_id;

    IF v_paid_amount + p_amount > v_contract_amount THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Payment is greater than the remaining balance';
    END IF;

    INSERT INTO Payment
        (Contract_ID, Client_ID, Amount, Payment_Date, Method, Status)
    VALUES
        (p_contract_id, p_client_id, p_amount,
         CURRENT_DATE(), p_method, 'Completed');

    COMMIT;

    SELECT 'Payment recorded successfully' AS Result,
           p_contract_id AS Contract_ID,
           p_amount AS Payment_Amount,
           v_contract_amount - v_paid_amount - p_amount
               AS Remaining_Balance;
END$$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER Update_Project_After_Contract
AFTER INSERT ON Contract
FOR EACH ROW
BEGIN
    UPDATE Project
    SET Status = 'In Progress'
    WHERE Project_ID = NEW.Project_ID;
END$$

CREATE TRIGGER Update_Milestone_After_Submission
AFTER INSERT ON Submission
FOR EACH ROW
BEGIN
    UPDATE Milestone
    SET Status = 'Submitted'
    WHERE Milestone_ID = NEW.Milestone_ID;
END$$

CREATE TRIGGER trg_ValidateContractProposal
BEFORE INSERT ON Contract
FOR EACH ROW
BEGIN
    DECLARE v_proposal_project INT DEFAULT NULL;
    DECLARE v_proposal_status VARCHAR(30) DEFAULT NULL;

    SELECT Project_ID, Status
    INTO v_proposal_project, v_proposal_status
    FROM Proposal
    WHERE Proposal_ID = NEW.Proposal_ID;

    IF v_proposal_project <> NEW.Project_ID THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Proposal and contract project do not match';
    END IF;

    IF v_proposal_status <> 'Accepted' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Only an Accepted proposal can create a contract';
    END IF;
END$$

CREATE TRIGGER trg_ValidateSubmissionFreelancer
BEFORE INSERT ON Submission
FOR EACH ROW
BEGIN
    DECLARE v_match_count INT DEFAULT 0;
    DECLARE v_assigned_freelancer INT DEFAULT NULL;

    SELECT COUNT(*), MAX(pr.Freelancer_ID)
    INTO v_match_count, v_assigned_freelancer
    FROM Milestone m
    JOIN Contract ct ON ct.Contract_ID = m.Contract_ID
    JOIN Proposal pr
      ON pr.Project_ID = ct.Project_ID
     AND pr.Proposal_ID = ct.Proposal_ID
    WHERE m.Milestone_ID = NEW.Milestone_ID;

    IF v_match_count = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Milestone or assigned freelancer was not found';
    END IF;

    IF v_assigned_freelancer <> NEW.Freelancer_ID THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Submission freelancer does not match the contract freelancer';
    END IF;
END$$

DELIMITER ;

CALL Update_Project_Status(1, 'In Progress');
SELECT Project_ID, Status FROM Project;

CALL Get_Freelancer_Projects(1);
CALL Display_All_Freelancers();
CALL Display_All_Projects();
CALL Get_Project_Details(1);
CALL Get_Project_Details(99);
CALL Get_Freelancer_Details(99);
CALL sp_FreelancerProposalActivity();
CALL sp_MilestoneDetailsReport();

SHOW PROCEDURE STATUS WHERE Db = 'FreelanceMarketplace';
SHOW FUNCTION STATUS WHERE Db = 'FreelanceMarketplace';
SHOW TRIGGERS FROM FreelanceMarketplace;

SELECT COUNT(*) AS Total_Procedures
FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = DATABASE()
  AND ROUTINE_TYPE = 'PROCEDURE';

SELECT ROUTINE_NAME
FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = DATABASE()
  AND ROUTINE_TYPE = 'FUNCTION';

SELECT COUNT(*) AS Total_Views
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_SCHEMA = DATABASE();

SELECT COUNT(*) AS Total_Triggers
FROM INFORMATION_SCHEMA.TRIGGERS
WHERE TRIGGER_SCHEMA = DATABASE();
