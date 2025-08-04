-- Create a database named library_db
CREATE DATABASE library_db;

-- Create a table of books with columns:
-- ○ book_id (SERIAL PRIMARY KEY), title (VARCHAR), author (VARCHAR),
-- year_published (INT), isAvailable (boolean), price, publication
create table books(
book_id serial primary key,
title varchar (50),
author varchar (50),
year_published integer,
is_available boolean,
price numeric(10,2),
publication varchar(50)
);

-- Insert 15 sample books (e.g., "The Great Book", "1984").
insert into books(title,author,year_published,is_available,price,publication)
values
('The Great Book', 'Ali Khan', 1987, TRUE, 500.00, 'Daily Pages'),
('My First Story', 'Sara Ahmed', 2018, TRUE, 300.00, 'Star Books'),
('Learning SQL', 'John Smith', 2022, FALSE, 450.00, 'Tech Press'),
('Fun with Code', 'Ayesha Noor', 2021, TRUE, 350.00, 'CodeHouse'),
('History of Earth', 'Zain Ali', 1999, FALSE, 400.00, 'Daily Pages'),
('Math Basics', 'Ahmed Raza', 2017, TRUE, 250.00, 'Student Press'),
('Science World', 'Farah Zubair', 1800, FALSE, 320.00, 'EduBooks'),
('Simple English', 'Nida Hassan', 1996, TRUE, 280.00, 'Learn & Grow'),
('Computer Guide', 'Talha Khan', 1985, TRUE, 600.00, 'Daily Pages'),
('Easy Drawing', 'Hira Fatima', 2020, TRUE, 200.00, 'Creative Ink'),
('My Journal', 'Imran Saeed', 2022, FALSE, 150.00, 'Daily Pages'),
('Kids Poems', 'Rabia Noor', 1980, TRUE, 180.00, 'Little Words'),
('Good Habits', 'Kashif Mehmood', 2021, TRUE, 220.00, 'Bright Books'),
('Quick Recipes', 'Fatima Rizvi', 2018, FALSE, 300.00, 'Daily Pages'),
('Animal World', 'Hassan Ali', 2014, TRUE, 270.00, 'Nature House');

-- Select all books published after 2000
SELECT * FROM books
where year_published > 2000;

-- Select books with a price less than 599.00, ordered by price in descending order
SELECT * FROM books
where price < 599.00
-- order by price desc;

-- Select the top 3 most expensive books
SELECT * FROM books
ORDER BY price DESC
LIMIT 3;

-- Select 2 books, skipping the first 2, ordered by publication_year in descending order
SELECT * FROM books
ORDER BY year_published DESC
offset 2;

-- Select all books of the publication “XYZ” ordered alphabetically by title
SELECT * FROM books
WHERE publication = 'Daily Pages'
ORDER BY title ASC;
