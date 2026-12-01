-- 6-queries
-- 1- Navigation through a reference (REF) 
--here we search infromations about the picked vehicules from Rental agency 01
SELECT r.R_id,
       r.Vehicle.V_brand        AS brand,
       r.Vehicle.V_model        AS model,
       r.Pickup_Agency.A_name   AS pickup_agency,
       r.Return_Agency.A_name   AS return_agency,
       r.Start_date
FROM   Rental_Table r
WHERE  r.Pickup_Agency.A_code = 'A001'
ORDER  BY r.R_id;

-- 2-1 Query on the collection (VARRAY, with TABLE)
-- here we search for the phone numbers of all the agencies :
SELECT a.A_code, a.A_name, t.COLUMN_VALUE AS phone_number
FROM   Agency_Table a, TABLE(a.AgencyPhone) t
ORDER  BY a.A_code, t.COLUMN_VALUE;

-- 2-2 number of phone numbers per agency 
SELECT a.A_code, COUNT(*) AS nb_phones
FROM   Agency_Table a, TABLE(a.AgencyPhone) t
GROUP  BY a.A_code
HAVING COUNT(*) >= 1;

-- 3- Query that calls a method
-- here we look for the rentals that not ends yet 
SELECT r.R_id, r.Start_date, r.Planned_end_date
FROM   Rental_Table r
WHERE  r.isReturned() = 0
ORDER  BY r.R_id;

-- 4-1 here we look for the passenger cars with at least 5 seats, with their fuel
SELECT v.V_id, v.V_brand, v.V_model,
       TREAT(VALUE(v) AS Passenger_Car_T).Seats     AS seats,
       TREAT(VALUE(v) AS Passenger_Car_T).Fuel_Type AS fuel
FROM   Vehicle_Table v
WHERE  VALUE(v) IS OF (Passenger_Car_T)
  AND  TREAT(VALUE(v) AS Passenger_Car_T).Seats >= 5
ORDER  BY v.V_id;

-- 4-2 here we look for the utility vehicles whose payload is above 2300 kg.
SELECT v.V_id, v.V_brand, v.V_model,
       TREAT(VALUE(v) AS Utility_Vehicles_T).Payload     AS payload_kg,
       TREAT(VALUE(v) AS Utility_Vehicles_T).Loading_Vol AS volume_m3
FROM   Vehicle_Table v
WHERE  VALUE(v) IS OF (Utility_Vehicles_T)
  AND  TREAT(VALUE(v) AS Utility_Vehicles_T).Payload > 2300
ORDER  BY v.V_id;
