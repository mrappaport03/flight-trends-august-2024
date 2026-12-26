# 1) Find maximal departure delay in minutes for each airline. 
# Sort results from smallest to largest maximum delay.
# Output airline names and values of the delay

SELECT b.Name AS airline, MAX(DepDelayMinutes) AS max_delay
FROM al_perf AS a
LEFT JOIN L_AIRLINE_ID AS b
	ON a.DOT_ID_Reporting_Airline = b.ID
GROUP BY a.DOT_ID_Reporting_Airline
ORDER BY max_delay ASC;
# 15 rows returned

# 2.
# Find maximal early departures in minutes for each airline. 
# Sort results from largest to smallest. Output airline names.
SELECT b.Name AS airline, MIN(DepDelay) as early_dept
FROM al_perf AS a
LEFT JOIN L_AIRLINE_ID AS b
	ON a.DOT_ID_Reporting_Airline = b.ID
WHERE a.DepDelay < 0
GROUP BY a.DOT_ID_Reporting_Airline
ORDER BY MIN(DepDelay) ASC;
# 15 rows returned

# 3.
# Rank days of the week by the number of flights performed by all 
# airlines on that day (1 is the busiest).
# Output the day of the week names, number of flights and 
# ranks in the rank increasing order.
SELECT b.Day AS day, 
	COUNT(*) AS num_flights,
    RANK() OVER (ORDER BY COUNT(*) DESC) AS rank_value
FROM al_perf AS a
JOIN L_WEEKDAYS AS b
	ON a.DayOfWeek = b.Code
WHERE a.Cancelled = 0
GROUP BY b.Day
ORDER BY rank_value ASC;
# 7 rows returned

# 4.
# Find the airport that has the highest average departure delay among 
# all airports. Consider 0 minutes delay for flights that departed early. 
# Output one line of results: the airport name, code, and average delay.
WITH avg_delay AS (
    SELECT b.name AS name, a.Origin AS code, AVG(DepDelayMinutes) AS avg_delay
	FROM al_perf AS a
	LEFT JOIN L_AIRPORT_ID AS b
		ON a.OriginAirportID = b.ID
	GROUP BY a.OriginAirportID, b.Name, a.Origin
)
SELECT name, code, ROUND(avg_delay, 2) AS avg_delay
FROM avg_delay
WHERE avg_delay = (
	SELECT MAX(avg_delay)
    FROM avg_delay
);
# 1 row returned

# 5.
# For each airline find an airport where it has the highest average 
# departure delay. 
# Output an airline name, a name of the airport that has the highest average 
# delay, and the value of that average delay.
WITH avg_delay_2 AS (
    SELECT c.name AS airline_name, b.name AS airport_name, ROUND(AVG(DepDelayMinutes), 2) AS avg_delay
	FROM al_perf AS a
	LEFT JOIN L_AIRPORT_ID AS b
		ON a.OriginAirportID = b.ID
	LEFT JOIN L_AIRLINE_ID as c
		ON a.DOT_ID_Reporting_Airline = c.ID
	GROUP BY c.ID, b.ID
)
SELECT airline_name, airport_name, ROUND(avg_delay, 2) AS avg_delay
FROM avg_delay_2 AS d
WHERE d.avg_delay = (
	SELECT MAX(e.avg_delay)
    FROM avg_delay_2 AS e
    WHERE e.airline_name = d.airline_name
);
# 15 rows returned

# 6a.
# Check if your dataset has any canceled flights.
SELECT COUNT(Cancelled)
FROM al_perf
WHERE Cancelled = 1;
# 1 row returned

# 6b. 
# If it does, what was the most frequent reason for each departure airport? 
# Output airport name, the most frequent reason, and the number of cancelations 
# for that reason.
WITH cancel_reason AS (
	SELECT b.Name AS airport_name, f.Reason AS reason, Count(*) AS num_cancelations
	FROM al_perf AS a
	LEFT JOIN L_CANCELATION AS f
		ON a.CancellationCode = f.Code
	LEFT JOIN L_AIRPORT_ID AS b
		ON a.OriginAirportID = b.ID
	WHERE Cancelled = 1
    GROUP BY a.OriginAirportID, b.Name, f.Reason
)
SELECT *
FROM cancel_reason AS g
WHERE g.num_cancelations = (
	SELECT MAX(h.num_cancelations)
    FROM cancel_reason AS h
    WHERE h.airport_name = g.airport_name
)
ORDER BY airport_name;
# 263 rows returned

# 7.
# Build a report that for each day output average number of flights
# considering the current and the previous two days.
WITH avg_flight AS (
	SELECT FlightDate, COUNT(*) AS num_flights
	FROM al_perf
	GROUP BY FlightDate
)
SELECT FlightDate, ROUND(AVG(num_flights) OVER (
    ORDER BY FlightDate
    ROWS BETWEEN 2 PRECEDING AND 0 PRECEDING
), 2) AS rolling_avg
FROM avg_flight;
# 31 rows returned
