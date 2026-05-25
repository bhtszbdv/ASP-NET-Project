CREATE TABLE [dbo].[Users] (
    [UID]       INT           IDENTITY (1001, 1) NOT NULL,
    [Username]  VARCHAR (50)  NOT NULL,
    [Password]  VARCHAR (100) NOT NULL,
    [UserType]  VARCHAR (20)  NOT NULL,
    [FirstName] VARCHAR (50)  NOT NULL,
    [LastName]  VARCHAR (50)  NOT NULL,
    [Email]     VARCHAR (100) NOT NULL,
    [Mobile]    VARCHAR (20)  NULL,
    PRIMARY KEY CLUSTERED ([UID] ASC),
    UNIQUE NONCLUSTERED ([Username] ASC)
);
CREATE TABLE [dbo].[Courses] (
    [CourseID]          INT           IDENTITY (1, 1) NOT NULL,
    [CourseTitle]       VARCHAR (100) NOT NULL,
    [CourseDescription] VARCHAR (500) NULL,
    [CourseImage]       VARCHAR (200) NULL,
    [IsPublic]          BIT           DEFAULT ((0)) NULL,
    PRIMARY KEY CLUSTERED ([CourseID] ASC)
);
CREATE TABLE [dbo].[Enrollments] (
    [EnrollmentID] INT IDENTITY (1, 1) NOT NULL,
    [UID]          INT NULL,
    [CourseID]     INT NULL,
    PRIMARY KEY CLUSTERED ([EnrollmentID] ASC),
    FOREIGN KEY ([UID]) REFERENCES [dbo].[Users] ([UID]),
    FOREIGN KEY ([CourseID]) REFERENCES [dbo].[Courses] ([CourseID])
);

CREATE TABLE Resources (
    ResourceID INT IDENTITY PRIMARY KEY,
    CourseID INT NOT NULL,
    Title VARCHAR(200) NOT NULL,
    FilePath VARCHAR(255) NOT NULL,
    Description VARCHAR(500),

    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

CREATE TABLE VirtualLabs (
    LabID INT IDENTITY PRIMARY KEY,
    CourseID INT NOT NULL,
    LabTitle VARCHAR(200) NOT NULL,
    LabLink VARCHAR(255) NOT NULL,
    Description VARCHAR(500),

    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);
CREATE TABLE Discussions (
    DiscussionID INT IDENTITY PRIMARY KEY,
    CourseID INT NOT NULL,
    Username VARCHAR(100),
    Message TEXT NOT NULL,
    DatePosted DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

CREATE TABLE Assessments (
    AssessmentID INT IDENTITY PRIMARY KEY,
    CourseID INT NOT NULL,
    Title VARCHAR(200),
    Description VARCHAR(500),
    QuizLink VARCHAR(255),

    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);


CREATE TABLE ContactMessages (
    MessageID INT IDENTITY PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Subject VARCHAR(200) NOT NULL,
    Message TEXT NOT NULL,
    DateSent DATETIME DEFAULT GETDATE()
);



CREATE TABLE FAQs (
    FAQID INT IDENTITY PRIMARY KEY,
    Question VARCHAR(500) NOT NULL,
    Answer TEXT NOT NULL,
    Category VARCHAR(100) NOT NULL
);


CREATE TABLE Notifications (
    NotificationID INT IDENTITY PRIMARY KEY,
    Username VARCHAR(100) NOT NULL,
    Message VARCHAR(500) NOT NULL,
    DateCreated DATETIME DEFAULT GETDATE(),
    IsRead BIT DEFAULT 0
);

INSERT INTO Users
(Username, Password, UserType, FirstName, LastName, Email, Mobile)
VALUES
('alex', 'alex123', 'Member', 'Alex', 'Tan', 'alextan@gmail.com', '0129988776'),
('lina', 'lina123', 'Member', 'Lina', 'Rahman', 'linarahman@gmail.com', '0115566778'),
('omar', 'omar123', 'Member', 'Omar', 'Hassan', 'omarhassan@gmail.com', '0134455667'),
('siti', 'siti123', 'Member', 'Siti', 'Aminah', 'sitiaminah@gmail.com', '0123344556'),
('john', 'john123', 'Member', 'John', 'Lim', 'johnlim@gmail.com', '0102233445'),
('meera', 'meera123', 'Member', 'Meera', 'Kumar', 'meerakumar@gmail.com', '0124455667'),
('daniel', 'daniel123', 'Member', 'Daniel', 'Wong', 'danielwong@gmail.com', '0116677889'),
('farah', 'farah123', 'Member', 'Farah', 'Ibrahim', 'farahibrahim@gmail.com', '0139988776'),
('liam', 'liam123', 'Member', 'Liam', 'Ong', 'liamong@gmail.com', '0127788990'),
('hannah', 'hannah123', 'Member', 'Hannah', 'Lee', 'hannahlee@gmail.com', '0109988776'),
('admin', 'admin123', 'Admin', 'System', 'Admin', 'admin@gmail.com', '0110000000');

INSERT INTO Courses
(CourseTitle, CourseDescription, CourseImage, IsPublic)
VALUES
('Cybersecurity Basics',
'Learn cybersecurity fundamentals including threats, attacks, and defense strategies.',
'images/cybersecurity.jpg',
1),

('Implementation of Secure Systems',
'Learn to design and strengthen secure systems.',
'images/securesystems.jpg',
1),

('Ethical Hacking',
'Learn how attackers find vulnerabilities in systems.',
'images/ethicalhacking.jpg',
0),

('Data Structures',
'Understand arrays, stacks, queues, trees, and graphs.',
'images/datastructures.jpg',
1),

('Introduction Python Programming',
'Learn Python from basics to intermediate level.',
'images/intropython.jpg',
1),

('Introduction to Java Programming',
'Learn Java syntax, OOP concepts, and application development.',
'images/introjava.jpg',
1),

('Web Development',
'Learn HTML, CSS, JavaScript, and ASP.NET development.',
'images/webdev.jpg',
0),

('Introduction to Networking',
'Basics of computer networking and protocols.',
'images/intronetworking.jpg',
0),

('Advanced Networking',
'Routing, switching, and enterprise network design.',
'images/advnetworking.jpg',
0),

('Digital Forensics',
'Learn investigation techniques and forensic tools.',
'images/forensics.jpg',
0),

('Machine Learning Basics',
'Introduction to AI and ML concepts.',
'images/machinelearning.jpg',
1),

('Database Management Systems',
'Learn SQL, normalization, and relational databases.',
'images/dbms.jpg',
1),

('Mobile App Development',
'Build Android and iOS applications using modern tools.',
'images/mobileapp.jpg',
0),

('Cloud Computing Fundamentals',
'Introduction to AWS, Azure, and cloud architecture.',
'images/cloud.jpg',
1),

('Operating Systems',
'Learn process management, memory, and scheduling.',
'images/os.jpg',
1);

INSERT INTO Enrollments
(UID, CourseID)
VALUES
-- Alex (1002)
(1002, 1),
(1002, 4),
(1002, 5),
(1002, 7),
(1002, 11),

-- Lina (1003)
(1003, 2),
(1003, 5),
(1003, 6),
(1003, 12),

-- Omar (1004)
(1004, 3),
(1004, 4),
(1004, 8),
(1004, 9),

-- Siti (1005)
(1005, 1),
(1005, 6),
(1005, 10),
(1005, 13),

-- John (1006)
(1006, 2),
(1006, 5),
(1006, 7),
(1006, 12),

-- Meera (1007)
(1007, 1),
(1007, 3),
(1007, 11),
(1007, 14),

-- Daniel (1008)
(1008, 4),
(1008, 6),
(1008, 9),
(1008, 15),

-- Farah (1009)
(1009, 5),
(1009, 7),
(1009, 12),
(1009, 13),

-- Liam (1010)
(1010, 8),
(1010, 9),
(1010, 10),
(1010, 14),

-- Hannah (1011)
(1011, 1),
(1011, 2),
(1011, 11),
(1011, 15);

INSERT INTO FAQs (Question, Answer, Category) VALUES
('What is NetGuard?', 'NetGuard is a secure web-based learning platform dedicated to educating students and professionals on cybersecurity fundamentals, secure systems, and safe online practices.', 'General'),
('How do I enroll in a course?', 'Navigate to the All Courses section on your dashboard, select the course you want to learn, and click on Enroll. Once enrolled, the course will appear in your My Courses list.', 'Courses'),
('What should I do if I forget my password?', 'Click on the Forgot Password link on the login page. You will need to enter your username, email, and mobile number to verify your identity and reset your password.', 'Account'),
('How can I participate in course discussions?', 'Go to the Course Page of any course you are enrolled in, and click on the Discussion tab. You will be able to read existing posts and share your questions and answers with other students.', 'Discussions'),
('What are Virtual Labs?', 'Virtual Labs are hands-on, interactive environments where you can practice cybersecurity exercises, such as identifying vulnerabilities or setting up secure firewalls, directly in your browser.', 'Labs');


INSERT INTO Discussions (CourseID, Username, Message, DatePosted) VALUES
(1, 'alex', 'Welcome to the Cybersecurity Basics discussion forum! Let''s use this space to ask questions about threats and defense strategies.', GETDATE()),
(1, 'lina', 'Does anyone have a good explanation of the difference between symmetric and asymmetric encryption?', GETDATE()),
(1, 'admin', 'Sure Lina! Symmetric encryption uses the same key for both encryption and decryption, whereas asymmetric encryption uses a public-private key pair.', GETDATE());
