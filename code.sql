DROP TABLE IF EXISTS netflix;

CREATE TABLE netflix
(
    show_id      VARCHAR(5),
    type         VARCHAR(10),
    title        VARCHAR(250),
    director     VARCHAR(550),
    casts        VARCHAR(1050),
    country      VARCHAR(550),
    date_added   VARCHAR(55),
    release_year INT,
    rating       VARCHAR(15),
    duration     VARCHAR(15),
    listed_in    VARCHAR(250),
    description  VARCHAR(550)
);

SELECT * FROM netflix

--1.count the number of movies vs tv show--

SELECT 
    type,
    COUNT(*) AS total_count
FROM netflix
GROUP BY type;

---2.list all movies released in a specific year(eg. 2020)---

SELECT *
FROM netflix
WHERE type = 'Movie'
AND release_year = 2020;

----3. find the top 5 countries with the most content on netflix---
SELECT
    country,
    COUNT(*) AS total_content
FROM netflix
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_content DESC
LIMIT 5;



-----4.find the most common rating for movies and tv show--


SELECT
    type,
    rating,
    COUNT(*) AS total_count
FROM netflix
WHERE rating IS NOT NULL
GROUP BY type, rating
ORDER BY type, total_count DESC;


---5.find the top 5 countries with the most content on netflix---


select

unnest(string_to_array(country, ',')) as new_country,
count(show_id) as total_content
from netflix group by new_country 
order by total_content desc limit 5;


select country ,unnest (string_to_array(country,',')) from netflix;

--6.identify the longest movies---
SELECT
    title,
    duration
FROM netflix
WHERE type = 'Movie'
    AND duration IS NOT NULL
ORDER BY
    CAST(REPLACE(duration, ' min', '') AS INTEGER) DESC
LIMIT 10;


--7.Find Content Added in the Last 5 Years


SELECT
    title,
    type,
    date_added
FROM netflix
WHERE date_added IS NOT NULL
AND TO_DATE(TRIM(date_added), 'Month DD, YYYY')
    >= CURRENT_DATE - INTERVAL '5 years'
ORDER BY date_added DESC;


---8.Find All Movies/TV Shows by Director 'Rajiv Chilaka'

SELECT
    title,
    type,
    director
FROM netflix
WHERE director ILIKE '%Rajiv Chilaka%';


--9.List All TV Shows with More Than 5 Seasons
SELECT
    title,
    duration
FROM netflix
WHERE type = 'TV Show'
AND CAST(
    REPLACE(duration, ' Seasons', '') AS INTEGER
) > 5;

---10..Count the Number of Content Items in Each Genre--


SELECT
    TRIM(genre) AS genre,
    COUNT(*) AS total_content
FROM netflix,
UNNEST(STRING_TO_ARRAY(listed_in, ',')) AS genre
GROUP BY TRIM(genre)
ORDER BY total_content DESC;



---11. List All Movies That Are Documentaries--

SELECT
    title,
    type,
    listed_in,
    release_year
FROM netflix
WHERE type = 'Movie'
AND listed_in ILIKE '%Documentaries%';
