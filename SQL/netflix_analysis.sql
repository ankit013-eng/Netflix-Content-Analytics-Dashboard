
-- Netflix Content Analytics - SQL Analysis


-- 1. Total Content
SELECT COUNT(*) AS total_titles
FROM netflix_titles;

-- 2. Movies vs TV Shows
SELECT type,
       COUNT(*) AS total_count
FROM netflix_titles
GROUP BY type;

-- 3. Top 10 Content Producing Countries
SELECT country,
       COUNT(show_id) AS total_titles
FROM Countries
GROUP BY country
ORDER BY total_titles DESC
LIMIT 10;

-- 4. Top 10 Genres
SELECT listed_in,
       COUNT(show_id) AS total_titles
FROM `Listed In`
GROUP BY listed_in
ORDER BY total_titles DESC
LIMIT 10;

-- 5. Yearly Content Additions
SELECT YEAR(date_added) AS year_added,
       COUNT(*) AS titles_added
FROM netflix_titles
WHERE date_added IS NOT NULL
GROUP BY YEAR(date_added)
ORDER BY year_added;

-- 6. Content Rating Distribution
SELECT rating,
       COUNT(*) AS total_titles
FROM netflix_titles
GROUP BY rating
ORDER BY total_titles DESC;

-- 7. Average Release Year by Content Type
SELECT type,
       ROUND(AVG(release_year), 0) AS avg_release_year
FROM netflix_titles
GROUP BY type;

-- 8. Top Directors by Number of Titles
SELECT director,
       COUNT(show_id) AS total_titles
FROM Directors
GROUP BY director
ORDER BY total_titles DESC
LIMIT 10;

-- 9. Top Cast Members by Number of Titles
SELECT cast,
       COUNT(show_id) AS total_titles
FROM Cast
GROUP BY cast
ORDER BY total_titles DESC
LIMIT 10;

-- 10. Content Added After 2016
SELECT COUNT(*) AS titles_after_2016
FROM netflix_titles
WHERE YEAR(date_added) >= 2016;

-- 11. Country Contribution Percentage
SELECT country,
       COUNT(show_id) AS total_titles,
       ROUND(
           COUNT(show_id) * 100.0 /
           (SELECT COUNT(*) FROM netflix_titles),
           2
       ) AS contribution_percentage
FROM Countries
GROUP BY country
ORDER BY total_titles DESC
LIMIT 10;

-- 12. Most Common Genre by Content Type
SELECT nt.type,
       li.listed_in,
       COUNT(*) AS total_titles
FROM netflix_titles nt
JOIN `Listed In` li
ON nt.show_id = li.show_id
GROUP BY nt.type, li.listed_in
ORDER BY nt.type, total_titles DESC;