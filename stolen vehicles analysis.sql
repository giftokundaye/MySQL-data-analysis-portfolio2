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
    
    












