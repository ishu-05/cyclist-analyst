CREATE TABLE trips (
    ride_id VARCHAR(50) PRIMARY KEY,
    rideable_type VARCHAR(20),
    started_at TIMESTAMP,
    ended_at TIMESTAMP,
    start_station_name VARCHAR(100),
    start_station_id VARCHAR(50),
    end_station_name VARCHAR(100),
    end_station_id VARCHAR(50),
    start_lat DOUBLE PRECISION,
    start_lng DOUBLE PRECISION,
    end_lat DOUBLE PRECISION,
    end_lng DOUBLE PRECISION,
    member_casual VARCHAR(10),
    ride_length DOUBLE PRECISION,
    day_of_week VARCHAR(10),
    hour_of_day INT,
    month VARCHAR(10),
    season VARCHAR(10)
);

COPY table_name
FROM 'path_to_csv_file.csv'
DELIMITER ','
CSV HEADER;