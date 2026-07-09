SELECT 
hour_of_day,
member_casual,
COUNT(*) AS total_rides
FROM trips
GROUP BY hour_of_day, member_casual
ORDER BY hour_of_day,member_casual;
