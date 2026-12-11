show user

--tables creation 
CREATE TABLE sup  (id_s CHAR(4) PRIMARY KEY, sname VARCHAR2(30), status NUMBER(3), citys VARCHAR2(30));
CREATE TABLE prod (id_p CHAR(4) PRIMARY KEY, pname VARCHAR2(30), weight NUMBER(6,2),
                   price NUMBER(8,2), color VARCHAR2(15), cityp VARCHAR2(30));
CREATE TABLE fact (id_f CHAR(4) PRIMARY KEY, fname VARCHAR2(30), cityf VARCHAR2(30));
CREATE TABLE deliv (id_p CHAR(4) REFERENCES prod, id_f CHAR(4) REFERENCES fact,
                    id_s CHAR(4) REFERENCES sup, deliv_date DATE,
                    qty NUMBER(6) CONSTRAINT chk_qty CHECK (qty > 0),
                    PRIMARY KEY (id_p, id_f, id_s));
                    
--insertion 

--SUP and PROD (replication):
INSERT INTO sup VALUES ('S1', 'Atlas',   20, 'Constantine');
INSERT INTO sup VALUES ('S2', 'Cirta',   10, 'Algiers');
INSERT INTO sup VALUES ('S3', 'Numidia', 30, 'Algiers');
INSERT INTO sup VALUES ('S4', 'Sahara',  20, 'Constantine');
INSERT INTO sup VALUES ('S5', 'Tassili', 30, 'Annaba');
INSERT INTO prod VALUES ('P1', 'Bolt',   12, 0.50, 'Red',   'Constantine');
INSERT INTO prod VALUES ('P2', 'Nut',    17, 0.30, 'Green', 'Algiers');
INSERT INTO prod VALUES ('P3', 'Screw',  17, 0.40, 'Blue',  'Oran');
INSERT INTO prod VALUES ('P4', 'Washer', 14, 0.20, 'Red',   'Constantine');
INSERT INTO prod VALUES ('P5', 'Cam',    12, 2.50, 'Blue',  'Algiers');
INSERT INTO prod VALUES ('P6', 'Cog',    19, 3.00, 'Green', 'Constantine');
COMMIT;

--the Oran fragment (fragmentation: only factory F3 and its deliveries):
INSERT INTO fact  VALUES ('F3', 'Bahia Mill', 'Oran');

INSERT INTO deliv VALUES ('P5', 'F3', 'S1', DATE '2026-04-12', 100);
INSERT INTO deliv VALUES ('P2', 'F3', 'S3', DATE '2026-05-03', 200);
INSERT INTO deliv VALUES ('P1', 'F3', 'S3', DATE '2026-07-02', 150);
INSERT INTO deliv VALUES ('P4', 'F3', 'S4', DATE '2026-06-07', 300);
COMMIT;

--The view for bonus 2
 
CREATE VIEW total_by_sup AS
SELECT id_s, SUM(qty) AS total_qty
FROM deliv
GROUP BY id_s;