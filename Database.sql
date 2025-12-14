-- Create Users table
CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL
);

-- Create JobListings table
CREATE TABLE JobListings (
    job_id INT PRIMARY KEY,
    employer_id INT,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    location VARCHAR(255),
    salary DECIMAL(10, 2),
    FOREIGN KEY (employer_id) REFERENCES Users(user_id)
);

-- Create Applications table
CREATE TABLE Applications (
    application_id INT PRIMARY KEY,
    job_id INT,
    user_id INT,
    status VARCHAR(50),
    FOREIGN KEY (job_id) REFERENCES JobListings(job_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

-- Create Messages table
CREATE TABLE Messages (
    message_id INT PRIMARY KEY,
    sender_id INT,
    receiver_id INT,
    message_text TEXT,
    timestamp TIMESTAMP,
    FOREIGN KEY (sender_id) REFERENCES Users(user_id),
    FOREIGN KEY (receiver_id) REFERENCES Users(user_id)
);
-- Insert Users
INSERT INTO Users (user_id, username, email, password, role) VALUES
(1, 'john_doe', 'john@example.com', 'password123', 'applicant'),
(2, 'jane_smith', 'jane@example.com', 'password456', 'employer'),
(3, 'alice_wonder', 'alice@example.com', 'password789', 'applicant'),
(4, 'bob_builder', 'bob@example.com', 'password101', 'employer');

-- Insert Job Listings
INSERT INTO JobListings (job_id, employer_id, title, description, location, salary) VALUES
(1, 2, 'Software Engineer', 'Develop and maintain software applications.', 'New York', 90000.00),
(2, 4, 'Project Manager', 'Oversee projects and coordinate teams.', 'San Francisco', 95000.00),
(3, 2, 'UX Designer', 'Design user experiences for web applications.', 'Chicago', 85000.00);

-- Insert Applications
INSERT INTO Applications (application_id, job_id, user_id, status) VALUES
(1, 1, 1, 'Applied'),
(2, 2, 3, 'Interview Scheduled'),
(3, 1, 3, 'Rejected'),
(4, 3, 1, 'Accepted');

-- Insert Messages
INSERT INTO Messages (message_id, sender_id, receiver_id, message_text, timestamp) VALUES
(1, 1, 2, 'I am interested in the Software Engineer position.', NOW()),
(2, 2, 1, 'Thank you for your application, we will get back to you soon.', NOW()),
(3, 3, 4, 'Can we discuss the Project Manager role?', NOW()),
(4, 4, 3, 'Looking forward to hearing from you!', NOW());

-- Display all users
SELECT * FROM Users;

-- Display all job listings
SELECT * FROM JobListings;

-- Display all applications
SELECT * FROM Applications;

-- Display all messages
SELECT * FROM Messages;
