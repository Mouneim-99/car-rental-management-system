-- Object Tables : 

--The city object table :
CREATE TABLE City_Table OF City_T (
    City_id PRIMARY KEY,
    City_name NOT NULL
);
/
--The agency object table :
CREATE TABLE Agency_Table OF Agency_T (
    A_code PRIMARY KEY,
    City   NOT NULL,
    SCOPE FOR (City) IS City_Table
);
/
--The Vehicle object table : 
CREATE TABLE Vehicle_Table OF Vehicle_T (
    V_id    PRIMARY KEY,
    SCOPE FOR (Agency) IS Agency_Table, 
    Agency  NOT NULL 
);
/
--The Client object table :
CREATE TABLE Client_Table OF Client_T (
    C_id        PRIMARY KEY,
    C_address   NOT NULL,
    C_Email     NOT NULL  UNIQUE
);
/
--The Rental object table : 
CREATE TABLE Rental_Table OF Rental_T (
    R_id                PRIMARY KEY,
    Start_date          NOT NULL,
    Planned_end_date    NOT NULL,
    Mileage_dep         NOT NULL,

    Client              NOT NULL,
    SCOPE FOR (Client) IS Client_Table,

    Vehicle NOT NULL,
    SCOPE FOR (Vehicle) IS Vehicle_Table,

    Pickup_Agency NOT NULL,
    SCOPE FOR (Pickup_Agency) IS Agency_Table,

    Return_Agency NOT NULL,
    SCOPE FOR (Return_Agency) IS Agency_Table,

    CHECK (Planned_end_date >= Start_date),
    CHECK (Return_date IS NULL OR Return_date >= Start_date),
    CHECK (Mileage_ret IS NULL OR Mileage_ret >= Mileage_dep),
    CHECK (Amount >= 0)
);
/
--The Payment object table :
CREATE TABLE Payment_Table OF Payment_T (
    P_id              PRIMARY KEY,
    P_Date            NOT NULL,
    Amount            NOT NULL,
    P_mode            NOT NULL,
    
    Rental            NOT NULL,
    SCOPE FOR (Rental) IS Rental_Table,
    
    --Check constraints :
            CHECK (P_mode IN ('CASH','TRANSFER','CARD')),
            CHECK (Amount >=0)
);
/
--The Maintenance object table :
CREATE TABLE Maintenance_Table OF Maintenance_T(
    M_id                PRIMARY KEY,  
    M_startdate         NOT NULL,
    M_cost              NOT NULL,
    M_enddate           NOT NULL,
    
    Vehicle             NOT NULL,
    SCOPE FOR (Vehicle) IS Vehicle_Table,
        
    --Check constraints :
        CHECK(M_cost >=0),
        CHECK (M_enddate >= M_startdate)
);
/
--The DailyRateHistory_T object table :
CREATE TABLE DailyRateHistory_Table OF DailyRateHistory_T(
    Rate_id         PRIMARY KEY ,
    Vehicle         NOT NULL ,
    Daily_rate      NOT NULL ,
    Start_date      NOT NULL ,
    
    SCOPE FOR (Vehicle) IS Vehicle_Table,
    
    --Check Constraints :
        CHECK (Daily_rate >= 0),
        CHECK (End_date IS NULL OR Start_date < End_date)
);
/

