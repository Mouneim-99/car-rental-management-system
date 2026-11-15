------------------------ Test script -------------------------------------------


-- Function accepted case: CR-0011 has no rental or maintenance in this period; expected 1.
SELECT pkg_rental.is_vehicle_available(
    'CR-0011', DATE '2026-12-01', DATE '2026-12-03'
) AS expected_available_1
FROM dual;

-- Function refused case: CR-0001 is already reserved from 2027-01-02; expected 0.
SELECT pkg_rental.is_vehicle_available(
    'CR-0001', DATE '2027-01-02', DATE '2027-01-04'
) AS expected_available_0
FROM dual;

SET SERVEROUTPUT ON

-- Procedure accepted case: opens a temporary rental for eligible client 3 and CR-0011.
BEGIN
    SAVEPOINT sp_open_rental_ok;
    pkg_rental.open_rental(
        31, 3, 'CR-0011', 'A001', 'A001',
        DATE '2026-12-01', DATE '2026-12-03', 37000
    );
    DBMS_OUTPUT.PUT_LINE('PASS: open_rental accepted an available vehicle and eligible client.');
    ROLLBACK TO sp_open_rental_ok;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO sp_open_rental_ok;
        DBMS_OUTPUT.PUT_LINE('FAIL: accepted open_rental case: ' || SQLERRM);
END;
/

-- Procedure refused case: CR-0001 is already reserved for this period; expect -20011.
BEGIN
    SAVEPOINT sp_open_rental_no;
    pkg_rental.open_rental(
        31, 3, 'CR-0001', 'A001', 'A001',
        DATE '2027-01-02', DATE '2027-01-04', 27000
    );
    DBMS_OUTPUT.PUT_LINE('FAIL: open_rental accepted an already reserved vehicle.');
    ROLLBACK TO sp_open_rental_no;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO sp_open_rental_no;
        IF SQLCODE = -20011 THEN
            DBMS_OUTPUT.PUT_LINE('PASS: open_rental refused an already reserved vehicle.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('FAIL: unexpected open_rental error: ' || SQLERRM);
        END IF;
END;
/

-- Mileage trigger accepted case: increase mileage; then roll back.
BEGIN
    SAVEPOINT sp_mileage_ok;
    UPDATE Vehicle SET V_mileage = V_mileage + 1 WHERE V_id = 'CR-0011';
    DBMS_OUTPUT.PUT_LINE('PASS: mileage increase was accepted.');
    ROLLBACK TO sp_mileage_ok;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO sp_mileage_ok;
        DBMS_OUTPUT.PUT_LINE('FAIL: mileage increase: ' || SQLERRM);
END;
/

-- Mileage trigger refused case: decrease mileage; expect -20001.
BEGIN
    SAVEPOINT sp_mileage_no;
    UPDATE Vehicle SET V_mileage = V_mileage - 1 WHERE V_id = 'CR-0011';
    DBMS_OUTPUT.PUT_LINE('FAIL: mileage decrease was accepted.');
    ROLLBACK TO sp_mileage_no;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO sp_mileage_no;
        IF SQLCODE = -20001 THEN
            DBMS_OUTPUT.PUT_LINE('PASS: mileage decrease was refused.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('FAIL: unexpected mileage trigger error: ' || SQLERRM);
        END IF;
END;
/

-- Eligibility trigger accepted case: client 3 meets both requirements on this date.
BEGIN
    SAVEPOINT sp_eligibility_ok;
    UPDATE Rental SET Start_date = Start_date WHERE R_id = 1;
    DBMS_OUTPUT.PUT_LINE('PASS: eligible individual was accepted.');
    ROLLBACK TO sp_eligibility_ok;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO sp_eligibility_ok;
        DBMS_OUTPUT.PUT_LINE('FAIL: eligible individual case: ' || SQLERRM);
END;
/

-- Eligibility trigger refused case: client 3 would be under 21 in 2000; expect -20002.
BEGIN
    SAVEPOINT sp_eligibility_no;
    UPDATE Rental SET Start_date = DATE '2000-01-01' WHERE R_id = 1;
    DBMS_OUTPUT.PUT_LINE('FAIL: underage individual was accepted.');
    ROLLBACK TO sp_eligibility_no;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO sp_eligibility_no;
        IF SQLCODE = -20002 THEN
            DBMS_OUTPUT.PUT_LINE('PASS: underage individual was refused.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('FAIL: unexpected eligibility trigger error: ' || SQLERRM);
        END IF;
END;
/

-- Payment trigger accepted case: add a small payment to rental 1; then roll back.
BEGIN
    SAVEPOINT sp_payment_ok;
    INSERT INTO Payment (P_id, P_Date, Amount, P_mode, R_id)
    VALUES (60, DATE '2026-11-14', 1, 'CASH', 1);
    DBMS_OUTPUT.PUT_LINE('PASS: payment within the rental amount was accepted.');
    ROLLBACK TO sp_payment_ok;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO sp_payment_ok;
        DBMS_OUTPUT.PUT_LINE('FAIL: payment accepted case: ' || SQLERRM);
END;
/

-- Payment trigger refused case: this would exceed rental 1's amount; expect -20004.
BEGIN
    SAVEPOINT sp_payment_no;
    INSERT INTO Payment (P_id, P_Date, Amount, P_mode, R_id)
    VALUES (60, DATE '2026-11-14', 1000, 'CASH', 1);
    DBMS_OUTPUT.PUT_LINE('FAIL: payment exceeding the rental amount was accepted.');
    ROLLBACK TO sp_payment_no;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO sp_payment_no;
        IF SQLCODE = -20004 THEN
            DBMS_OUTPUT.PUT_LINE('PASS: excessive payment was refused.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('FAIL: unexpected payment trigger error: ' || SQLERRM);
        END IF;
END;
/

-- Rental amount trigger accepted case: increase amount while it still covers payments.
BEGIN
    SAVEPOINT sp_amount_ok;
    UPDATE Rental SET Amount = Amount + 1 WHERE R_id = 1;
    DBMS_OUTPUT.PUT_LINE('PASS: rental amount covering its payments was accepted.');
    ROLLBACK TO sp_amount_ok;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO sp_amount_ok;
        DBMS_OUTPUT.PUT_LINE('FAIL: rental amount accepted case: ' || SQLERRM);
END;
/

-- Rental amount trigger refused case: lower amount below rental 1's paid total; expect -20005.
BEGIN
    SAVEPOINT sp_amount_no;
    UPDATE Rental SET Amount = 96 WHERE R_id = 1;
    DBMS_OUTPUT.PUT_LINE('FAIL: rental amount below its payments was accepted.');
    ROLLBACK TO sp_amount_no;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO sp_amount_no;
        IF SQLCODE = -20005 THEN
            DBMS_OUTPUT.PUT_LINE('PASS: rental amount below its payments was refused.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('FAIL: unexpected rental amount trigger error: ' || SQLERRM);
        END IF;
END;
/

