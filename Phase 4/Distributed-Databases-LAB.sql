SPOOL 'C:\Users\abdel\OneDrive\Desktop\lab_ddb.txt'

SET ECHO ON

Show USER;

SELECT USER, SYSTIMESTAMP FROM DUAL;

-- X = 08
-- NAME = Abdelmouneim
-- CITY = Constantine

SELECT * FROM fact@oran;                -- F3 Bahia Mill
SELECT COUNT(*) FROM deliv@oran;        -- 4

--Part B :

--b1-Creating two views :

--all_fact :

CREATE VIEW all_fact AS 
SELECT * FROM fact
UNION ALL
SELECT * FROM fact@oran;

--all_delliv :
CREATE VIEW all_deliv AS
SELECT * FROM deliv
UNION ALL
SELECT * FROM deliv@oran;

SELECT * FROM all_fact;
SELECT * FROM all_deliv;

--b2-the total quantity delivered to each factory :
SELECT id_f, SUM(qty) AS quantity
FROM all_deliv
GROUP BY id_f;

--b3-the product and the quantity of the deliveries 
 --of supplier S3 to the factories located in Oran :
SELECT p.pname, d.qty
from all_deliv d
JOIN all_fact f ON d.id_f = f.id_f
JOIN prod p ON d.id_p = p.id_p
WHERE d.id_s = 'S3' AND f.cityf = 'Oran';

--b4-the suppliers that delivered both to Constantine and to Oran
SELECT s.id_s ,s.sname
FROM sup s
JOIN all_deliv d ON s.id_s = d.id_s
JOIN all_fact f ON d.id_f = f.id_f
GROUP BY s.id_s, s.sname
HAVING COUNT(DISTINCT f.cityf) = 2;


--Part C :

--c1-Transfer 8 units from Constantine to Oran

UPDATE deliv
SET qty = qty - 8
where id_s = 'S1' AND id_p = 'P1' AND id_f = 'F1';

UPDATE deliv@oran
SET qty = qty + 8
WHERE id_s = 'S3' AND id_p = 'P1' AND id_f = 'F3';

COMMIT;

SELECT qty from deliv
WHERE id_s = 'S1' AND id_p = 'P1' AND id_f = 'F1';

SELECT qty FROM deliv@oran
WHERE id_s = 'S3' AND id_p = 'P1' AND id_f = 'F3';

--c2 transfer 500 units in the other direction :

UPDATE deliv 
SET qty = qty + 500
WHERE id_s = 'S1' AND id_p = 'P1' AND id_f = 'F1';

UPDATE deliv@oran
SET qty = qty - 500
WHERE id_s = 'S3' AND id_p = 'P1' AND id_f = 'F3';

--here an error because CONSTRAINT chk_qty CHECK (qty > 0) violated 
-- qty is 158 < 500

ROlLBACK;

SELECT qty from deliv 
where id_s = 'S1' AND id_p = 'P1' AND id_f = 'F1';

SELECT qty FROM deliv@oran
WHERE id_s = 'S3' AND id_p = 'P1' AND id_f = 'F3';


--c3-adding new sup
INSERT INTO sup VALUES ('S6', 'Abdelmouneim', 20, 'Constantine');
INSERT INTO sup@oran VALUES ('S6', 'Abdelmouneim', 20, 'Constantine');

COMMIT;

SELECT * FROM sup
WHERE id_s = 'S6';

SELECT * FROM sup@oran
WHERE id_s = 'S6';


--Part D :

--d1- after c1 the qty in Constantine is 292 and 158 in Oran
--we can prove it with the two select queries .

--d2- in c2 the error is ORA-02290: check constraint (ORAN.CHK_QTY) violated
-- because we have a check constraint on qty that must be positive 
--and while 500 > 158 the operation can't be 
-- In the normal cases , the rollback undid the value of both updates because
--they are in the same transaction but in mine the value didn't back to the 
-- older value (292) until I updated it manualy and I don't know why .

--d3- since we have two changes on two different sites ,ORacle uses 2PC 
--and the cne is the coordinator because the transaction was initiated from cne

--d4- Queries using only local Constantine data would still work,
--such as SELECT * FROM fact and SELECT * FROM deliv.
--Queries accessing Oran through @oran, or global views
--(all_fact and all_deliv), would fail because Oran is unavailable.


--Bonus :

--1- 
SELECT id_s, SUM(qty) AS total_qty
FROM (
    SELECT id_s, SUM(qty) AS qty
    FROM deliv
    GROUP BY id_s

    UNION ALL

    SELECT id_s, SUM(qty) AS qty
    FROM deliv@oran
    GROUP BY id_s
)
GROUP BY id_s;

-- Each site computes its own SUM locally and only partial 
--sums are transferred to Constantine.
--Oran sends 3 rows instead of 4.
--With 100,000 deliveries, Oran sends one row per distinct supplier.

--2-
SELECT *
FROM total_by_sup@oran;

--The view total_by_sup is created on the Oran site 
--and the group by and sum operations are done in Oran.
--Constantine receives only the total result for each supplier.

SPOOL OFF;