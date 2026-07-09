SELECT 
rideable_type,
member_casual,
COUNT(*) AS total_rides
FROM trips
GROUP BY rideable_type, member_casual
ORDER BY rideable_type, member_casual;
