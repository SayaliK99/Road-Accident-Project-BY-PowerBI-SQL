select * from [Road Accident Data]


--- total casulaties for Dry surface conditions--

select sum(Number_of_Casualties) as CY_Casualties
from [Road Accident Data]
where year(Accident_Date) = '2022' AND Road_Surface_Conditions = 'Dry'


select sum(Distinct Number_of_Casualties) as CY_Casualties
from [Road Accident Data]
where year(Accident_Date) = '2022' 


//**current year fetal casulaties **//
select sum(Number_of_Casualties) as CY_Fatal_Casualties
from [Road Accident Data]
where Accident_Severity = 'Fatal'



//**current year Serious casulaties **//
select sum(Number_of_Casualties) as CY_Fatal_Casualties
from [Road Accident Data]
where year(Accident_Date) = '2022' And Accident_Severity = 'Serious'


//**current year Slight casulaties **//
select sum(Number_of_Casualties) as CY_Fatal_Casualties
from [Road Accident Data]
where year(Accident_Date) = '2022' And Accident_Severity = 'Slight'


//**% of Slight casulaties **//
select Cast(sum(Number_of_Casualties) AS Decimal (10,2))/
(select cast(sum(Number_of_Casualties) As Decimal(10,2)) from [Road Accident Data])
from [Road Accident Data]
where Accident_Severity = 'Slight'


//**% of Serious casulaties **//
select Cast(sum(Number_of_Casualties) AS Decimal (10,2)) * 100 /
(select cast(sum(Number_of_Casualties) As Decimal(10,2)) from [Road Accident Data])
from [Road Accident Data]
where Accident_Severity = 'Serious'


//**% of Fetal casulaties **//
select Cast(sum(Number_of_Casualties) AS Decimal (10,2)) * 100 /
(select cast(sum(Number_of_Casualties) As Decimal(10,2)) from [Road Accident Data])
from [Road Accident Data]
where Accident_Severity = 'Fetal'


select
  case
      when Vehicle_Type IN ('Agricultural vehicles') Then 'Agricultural'
	  when Vehicle_Type IN ('car', 'Taxi/Private hire car') Then 'Cars'
	  when Vehicle_Type IN ('Motorcycle 125cc and under', 'Motorcycle 50cc and under', 'Motorcycle over 125 cc an up to 500 cc', 'Pedal cycle' ) Then 'Bike'
	  when Vehicle_Type IN ('Bus or coach (17or more pass seats)', 'Minibus(8-16 passenger seats)') Then 'Bus'
	  when Vehicle_Type IN ('Goods 7.5 tonnes mgw and over', 'Goods over 3.5t. and under 7.5t','van/ Goods 3.5 tonnes mgw or under') Then 'Van'
	  else 'other'
  End As vehicle_group,
  sum(number_of_Casualties) as CY_Casualties
From [Road Accident Data]
--where year(Accident_Date) = '2022'
group by
   case
	  when Vehicle_Type IN ('Agricultural vehicles') Then 'Agricultural'
	  when Vehicle_Type IN ('car', 'Taxi/Private hire car') Then 'Cars'
	  when Vehicle_Type IN ('Motorcycle 125cc and under', 'Motorcycle 50cc and under', 'Motorcycle over 125 cc an up to 500 cc', 'Pedal cycle' ) Then 'Bike'
	  when Vehicle_Type IN ('Bus or coach (17or more pass seats)', 'Minibus(8-16 passenger seats)') Then 'Bus'
	  when Vehicle_Type IN ('Goods 7.5 tonnes mgw and over', 'Goods over 3.5t. and under 7.5t','van/ Goods 3.5 tonnes mgw or under') Then 'Van'
	  else 'other'
  End

  ---------------------------------------------------------------------------------------------------------------------------------

---current year vs PY Monthly trend
select DATENAME(MONTH, Accident_Date) As Month_name, sum(number_of_casualties) AS PY_Casualties
from [Road Accident Data]
where year(Accident_Date) = '2022'
group by DATENAME(Month, Accident_Date)


------Casulaties by roa type-----

select road_type , sum(number_of_Casualties) As CY_Casulaties From [Road Accident Data]
where year(Accident_Date) = '2022'
group by Road_Type


-----Casualties by urban an rural--
 
select Urban_or_Rural_Area, cast(sum(Number_of_Casualties) as decimal(10,2)) * 100 /
(select cast(sum(Number_of_Casualties) as decimal(10,2))  from [Road Accident Data] where year(Accident_Date) = '2022') As percentage_of_total 
From [Road Accident Data]
where year(Accident_Date) = '2022'
Group by Urban_or_Rural_Area

-----------Casualties by light condition----

select
    case
	   when Light_Conditions In ('daylight') Then  'day'
       when Light_Conditions In ('Darkness- Lighting Unknown', 'Darkness - Light lit', 'Darkness - light unlit', 'Darkness - no lightning') Then  'Night'
	End As Light_Condtion,
	Cast(Cast(sum(Number_of_Casualties)AS Decimal(10,2)) * 100/
	(select cast(sum(number_of_Casualties)As decimal(10,2)) from [Road Accident Data]
	where Year(accident_Date) = '2022') As decimal(10,2)) AS CY_Casulaties_PCT
 from [Road Accident Data]
 where year(accident_Date) = '2022'
 Group by 
 case
    when Light_Conditions In ('daylight') Then  'day'
    when Light_Conditions In ('Darkness- Lighting Unknown', 'Darkness - Light lit', 'Darkness - light unlit', 'Darkness - no lightning') Then  'Night'
	End 

---- Top 10 locations by local authority ----

select top 10 Local_Authority_District , sum(Number_of_Casualties) as Total_Casualties
from [Road Accident Data]
Group by Local_Authority_District
order by Total_Casualties DESC