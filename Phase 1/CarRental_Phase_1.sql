-- SQL queries :

-- Which client rented which vehicle and when :
SELECT Rental.R_id, Client.C_id, Vehicle.V_id,
       Vehicle.V_brand, Vehicle.V_model,
       Rental.Start_date, Rental.Planned_end_date
FROM (Rental JOIN Client ON Rental.C_id = Client.C_id)
JOIN Vehicle ON Rental.V_id = Vehicle.V_id
ORDER BY Rental.Start_date;

-- The total of rental amount for each return agency :
SELECT Agency.A_code, Agency.A_name, SUM(Rental.Amount)
FROM Rental JOIN Agency
ON Rental.Return_A_code = Agency.A_code
GROUP BY Agency.A_code, Agency.A_name
HAVING SUM(Rental.Amount) > 1000;

-- Vehicles that have never been rented :
SELECT Vehicle.V_id, Vehicle.V_brand, Vehicle.V_model
FROM Vehicle
WHERE NOT EXISTS (
    SELECT Rental.V_id
    FROM Rental
    WHERE Rental.V_id = Vehicle.V_id
);

-- The total paid for each rental :
SELECT Payment.R_id, SUM(Payment.Amount)
FROM Payment
GROUP BY Payment.R_id;

-- Which agencies are in each city?
SELECT Agency.A_code, Agency.A_name, City.City_name
FROM Agency JOIN City
ON Agency.City_id = City.City_id
ORDER BY City.City_name;

----------------------------------------- Views --------------------------------

CREATE OR REPLACE VIEW ConstantineAgencies AS
SELECT A_code, A_name, A_address, A_managerName, City_id
FROM Agency
WHERE City_id = 25
WITH CHECK OPTION CONSTRAINT ck_constantine_agencies;

-- ConstantineAgencies is updatable because it selects rows from one table
--"Agency" WITH CHECK OPTION prevents changes through the view from moving
--an agency outside the selected City_id.


CREATE OR REPLACE VIEW AgencyRentalTotals AS
SELECT Return_A_code, SUM(Amount) AS Total_Amount
FROM Rental
GROUP BY Return_A_code;

--AgencyRentalTotals is not updatable because it uses SUM and GROUP BY.
----------------------------------------Triggers--------------------------------
-- Rule 7: vehicle mileage cannot decrease

CREATE OR REPLACE TRIGGER trg_vehicle_mileage_bu
BEFORE UPDATE OF V_mileage ON Vehicle
FOR EACH ROW
BEGIN
    IF :NEW.V_mileage < :OLD.V_mileage THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Vehicle ' || :OLD.V_id || ' mileage cannot decrease.'
        );
    END IF;
END trg_vehicle_mileage_bu;
/


-- Rule 11: an individual must be at least 21 and have held
-- their driving licence for at least 2 years at rental start

CREATE OR REPLACE TRIGGER trg_rental_eligibility_biu
BEFORE INSERT OR UPDATE OF C_id, Start_date ON Rental
FOR EACH ROW
DECLARE
    v_birth      Individual.Birth_Date%TYPE;
    v_licence    Individual.Licence_Date%TYPE;
    v_is_person  BOOLEAN := TRUE;
BEGIN
    BEGIN
        SELECT Birth_Date, Licence_Date
        INTO v_birth, v_licence
        FROM Individual
        WHERE C_id = :NEW.C_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            v_is_person := FALSE; -- The client is a company
    END;

    IF v_is_person THEN
        IF ADD_MONTHS(v_birth, 12 * 21) > :NEW.Start_date THEN
            RAISE_APPLICATION_ERROR(
                -20002,
                'Individual client must be at least 21 at rental start.'
            );
        END IF;

        IF ADD_MONTHS(v_licence, 12 * 2) > :NEW.Start_date THEN
            RAISE_APPLICATION_ERROR(
                -20003,
                'Individual client must have held the licence for 2 years.'
            );
        END IF;
    END IF;
END trg_rental_eligibility_biu;
/


-- Rule 9: total payments cannot exceed the rental amount
-- Statement trigger: checks after all rows in the payment statement are changed

CREATE OR REPLACE TRIGGER trg_payment_total_cap_aiu
AFTER INSERT OR UPDATE ON Payment
DECLARE
    v_count NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_count
    FROM Rental r
    WHERE r.Amount < (
        SELECT SUM(p.Amount)
        FROM Payment p
        WHERE p.R_id = r.R_id
    );

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(
            -20004,
            'Total payments cannot exceed the rental amount.'
        );
    END IF;
END trg_payment_total_cap_aiu;
/


-- Also enforce Rule 9 if a rental amount is changed after payments exist

CREATE OR REPLACE TRIGGER trg_rental_amount_payment_cap_au
AFTER UPDATE OF Amount ON Rental
DECLARE
    v_count NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_count
    FROM Rental r
    WHERE r.Amount < (
        SELECT SUM(p.Amount)
        FROM Payment p
        WHERE p.R_id = r.R_id
    );

    IF v_count > 0 THEN
        RAISE_APPLICATION_ERROR(
            -20005,
            'Rental amount cannot be less than its total payments.'
        );
    END IF;
END trg_rental_amount_payment_cap_au;
/


-----------------------------Package--------------------------------------------
-- open a rental and check vehicle availability :

CREATE OR REPLACE PACKAGE pkg_rental AS

    FUNCTION is_vehicle_available (
        p_v_id        IN Vehicle.V_id%TYPE,
        p_start_date  IN DATE,
        p_end_date    IN DATE
    ) RETURN NUMBER;

    PROCEDURE open_rental (
        p_r_id             IN Rental.R_id%TYPE,
        p_c_id             IN Rental.C_id%TYPE,
        p_v_id             IN Rental.V_id%TYPE,
        p_pickup_a_code    IN Rental.Pickup_A_code%TYPE,
        p_return_a_code    IN Rental.Return_A_code%TYPE,
        p_start_date       IN Rental.Start_date%TYPE,
        p_planned_end_date IN Rental.Planned_end_date%TYPE,
        p_mileage_dep      IN Rental.Mileage_dep%TYPE
    );

END pkg_rental;
/

CREATE OR REPLACE PACKAGE BODY pkg_rental AS

    FUNCTION is_vehicle_available (
        p_v_id        IN Vehicle.V_id%TYPE,
        p_start_date  IN DATE,
        p_end_date    IN DATE
    ) RETURN NUMBER
    IS
        v_count NUMBER;
    BEGIN
        IF p_start_date IS NULL
           OR p_end_date IS NULL
           OR p_end_date < p_start_date THEN
            RETURN 0;
        END IF;

        SELECT COUNT(*)
        INTO v_count
        FROM Vehicle
        WHERE V_id = p_v_id;

        IF v_count = 0 THEN
            RETURN 0;
        END IF;

        -- Check for a rental whose dates overlap the requested period.
        SELECT COUNT(*)
        INTO v_count
        FROM Rental
        WHERE V_id = p_v_id
          AND Start_date <= p_end_date
          AND (Return_date IS NULL OR Return_date >= p_start_date);

        IF v_count > 0 THEN
            RETURN 0;
        END IF;

        -- Check for maintenance that overlaps the requested period.
        SELECT COUNT(*)
        INTO v_count
        FROM Maintenance
        WHERE V_id = p_v_id
          AND M_startdate <= p_end_date
          AND (M_enddate IS NULL OR M_enddate >= p_start_date);

        IF v_count > 0 THEN
            RETURN 0;
        END IF;

        RETURN 1;
    END is_vehicle_available;


    PROCEDURE open_rental (
        p_r_id             IN Rental.R_id%TYPE,
        p_c_id             IN Rental.C_id%TYPE,
        p_v_id             IN Rental.V_id%TYPE,
        p_pickup_a_code    IN Rental.Pickup_A_code%TYPE,
        p_return_a_code    IN Rental.Return_A_code%TYPE,
        p_start_date       IN Rental.Start_date%TYPE,
        p_planned_end_date IN Rental.Planned_end_date%TYPE,
        p_mileage_dep      IN Rental.Mileage_dep%TYPE
    )
    IS
        v_daily_rate DailyRateHistory.Daily_rate%TYPE;
        v_days       NUMBER;
        v_available  NUMBER;
    BEGIN
        IF p_start_date IS NULL
           OR p_planned_end_date IS NULL
           OR p_planned_end_date < p_start_date THEN
            RAISE_APPLICATION_ERROR(
                -20010,
                'Rental dates are missing or invalid.'
            );
        END IF;

        v_available := is_vehicle_available(
            p_v_id,
            p_start_date,
            p_planned_end_date
        );

        IF v_available = 0 THEN
            RAISE_APPLICATION_ERROR(
                -20011,
                'Vehicle does not exist or is unavailable for that period.'
            );
        END IF;

        -- Find the rate that applies on the rental start date.
        BEGIN
            SELECT Daily_rate
            INTO v_daily_rate
            FROM DailyRateHistory
            WHERE V_id = p_v_id
              AND Start_date <= p_start_date
              AND (End_date IS NULL OR End_date > p_start_date);
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE_APPLICATION_ERROR(
                    -20012,
                    'No daily rate is recorded for this vehicle and date.'
                );
            WHEN TOO_MANY_ROWS THEN
                RAISE_APPLICATION_ERROR(
                    -20013,
                    'More than one daily rate applies on this date.'
                );
        END;

        v_days := TRUNC(p_planned_end_date) - TRUNC(p_start_date);

        IF v_days <= 0 THEN
            v_days := 1;
        END IF;

        INSERT INTO Rental (
            R_id,
            C_id,
            V_id,
            Pickup_A_code,
            Return_A_code,
            Start_date,
            Planned_end_date,
            Return_date,
            Mileage_dep,
            Mileage_ret,
            Amount
        )
        VALUES (
            p_r_id,
            p_c_id,
            p_v_id,
            p_pickup_a_code,
            p_return_a_code,
            p_start_date,
            p_planned_end_date,
            NULL,
            p_mileage_dep,
            NULL,
            v_daily_rate * v_days
        );
    END open_rental;

END pkg_rental;
/


