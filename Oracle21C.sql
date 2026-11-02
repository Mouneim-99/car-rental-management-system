--Data Definition, this script creates the tables with their declarative constraints : 

--City table :

CREATE TABLE City(
    City_id       NUMBER(10)
            CONSTRAINT pk_city PRIMARY KEY,
    City_name     VARCHAR2(100) 
            CONSTRAINT  nn_city_name NOT NULL
);

--Agency table : 

CREATE TABLE Agency(
    A_code        VARCHAR2(20)
        CONSTRAINT pk_agency PRIMARY KEY,
    A_name        VARCHAR2(100),
    A_address     VARCHAR2(250),
    A_managerName VARCHAR2(100),
    City_id       NUMBER(10)
        CONSTRAINT  nn_agency_city_id NOT NULL
        CONSTRAINT fk_agency_city REFERENCES City(City_id)
);

--AgencyPhone table : 

CREATE TABLE AgencyPhone(
    A_phoneId     NUMBER(10)
        CONSTRAINT pk_agencyphone PRIMARY KEY,
    A_number         VARCHAR2(15)
        CONSTRAINT nn_agencyphone_number NOT NULL,
    A_code         VARCHAR2(20)
        CONSTRAINT nn_agencyphone_agency NOT NULL
        CONSTRAINT fk_agencyphone_agency REFERENCES Agency(A_code)
);

--Vehicle table :
CREATE TABLE Vehicle(
    V_id          VARCHAR2(20)
        CONSTRAINT pk_vehicle PRIMARY KEY,
    V_brand       VARCHAR2(20),
    V_model       VARCHAR2(20),
    V_year        NUMBER(4),
    V_colour      VARCHAR2(20),
    V_mileage     NUMBER(9),
    V_dailyRate   NUMBER(12,2),
    A_code        VARCHAR2(20)
        CONSTRAINT fk_vehicle_agency REFERENCES Agency(A_code)
        CONSTRAINT nn_vehicle_agency NOT NULL
);

--Passenger_Car table :
CREATE TABLE Passenger_Car(
    V_id         VARCHAR2(20)
        CONSTRAINT pk_passenger_car PRIMARY KEY
        CONSTRAINT fk_passenger_car_vehicle REFERENCES Vehicle(V_id),
    Seats NUMBER(2)
        CONSTRAINT nn_passenger_car_seats NOT NULL,
    Fuel_Type    VARCHAR2(10)
        CONSTRAINT nn_passenger_car_fuel NOT NULL,
    Gearbox      VARCHAR2(10)
        CONSTRAINT nn_passenger_car_gearbox NOT NULL,

    --Check Constraints :   
        CONSTRAINT ck_passenger_car_seats
            CHECK (Seats > 0),
        CONSTRAINT ck_passenger_car_fuel 
            CHECK (Fuel_Type IN ('DIESEL', 'PETROL', 'ELECTRIC', 'HYBRID')),
        CONSTRAINT ck_passenger_car_gearbox 
            CHECK (Gearbox IN ('MANUAL', 'AUTOMATIC'))
);

--Utility_Vehicles table :
CREATE TABLE Utility_Vehicles(
    V_id            VARCHAR2(20)
        CONSTRAINT pk_utility_vehicles PRIMARY KEY
        CONSTRAINT fk_utility_vehicles_vehicle REFERENCES Vehicle(V_id),
    Payload         NUMBER(12,2)
        CONSTRAINT nn_utility_vehicles_payload NOT NULL,
    Loading_Vol     NUMBER(12,2)
        CONSTRAINT nn_utility_vehicles_loading_vol NOT NULL,
        
 -- Check constraints
        CONSTRAINT ck_utility_vehicles_payload
            CHECK (Payload > 0),
    
        CONSTRAINT ck_utility_vehicles_loading_vol
            CHECK (Loading_Vol > 0)
);

--Client table :
CREATE TABLE Client(
    C_id        NUMBER(10)
            CONSTRAINT pk_client PRIMARY KEY,
    C_address   VARCHAR2(250)
            CONSTRAINT nn_c_address NOT NULL,
    C_Email     VARCHAR2(250)
            CONSTRAINT nn_c_email NOT NULL
            CONSTRAINT uq_c_email UNIQUE
);

--ClientPhone table : 
CREATE TABLE ClientPhone(
    C_phoneId       NUMBER(10)
        CONSTRAINT pk_clientphone PRIMARY KEY,
    C_number          VARCHAR2(20)
        CONSTRAINT nn_clientphone_number NOT NULL,
    C_id            NUMBER(10)
        CONSTRAINT nn_clientphone_client NOT NULL
        CONSTRAINT fk_clientphone_client REFERENCES Client(C_id)
);

--Individual table :
CREATE TABLE Individual(
    C_id            NUMBER(10)
        CONSTRAINT pk_individual PRIMARY KEY
        CONSTRAINT fk_individual_client REFERENCES Client(C_id),
    Last_Name       VARCHAR2(20)
        CONSTRAINT nn_individual_last_name NOT NULL,
    First_Name      VARCHAR2(20)
        CONSTRAINT nn_individual_first_name NOT NULL,
    Birth_Date      DATE
        CONSTRAINT nn_individual_birth_date NOT NULL,
    Licence_Nb      VARCHAR2(20)
        CONSTRAINT nn_individual_licence_nb NOT NULL
        CONSTRAINT uq_individual_licence_nb UNIQUE,
    Licence_Date    DATE
        CONSTRAINT nn_individual_licence_date NOT NULL
);

--Company table :
CREATE TABLE Company(
    C_id                NUMBER(10)
        CONSTRAINT pk_company PRIMARY KEY
        CONSTRAINT fk_company_client REFERENCES Client(C_id),
    Company_Name        VARCHAR2(30)
        CONSTRAINT nn_company_name NOT NULL,
    Tax_Nb              VARCHAR2(20)
        CONSTRAINT nn_company_tax_nb NOT NULL
        CONSTRAINT uq_company_tax_nb UNIQUE,
    Contact_Person      VARCHAR2(20)
        CONSTRAINT nn_company_contact_person NOT NULL
);

--Rental table :
CREATE TABLE Rental(
    R_id                NUMBER(10)
        CONSTRAINT pk_Rental PRIMARY KEY,
    Start_date          DATE
        CONSTRAINT nn_rental_start_date NOT NULL,
    Planned_end_date    DATE
        CONSTRAINT nn_rental_end_date NOT NULL,
    Return_date         DATE,
    Mileage_dep         NUMBER(9)
        CONSTRAINT nn_rental_mileage_dep NOT NULL,
    Mileage_ret         NUMBER(9),
    Amount              NUMBER(9,2) DEFAULT 0,
    C_id                NUMBER(10)
        CONSTRAINT nn_rental_client NOT NULL
        CONSTRAINT fk_rental_client REFERENCES Client(C_id),
    V_id                VARCHAR2(20)
        CONSTRAINT nn_rental_vehicle NOT NULL
        CONSTRAINT fk_rental_vehicle REFERENCES Vehicle(V_id),
    Pickup_A_code       VARCHAR2(20)
        CONSTRAINT nn_rental_agency_pickup NOT NULL
        CONSTRAINT fk_rental_agency_pickup REFERENCES Agency(A_code),
    Return_A_code       VARCHAR2(20)
        CONSTRAINT nn_rental_agency_return NOT NULL
        CONSTRAINT fk_rental_agency_return REFERENCES Agency(A_code),

    --Check constraints :
        CONSTRAINT ck_rental_planned_end
            CHECK (Planned_end_date >= Start_date),
        CONSTRAINT ck_rental_return_date 
            CHECK (Return_date IS NULL OR Return_date >= Start_date),
        CONSTRAINT ck_rental_mileage
            CHECK (Mileage_ret IS NULL OR Mileage_ret >= Mileage_dep),
        CONSTRAINT ck_rental_amount
            CHECK (Amount >= 0)
);

--Payment table :
CREATE TABLE Payment(
    P_id                NUMBER(10)
        CONSTRAINT pk_payment PRIMARY KEY,
    P_Date              DATE
        CONSTRAINT nn_payment_date NOT NULL,
    Amount              NUMBER(9,2) DEFAULT 0
        CONSTRAINT nn_payment_amount NOT NULL,
    P_mode                VARCHAR2(10)
        CONSTRAINT nn_payment_mode NOT NULL,
    R_id                NUMBER(10)
        CONSTRAINT nn_payment_rental NOT NULL
        CONSTRAINT fk_payment_rental REFERENCES Rental(R_id),
    
    --Check constraints :
        CONSTRAINT ck_payment_mode
            CHECK (P_mode IN ('CASH','TRANSFER','CARD')),
        CONSTRAINT ck_payment_amount
            CHECK (Amount >=0)
);

--Maintenance table :
CREATE TABLE Maintenance(
    M_id                NUMBER(10)
        CONSTRAINT pk_Maintenance PRIMARY KEY,  
    M_startdate         DATE
        CONSTRAINT nn_maintenance_startdate NOT NULL,
    M_type              VARCHAR2(50),
    M_desc              VARCHAR2(500),
    M_cost              NUMBER(9,2)
        CONSTRAINT nn_maintenance_cost NOT NULL,
    M_enddate           DATE
        CONSTRAINT nn_maintenance_enddate NOT NULL,
    V_id                VARCHAR2(20)
        CONSTRAINT nn_maintenance_vehicle NOT NULL
        CONSTRAINT fk_maintenance_vehicle REFERENCES Vehicle(V_id),

    --Check constraints :
        CONSTRAINT  ck_maintenance_cost
            CHECK(M_cost >=0),
        CONSTRAINT ck_maintenance_date
            CHECK (M_enddate >= M_startdate)
);
