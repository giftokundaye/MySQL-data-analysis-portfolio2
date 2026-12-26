-- stolen vehicle analysis 


-- A. What day of the week are vehicles most often and least often stolen ?

select 
	dayname(date_stolen) as day_of_week, 
    count(*) as total_stolen
from 
	stolen_vehicles_staging
group by 
	day_of_week
order by 
	total_stolen desc ;
    
-- B. What type of vehicles are most often and least often stolen ? does this vary by region?

select
	vm.make_type,
	sv.vehicle_type, 
	l.region, 
	count(*) as total_stolen 
from 
	stolen_vehicles_staging as sv 
join make_details_staging as  vm 
	on sv.make_id = vm.make_id
join locations_staging  as l 
	on sv.location_id = l.location_id
group by vm.make_type, sv.vehicle_type, l.region
order by total_stolen desc ;

-- C. What is the average age of the vehicles that are stolen ? does this vary based on the vehicle type ?

select 
	sv.vehicle_type, 
    vm.make_type, 
    avg(2024 - sv.model_year) as average_age
from 
	stolen_vehicles_staging as sv 
join
	make_details_staging as vm
    on sv.make_id = vm.make_id
group by 
	sv.vehicle_type, vm.make_type
order by
	average_age desc ; 
    
-- D. Which regions have the most and least number of stolen vehicles ? what are the characteristics of the regions ?

select 
	l.region, 
    max(l.population) as population, 
    max(l.density) as density,
    count(sv.vehicle_id) as total_stolen
from 
	stolen_vehicles_staging as sv 
join 
	locations_staging as l 
    on sv.location_id = l.location_id
group by 
	l.region
order by
	total_stolen desc ;
    
-- Total number of stolen vehicles

SELECT COUNT(*) AS total_stolen_vehicles
FROM stolen_vehicles_staging;

-- Stolen vehicles by year

SELECT 
    YEAR(date_stolen) AS year,
    COUNT(*) AS vehicles_stolen
FROM stolen_vehicles_staging
GROUP BY YEAR(date_stolen)
ORDER BY year;

-- Stolen vehicles by month (across all years)

SELECT 
    MONTH(date_stolen) AS month_num,
    MONTHNAME(date_stolen) AS month_name,
    COUNT(*) AS vehicles_stolen
FROM stolen_vehicles_staging
GROUP BY month_num, month_name
ORDER BY month_num;

-- Top regions by number of stolen vehicles

SELECT 
    l.region,
    l.country,
    COUNT(sv.vehicle_id) AS stolen_count
FROM stolen_vehicles_staging sv
JOIN locations_staging l ON sv.location_id = l.location_id
GROUP BY l.region, l.country
ORDER BY stolen_count DESC;

-- Theft rate relative to population (thefts per 100,000 people)

SELECT 
    l.region,
    l.country,
    l.population,
    COUNT(sv.vehicle_id) AS stolen_count,
    ROUND(COUNT(sv.vehicle_id) * 100000.0 / l.population, 2) AS thefts_per_100k
FROM stolen_vehicles_staging sv
JOIN locations_staging l ON sv.location_id = l.location_id
GROUP BY l.location_id, l.region, l.country, l.population
ORDER BY thefts_per_100k DESC;

-- Thefts by density category (you can adjust the thresholds)

SELECT 
    CASE 
        WHEN l.density < 50 THEN 'Low density'
        WHEN l.density BETWEEN 50 AND 200 THEN 'Medium density'
        ELSE 'High density'
    END AS density_category,
    COUNT(sv.vehicle_id) AS stolen_count
FROM stolen_vehicles_staging sv
JOIN locations_staging l ON sv.location_id = l.location_id
GROUP BY density_category
ORDER BY stolen_count DESC;

-- Most stolen vehicle makes

SELECT 
    md.make_name,
    md.make_type,
    COUNT(sv.vehicle_id) AS stolen_count
FROM stolen_vehicles_staging sv
JOIN make_details_staging md ON sv.make_id = md.make_id
GROUP BY md.make_id, md.make_name, md.make_type
ORDER BY stolen_count DESC;

-- Stolen vehicles by make_type (e.g. car, motorcycle, truck, etc.)

SELECT 
    md.make_type,
    COUNT(sv.vehicle_id) AS stolen_count
FROM stolen_vehicles_staging sv
JOIN make_details_staging md ON sv.make_id = md.make_id
GROUP BY md.make_type
ORDER BY stolen_count DESC;

-- Top makes within each make_type

SELECT 
    md.make_type,
    md.make_name,
    COUNT(sv.vehicle_id) AS stolen_count
FROM stolen_vehicles_staging sv
JOIN make_details_staging md ON sv.make_id = md.make_id
GROUP BY md.make_type, md.make_name
ORDER BY md.make_type, stolen_count DESC ;

-- Most common vehicle types stolen

SELECT 
    vehicle_type,
    COUNT(*) AS stolen_count
FROM stolen_vehicles_staging
GROUP BY vehicle_type
ORDER BY stolen_count DESC ;

-- Most common colours of stolen vehicles

SELECT 
    color,
    COUNT(*) AS stolen_count
FROM stolen_vehicles_staging
GROUP BY color
ORDER BY stolen_count DESC ;
 
 -- Stolen vehicles by model year (age profile)
 
SELECT 
    model_year,
    COUNT(*) AS stolen_count
FROM stolen_vehicles_staging
GROUP BY model_year
ORDER BY model_year DESC ;

-- Average / min / max model year of stolen vehicles

SELECT 
    ROUND(AVG(model_year), 1) AS avg_model_year,
    MIN(model_year) AS oldest_model_year,
    MAX(model_year) AS newest_model_year
FROM stolen_vehicles_staging ;

-- Top make + region combinations

SELECT 
    l.region,
    md.make_name,
    COUNT(sv.vehicle_id) AS stolen_count
FROM stolen_vehicles_staging sv
JOIN locations_staging l ON sv.location_id = l.location_id
JOIN make_details_staging md ON sv.make_id = md.make_id
GROUP BY l.region, md.make_name
ORDER BY stolen_count DESC
LIMIT 20;

-- Colour preference by region

SELECT 
    l.region,
    sv.color,
    COUNT(*) AS stolen_count
FROM stolen_vehicles_staging sv
JOIN locations_staging l ON sv.location_id = l.location_id
GROUP BY l.region, sv.color
ORDER BY l.region, stolen_count DESC ;













