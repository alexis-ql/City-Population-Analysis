-- What is the average population of mega-cities for each country?

SELECT country, ROUND(AVG(population), 0) AS 'average_population_of_mega_cities'
FROM mega_cities
GROUP BY country
ORDER BY AVG(population) DESC;

/*
Results: DRC (1.49 M), Nigera (1.42 M), Japan (1.39 M),...
*/

-- How many countries are represented on each continent?

SELECT continent, count(country) AS 'number_of_countries'
FROM capital_cities
GROUP BY continent;

/*
Results:
Africa : 58 countries
Asia: 51 countries
Australia: 5 countries
Europe: 52 countries
Oceania: 19 countries
The Americas: 55 countries
*/

-- Comparision of the average mega-city population across continents

SELECT c.continent, ROUND(AVG(m.population), 0) AS 'average_mega_city_population'
FROM mega_cities m
INNER JOIN capital_cities c ON m.country = c.country
GROUP BY c.continent
ORDER BY average_mega_city_population DESC;


/*
Results:
Asia: 10,302,600
Africa: 9,243,583
Europe: 8,940,133
The Americas: 8,590,643
*/

-- What countries have an average mega city population over 10 million.

SELECT country, ROUND(AVG(population), 0) AS 'average_mega_city_population'
FROM mega_cities
GROUP BY country
HAVING AVG(population) > 10000000
ORDER BY average_mega_city_population DESC;

/*
Results: DRC, Nigeria, Japan, Pakistan, China, Indonesia, Thailand, Turkey
*/

-- What continents have an average capital city population over 2 million.

SELECT continent, ROUND(AVG(capital_population), 0) AS 'average_capital_city_population'
FROM capital_cities
GROUP BY continent
HAVING AVG(capital_population) > 2000000
ORDER BY average_capital_city_population DESC;

/*
Results: Asia
*/

-- Which countries have both at least one mega city with  a population greater than 10 million
-- and a capital_city with a population greater than 2 million

SELECT m.country, max(m.population) AS largest_mega_city_population, c.capital_city, c.capital_population
FROM mega_cities m
INNER JOIN capital_cities c ON m.country = c.country
WHERE m.population > 10000000 AND c.capital_population > 2000000
GROUP  BY m.country, c.capital_city, c.capital_population
ORDER BY largest_mega_city_population DESC;

/*
Results: China, DRC, Turkey, Nigeria, Japan, Russia, Brazil, Indonesia, Thailand
*/