-- Object types :

--The object type City :
CREATE OR REPLACE TYPE City_T AS OBJECT(
    City_id         NUMBER(10),
    City_name       VARCHAR2(100)
);
/

--The phone collection :
CREATE OR REPLACE TYPE Phonelist_T AS VARRAY(5) OF VARCHAR2(15);
/

--The object type Agency :
CREATE OR REPLACE TYPE Agency_T AS OBJECT(
    A_code              VARCHAR2(20),
    A_name              VARCHAR2(100),
    A_address           VARCHAR2(250),
    A_managerName       VARCHAR2(100),
    City                REF City_T,
    AgencyPhone         Phonelist_T
);
/

-- The parent object type Vehicle :
CREATE OR REPLACE TYPE Vehicle_T AS OBJECT (
    V_id       VARCHAR2(20),
    V_brand    VARCHAR2(20),
    V_model    VARCHAR2(20),
    V_year     NUMBER(4),
    V_colour   VARCHAR2(20),
    V_mileage  NUMBER(9),
    Agency     REF Agency_T
)
NOT FINAL
NOT INSTANTIABLE;
/

-- The child object type Passenger_Car :
CREATE OR REPLACE TYPE Passenger_Car_T UNDER Vehicle_T (
    Seats       NUMBER(2),
    Fuel_Type   VARCHAR2(10),
    Gearbox     VARCHAR2(10)
);
/

-- The child object type Utility_Vehicles :
CREATE OR REPLACE TYPE Utility_Vehicles_T UNDER Vehicle_T (
     Payload        NUMBER(12,2),
     Loading_Vol    NUMBER(12,2)
);
/

-- The parent object type Client :
CREATE OR REPLACE TYPE Client_T AS OBJECT (
    C_id           NUMBER(10),
    C_address      VARCHAR2(250),
    C_Email        VARCHAR2(250),
    ClientPhone Phonelist_T
)
NOT FINAL
NOT INSTANTIABLE;
/

--The child object type Individual :
CREATE OR REPLACE TYPE Individual_T UNDER Client_T (
    Last_Name      VARCHAR2(20),
    First_Name     VARCHAR2(20),
    Birth_Date     DATE,
    Licence_Nb     VARCHAR2(20),
    Licence_Date   DATE
);
/

--The child object type Company :
CREATE OR REPLACE TYPE Company_T UNDER Client_T (
    Company_Name        VARCHAR2(30),
    Tax_Nb              VARCHAR2(20),
    Contact_Person      VARCHAR2(20)
);
/



--The object type Rental :
CREATE OR REPLACE TYPE Rental_T AS OBJECT(
    R_id                NUMBER(10),
    Client              REF Client_T,
    Vehicle             REF Vehicle_T,
    Pickup_Agency       REF Agency_T,
    Return_Agency       REF Agency_T,
    Start_date          DATE,
    Planned_end_date    DATE,
    Return_date         DATE,
    Mileage_dep         NUMBER(9),
    Mileage_ret         NUMBER(9),
    Amount              NUMBER(9,2),
    
    MEMBER FUNCTION isReturned RETURN NUMBER
);
/

CREATE OR REPLACE TYPE BODY Rental_T AS

    MEMBER FUNCTION isReturned RETURN NUMBER IS
    BEGIN
        IF SELF.Return_date IS NOT NULL THEN
            RETURN 1;
        ELSE
            RETURN 0;
        END IF;
    END isReturned;

END;
/
--The object type Payment :
CREATE OR REPLACE TYPE Payment_T AS OBJECT(
  P_id          NUMBER(10),
  Rental        REF Rental_T,
  P_Date        DATE,
  Amount        NUMBER(9,2),
  P_mode        VARCHAR2(10)
);
/

--The object type Maintenance :
CREATE OR REPLACE TYPE Maintenance_T AS OBJECT (
    M_id                NUMBER(10),
    Vehicle             REF Vehicle_T,
    M_startdate         DATE,
    M_enddate           DATE,
    M_type              VARCHAR2(50),
    M_desc              VARCHAR2(500),
    M_cost              NUMBER(9,2)
);
/

--The object type DailyRateHistory :
CREATE OR REPLACE TYPE DailyRateHistory_T AS OBJECT (
    Rate_id            NUMBER(10),
    Vehicle            REF Vehicle_T,
    Daily_rate         NUMBER(12,2),
    Start_date         DATE,
    End_date           DATE
);
/


