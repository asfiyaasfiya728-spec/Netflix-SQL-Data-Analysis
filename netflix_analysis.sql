CREATE TABLE netflix (
    show_id INT,
    title VARCHAR(100),
    type VARCHAR(20),
    director VARCHAR(50),
    country VARCHAR(50),
    release_year INT,
    rating VARCHAR(10),
    duration VARCHAR(20),
    genre VARCHAR(50)
);

INSERT INTO netflix VALUES
(1, 'Stranger Things', 'TV Show', 'Duffer Brothers', 'USA', 2016, 'TV-14', '4 Seasons', 'Sci-Fi');

INSERT INTO netflix VALUES
(2, 'Money Heist', 'TV Show', 'Alex Pina', 'Spain', 2017, 'TV-MA', '5 Seasons', 'Crime');

INSERT INTO netflix VALUES
(3, 'Wednesday', 'TV Show', 'Tim Burton', 'USA', 2022, 'TV-14', '1 Season', 'Fantasy');

INSERT INTO netflix VALUES
(4, 'Extraction', 'Movie', 'Sam Hargrave', 'USA', 2020, 'R', '120 min', 'Action');

INSERT INTO netflix VALUES
(5, 'RRR', 'Movie', 'S. S. Rajamouli', 'India', 2022, 'UA', '180 min', 'Action');

INSERT INTO netflix VALUES
(6, 'Lucifer', 'TV Show', 'Tom Kapinos', 'USA', 2016, 'TV-14', '6 Seasons', 'Fantasy');

INSERT INTO netflix VALUES
(7, 'Squid Game', 'TV Show', 'Hwang Dong-hyuk', 'South Korea', 2021, 'TV-MA', '1 Season', 'Thriller');

INSERT INTO netflix VALUES
(8, 'Jawan', 'Movie', 'Atlee', 'India', 2023, 'UA', '170 min', 'Action');

SELECT * FROM netflix ;

SELECT COUNT (*)AS total_shows
FROM netflix ;

SELECT type,COUNT (*) AS total
FROM netflix
GROUP BY type;

SELECT * FROM netflix
WHERE release_year > 2020 ;

SELECT * FROM netflix
WHERE country = 'India' ;

SELECT genre, COUNT (*) AS total_count
FROM netflix
GROUP BY genre ;

SELECT MAX(release_year) AS latest_show
FROM netflix ;

SELECT MIN(release_year) AS latest_show
FROM netflix ;

SELECT * FROM netflix
ORDER BY release_year DESC ;

SELECT rating, COUNT(*) AS total
FROM netflix
GROUP BY rating ;

SELECT country, COUNT(*) AS total_content
FROM netflix 
GROUP BY country 
ORDER BY total_content DESC ;

SELECT genre, COUNT(*) AS total
FROM netflix
GROUP BY genre
HAVING COUNT(*) > 1;

SELECT * FROM netflix
WHERE type = 'Movie' ;

SELECT * FROM netflix
WHERE type = 'TV Show';

SELECT COUNT(*) AS usa_content
FROM netflix
WHERE country = 'USA';

