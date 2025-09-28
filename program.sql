-- Create Database
CREATE DATABASE xprogram;
USE xprogram;

-- Students Table
CREATE TABLE Students (
    StudentID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Interests VARCHAR(255),
    PreferredUniversity VARCHAR(100),
    SkillsNeeded VARCHAR(255)
);

-- Mentors Table
CREATE TABLE Mentors (
    MentorID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    University VARCHAR(100),
    Expertise VARCHAR(255),
    Availability VARCHAR(50) NOT NULL
);

-- Pairings Table
CREATE TABLE Pairings (
    PairID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT NOT NULL,
    MentorID INT NOT NULL,
    StartDate DATE NOT NULL,
    Status ENUM('Active','Completed','Pending') DEFAULT 'Active',
    CONSTRAINT fk_student FOREIGN KEY (StudentID) REFERENCES Students(StudentID) ON DELETE CASCADE,
    CONSTRAINT fk_mentor FOREIGN KEY (MentorID) REFERENCES Mentors(MentorID) ON DELETE CASCADE,
    CONSTRAINT uq_pair UNIQUE (StudentID, MentorID) -- prevents duplicate pairings
);


-- Insert Sample Data


-- Students
INSERT INTO Students (Name, Email, Interests, PreferredUniversity, SkillsNeeded)
VALUES
('Alice Kim', 'alice.kim@email.com', 'Science, Debate', 'University of Nairobi', 'Time Management'),
('David Mwangi', 'david.mwangi@email.com', 'Technology, Coding', 'Strathmore University', 'Public Speaking'),
('Grace Achieng', 'grace.achieng@email.com', 'Business, Leadership', 'Kenyatta University', 'Research Skills'),
('John Otieno', 'john.otieno@email.com', 'Arts, Music', 'USIU', 'Note-taking'),
('Mary Wanjiku', 'mary.wanjiku@email.com', 'Engineering, Math', 'JKUAT', 'Presentation Skills');

-- Mentors
INSERT INTO Mentors (Name, Email, University, Expertise, Availability)
VALUES
('Brian Otieno', 'brian.otieno@email.com', 'Strathmore University', 'Public Speaking', '2 hrs/week'),
('Cynthia Njeri', 'cynthia.njeri@email.com', 'University of Nairobi', 'Research Skills', '3 hrs/week'),
('Peter Kamau', 'peter.kamau@email.com', 'JKUAT', 'Mathematics, Engineering', '1 hr/week'),
('Joyce Anyango', 'joyce.anyango@email.com', 'USIU', 'Arts, Music, Creativity', '2 hrs/week'),
('Samuel Kariuki', 'samuel.kariuki@email.com', 'Kenyatta University', 'Leadership, Business', '3 hrs/week');

-- Pairings
INSERT INTO Pairings (StudentID, MentorID, StartDate, Status)
VALUES
(1, 2, '2025-09-01', 'Active'), -- Alice with Cynthia
(2, 1, '2025-09-01', 'Active'), -- David with Brian
(3, 5, '2025-09-01', 'Active'), -- Grace with Samuel
(4, 4, '2025-09-01', 'Active'), -- John with Joyce
(5, 3, '2025-09-01', 'Active'); -- Mary with Peter
