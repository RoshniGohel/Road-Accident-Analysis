
select * from accident;
select * from vehicle;


#1 how many accidents occured in Rural vs Urban area?
select area,count(accidentindex) as total_accident from accident group by area order by total_accident;

#2Day Name wise accident count
#temprory change u can use this---dayname(STR_TO_DATE("COLUMN NAME",FORMAT)-------
select dayname(`Date`) as `Day`,count(accidentindex) as total_Accident from accident
group by `day` order by total_Accident desc;

#3 average age of vehicle invovled in accident based on their type
select VehicleType, count(AccidentIndex),avg(AgeVehicle)  from vehicle 
group by VehicleType;

	#--------with remove null values-----------
	select VehicleType, count(AccidentIndex),round(avg(AgeVehicle)) as AvgAve  from vehicle 
	group by VehicleType having AvgAve is not null order by AvgAve desc;

#------------------------M.I.M.P------------------------
#4 can we identify any trend in accidents based on the age of vehicle involved?
select AgeGroup, count(AccidentIndex) TotalAccident,round(avg(AgeVehicle)) AvgAge from 
(select agevehicle,accidentindex,
case 
	when agevehicle between 0 and 3 then "New"
	when agevehicle between 4 and 6 then "Regular"
	when agevehicle between 7 and 9 then "Old"
	else "VeryOld"		
end as AgeGroup from vehicle) as abc
group by AgeGroup order by TotalAccident desc;

#5 what is the percentage trend of each weather condition towards accident.
select distinct weatherconditions,
round((count(AccidentIndex)*100/(select count(AccidentIndex) from accident))) PercentageAccident  
from accident group by weatherconditions having weatherconditions not in ("Unknown","other")
order by PercentageAccident desc;

#6 Do accident often involve impact on the left-hand side of vehical?
select lefthand,count(AccidentIndex),
(count(AccidentIndex)*100/(select count(AccidentIndex) from vehicle)) Percentage
from vehicle group by LeftHand ;

#7 are there any relationship between jourey porposes and the severity of accident?
select v.journeypurpose,count(a.severity) Total,
case 
	when count(a.severity) between 0 and 100 then "Low Severity"
	when count(a.severity) between 101 and 1000 then "Medium Severity"
	when count(a.severity) between 1001 and 5000 then "High Severity"
	else "Very High Severity" 
end as SeverityType
from vehicle v inner join accident a on v.AccidentIndex = a.AccidentIndex 
group by v.JourneyPurpose having v.JourneyPurpose not in ("Not known","Other") 
order by Total desc limit 5 ; 
 
#8 calculate the average age of vehical involved in accidents, considering Day light and point of impact.
select a.LightConditions , v.pointimpact, avg(v.agevehicle) as AvgVehicleYear from accident a 
join vehicle v on a.AccidentIndex = v.AccidentIndex 
group by a.LightConditions, v.pointimpact
order by AvgVehicleYear desc;

/*Question 9: Calculate the percentage distribution of accident severity.*/
SELECT Severity, COUNT(*) AS TotalAccidents,
       ROUND((COUNT(*) / (SELECT COUNT(*) FROM accident)) * 100, 2) AS Percentage
FROM accident
GROUP BY Severity;

/*Question 10: List the top 3 vehicle types involved in accidents with the highest average age.*/
SELECT VehicleType, ROUND(AVG(AgeVehicle), 2) AS AverageAge FROM vehicle
GROUP BY VehicleType ORDER BY AverageAge DESC
LIMIT 3;

/*Question 11: Find the average age of vehicles for each propulsion type.*/
SELECT Propulsion, ROUND(AVG(AgeVehicle)) AS AverageAge
FROM vehicle GROUP BY Propulsion
having Averageage is not null;

/*Question 12: Calculate the percentage of accidents that occurred in daylight and darkness..*/
SELECT LightConditions, COUNT(*) AS TotalAccidents,
       ROUND((COUNT(*) / (SELECT COUNT(*) FROM accident)) * 100, 2) AS Percentage
FROM accident
GROUP BY LightConditions;

/*Question 13: Count the number of accidents for each road condition.*/
SELECT RoadConditions, COUNT(*) AS TotalAccidents
FROM accident GROUP BY RoadConditions;


/*Question 14: */
SELECT VehicleType, ROUND(AVG(SpeedLimit), 2) AS AverageSpeedLimit FROM accident A
JOIN vehicle V ON A.AccidentIndex = V.AccidentIndex
GROUP BY VehicleType ORDER BY AverageSpeedLimit DESC
LIMIT 3;

/*Question 15: Find the average age of vehicles for each area where accidents occurred.*/
SELECT Area, ROUND(AVG(AgeVehicle), 2) AS AverageAge
FROM accident A
JOIN vehicle V ON A.AccidentIndex = V.AccidentIndex
GROUP BY Area;

/*Question 16: Find the average age of vehicles for each weather condition
 where the average speed limit is higher than the overall average speed limit*/

SELECT roadconditions, ROUND(AVG(SpeedLimit), 2) AS AverageSpeedLimit
FROM accident
GROUP BY roadconditions
HAVING AverageSpeedLimit > (SELECT AVG(SpeedLimit) FROM accident);


/*Question 17:Calculate the percentage distribution of accidents 
 * for each road condition in areas with a speed limit above 50.*/
SELECT A.RoadConditions, COUNT(*) AS TotalAccidents,
       ROUND((COUNT(*) / (SELECT COUNT(*) FROM accident WHERE Area = A.Area AND SpeedLimit > 50)) * 100, 2) AS Percentage
FROM accident A
WHERE A.SpeedLimit > 50
GROUP BY A.RoadConditions, A.Area;

/*Question 18:Count the number of accidents where the weather 
 * condition contains the word 'wind'.*/

SELECT weatherconditions,COUNT(*) AS TotalAccidents
FROM accident
group by weatherconditions
having WeatherConditions REGEXP 'wind';


