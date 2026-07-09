SELECT 
    member_casual,
    COUNT(*) AS total_rides,
    ROUND(AVG(ride_length)::numeric, 2) AS avg_ride_length,
    ROUND(MIN(ride_length)::numeric, 2) AS min_ride_length,
    ROUND(MAX(ride_length)::numeric, 2) AS max_ride_length
FROM trips
GROUP BY member_casual;