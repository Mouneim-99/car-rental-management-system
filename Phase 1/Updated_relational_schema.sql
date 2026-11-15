
-- Removing the V_DAILYRATE column :
ALTER TABLE VEHICLE 
DROP COLUMN V_DAILYRATE ;

--Creating the new table DailyRateHistory :
CREATE TABLE DailyRateHistory (
    Rate_id     NUMBER(10) 
            CONSTRAINT pk_dailyratehistory PRIMARY KEY ,
    V_id        VARCHAR2(20) NOT NULL ,
    Daily_rate  NUMBER(12,2) DEFAULT 0 NOT NULL ,
    Start_date  DATE NOT NULL ,
    End_date    DATE ,
    
        CONSTRAINT fk_dailyratehistory_vehicle
            FOREIGN KEY (V_id) REFERENCES Vehicle(V_id),
        CONSTRAINT uq_dailyratehistory_vehicle_start
            UNIQUE (V_id, Start_date),
    
    --Check Constraints :
        CONSTRAINT ck_daily_rate 
            CHECK (Daily_rate >= 0),
        CONSTRAINT ck_date
            CHECK (End_date IS NULL OR Start_date < End_date)
);
DESC DailyRateHistory ;

