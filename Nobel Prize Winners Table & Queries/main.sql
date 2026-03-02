CREATE TABLE Nobel_Prize (
    id INTEGER PRIMARY KEY,
    winner_name TEXT,
    category TEXT,
    year INTEGER,
    country TEXT
);

INSERT INTO Nobel_Prize (winner_name, category, year, country)
VALUES
('Albert Einstein', 'Physics', 1921, 'Germany'),
('Marie Curie', 'Chemistry', 1911, 'Poland'),
('C. V. Raman', 'Physics', 1930, 'India'),
('Malala Yousafzai', 'Peace', 2014, 'Pakistan'),
('Rabindranath Tagore', 'Literature', 1913, 'India'),
('Subrahmanyan Chandrasekhar', 'Physics', 1983, 'India');

SELECT * FROM Nobel_Prize
WHERE year > 1950;

SELECT * FROM Nobel_Prize
WHERE category = 'Physics';

SELECT category, COUNT(*) AS total_winners
FROM Nobel_Prize
GROUP BY category;

SELECT category, COUNT(*) AS total_winners
FROM Nobel_Prize
GROUP BY category;

SELECT country, COUNT(*) AS total
FROM Nobel_Prize
GROUP BY country;

SELECT country, COUNT(*) AS total
FROM Nobel_Prize
GROUP BY country
HAVING COUNT(*) > 1;


SELECT * FROM Nobel_Prize
ORDER BY year ASC;

SELECT * FROM Nobel_Prize
ORDER BY year DESC;
