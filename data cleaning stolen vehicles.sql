select * 
from locations ;

select * 
from make_details ;

select * 
from stolen_vehicles ;

-- data cleaning 
-- create duplicate tables to work on 

CREATE TABLE `locations_staging` (
  `location_id` int NOT NULL,
  `region` varchar(45) DEFAULT NULL,
  `country` varchar(45) DEFAULT NULL,
  `population` int DEFAULT NULL,
  `density` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`location_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

insert into locations_staging
select *
from locations ;

select *
from locations_staging ;

CREATE TABLE `make_details_staging` (
  `make_id` int NOT NULL,
  `make_name` varchar(45) DEFAULT NULL,
  `make_type` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`make_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

insert into make_details_staging
select * 
from make_details ;

select * 
from make_details_staging ;

CREATE TABLE `stolen_vehicles_staging` (
  `vehicle_id` int NOT NULL,
  `vehicle_type` varchar(45) DEFAULT NULL,
  `make_id` int DEFAULT NULL,
  `model_year` int DEFAULT NULL,
  `vehicle_desc` varchar(45) DEFAULT NULL,
  `color` varchar(45) DEFAULT NULL,
  `date_stolen` date DEFAULT NULL,
  `location_id` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`vehicle_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

insert into stolen_vehicles_staging
select * 
from stolen_vehicles ;

select * 
from stolen_vehicles_staging ;

-- standardize the data 

select * 
from make_details_staging ;

select *
from make_details_staging 
where make_name like 'land%' ;

select * 
from stolen_vehicles_staging 
where make_id = 569 ;

update stolen_vehicles_staging
set make_id = 568
where make_id = 569 ;

delete
from make_details_staging
where make_id = 569 ;

select *
from make_details_staging 
where make_name like 'land%' ;

select * 
from make_details_staging ;

update stolen_vehicles_staging
set make_id = 570
where make_id = 620 ; 

delete
from make_details_staging
where make_id = 620 ;

select * 
from make_details_staging ;

-- null values 

select * 
from stolen_vehicles_staging
where make_id is null 
and model_year is null ;

delete 
from stolen_vehicles_staging
where make_id is null 
and model_year is null ;

select * 
from make_details_staging ;

select * 
from locations_staging
where region is null 
and country is null ;

select * 
from make_details_staging 
where make_name is null 
and make_type is null ;

select * 
from stolen_vehicles_staging ;

select *
from stolen_vehicles_staging
where vehicle_type is null ; 

select * 
from stolen_vehicles_staging
where make_id = 505 ;


UPDATE  stolen_vehicles_staging
SET vehicle_type = 'Roadbike'
where vehicle_id = 4528 ;

select * 
from stolen_vehicles_staging
where make_id = 507 ;

UPDATE  stolen_vehicles_staging
SET vehicle_type = 'Stationwagon'
where vehicle_id = 4529 ;

select * 
from stolen_vehicles_staging
where make_id = 512 ;

UPDATE  stolen_vehicles_staging
SET vehicle_type = 'Saloon'
where vehicle_id = 4530 ;

select * 
from stolen_vehicles_staging
where make_id = 550 ;

UPDATE  stolen_vehicles_staging
SET vehicle_type = 'Roadbike'
where vehicle_id = 4531 ;

select * 
from stolen_vehicles_staging
where make_id = 550 ;

UPDATE  stolen_vehicles_staging
SET vehicle_type = 'All Terrain Vehicle'
where vehicle_id = 4536 ;

select * 
from stolen_vehicles_staging
where make_id = 550 ;

UPDATE  stolen_vehicles_staging
SET vehicle_type = 'Roadbike'
where vehicle_id = 4538 ;

select * 
from stolen_vehicles_staging
where make_id = 589 ;

UPDATE  stolen_vehicles_staging
SET vehicle_type = 'Moped'
where vehicle_id = 4532 ;

select * 
from stolen_vehicles_staging
where make_id = 611 ;

UPDATE  stolen_vehicles_staging
SET vehicle_type = 'Hatchback'
where vehicle_id = 4533 ;

select * 
from stolen_vehicles_staging
where make_id = 611 ;

UPDATE  stolen_vehicles_staging
SET vehicle_type = 'Stationwagon'
where vehicle_id = 4534 ;

select * 
from stolen_vehicles_staging
where make_id = 611 ;

UPDATE  stolen_vehicles_staging
SET vehicle_type = 'Roadbike'
where vehicle_id = 4537 ;

select * 
from stolen_vehicles_staging
where make_id = 520 ;

UPDATE  stolen_vehicles_staging
SET vehicle_type = 'Excavator'
where vehicle_id = 4535 ;

-- final check on all table 

select * 
from locations_staging ;

select * 
from make_details_staging ; 

select * 
from stolen_vehicles_staging ;
















