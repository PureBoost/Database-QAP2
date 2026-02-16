--Tables and Data

CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    school_enrollment_date DATE
);

CREATE TABLE professors (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(100)
);

CREATE TABLE courses (
    id SERIAL PRIMARY KEY,
    course_name VARCHAR(100),
    course_description TEXT,
    professor_id INT REFERENCES professors(id)
);

CREATE TABLE enrollments (
    id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(id),
    course_id INT REFERENCES courses(id),
    enrollment_date DATE
);

--Insert

INSERT INTO students (first_name, last_name, email, school_enrollment_date) VALUES
('Jim', 'Pickens', 'JPickens@school.com', '2020-09-01'),
('Donald', 'Hynes', 'DHynes@school.com', '2020-09-01'),
('Santa', 'Claus', 'SClaus@school.com', '2019-12-13'),
('Kevin', 'CallMe', 'KCallMe@school.com', '2021-08-20'),
('Bob', 'Smith', 'BSmith@school.com', '2020-10-12');

INSERT INTO professors (first_name, last_name, department) VALUES
('Jared', 'Jekko', 'JavaScript'),
('Sandy', 'Walts', 'Databases'),
('Harold', 'Volt', 'AWS'),
('Cory', 'Williams', 'JavaScript');

INSERT INTO courses (course_name, course_description, professor_id) VALUES
('English 101', 'Learn the basics of English Grammar.', 1),
('Math 101', 'Learn why letters are used in math. Wait who thought that was a good idea?', 2),
('Physics 101', 'Learn why things go up and come back down.', 3);

INSERT INTO enrollments (student_id, course_id, enrollment_date) VALUES
(1, 1, '2020-09-01'),
(1, 3, '2020-10-01'),
(2, 1, '2020-09-01'),
(3, 3, '2019-12-15'),
(5, 3, '2020-10-13');
 
 --Queries

SELECT first_name|| ' ' ||last_name AS full_name FROM students JOIN enrollments ON students.id = enrollments.student_id JOIN courses ON enrollments.course_id = courses.id WHERE course_name = 'Physics 101';

SELECT first_name|| ' ' ||last_name AS full_name, department FROM professors;

SELECT course_name FROM courses JOIN enrollments ON courses.id = enrollments.course_id;

--Updates

UPDATE students SET email = 'GiftGiver@school.com' WHERE first_name = 'Santa' AND last_name = 'Claus';

--Removes

DELETE FROM enrollments WHERE course_id = 1 AND student_id = 1;



