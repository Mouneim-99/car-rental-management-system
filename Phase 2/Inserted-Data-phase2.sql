-- The script inserting the data (the data of phase 0, adapted)

-- City_Table :
INSERT INTO City_Table VALUES (City_T(1, 'Adrar'));
INSERT INTO City_Table VALUES (City_T(2, 'Chlef'));
INSERT INTO City_Table VALUES (City_T(3, 'Laghouat'));
INSERT INTO City_Table VALUES (City_T(4, 'Oum El Bouaghi'));
INSERT INTO City_Table VALUES (City_T(5, 'Batna'));
INSERT INTO City_Table VALUES (City_T(6, 'Béjaïa'));
INSERT INTO City_Table VALUES (City_T(7, 'Biskra'));
INSERT INTO City_Table VALUES (City_T(8, 'Béchar'));
INSERT INTO City_Table VALUES (City_T(9, 'Blida'));
INSERT INTO City_Table VALUES (City_T(10, 'Bouira'));
INSERT INTO City_Table VALUES (City_T(11, 'Tamanghasset'));
INSERT INTO City_Table VALUES (City_T(12, 'Tébessa'));
INSERT INTO City_Table VALUES (City_T(13, 'Tlemcen'));
INSERT INTO City_Table VALUES (City_T(14, 'Tiaret'));
INSERT INTO City_Table VALUES (City_T(15, 'Tizi Ouzou'));
INSERT INTO City_Table VALUES (City_T(16, 'Algiers'));
INSERT INTO City_Table VALUES (City_T(17, 'Djelfa'));
INSERT INTO City_Table VALUES (City_T(18, 'Jijel'));
INSERT INTO City_Table VALUES (City_T(19, 'Sétif'));
INSERT INTO City_Table VALUES (City_T(20, 'Saïda'));
INSERT INTO City_Table VALUES (City_T(21, 'Skikda'));
INSERT INTO City_Table VALUES (City_T(22, 'Sidi Bel Abbès'));
INSERT INTO City_Table VALUES (City_T(23, 'Annaba'));
INSERT INTO City_Table VALUES (City_T(24, 'Guelma'));
INSERT INTO City_Table VALUES (City_T(25, 'Constantine'));
INSERT INTO City_Table VALUES (City_T(26, 'Médéa'));
INSERT INTO City_Table VALUES (City_T(27, 'Mostaganem'));
INSERT INTO City_Table VALUES (City_T(28, 'M''Sila'));
INSERT INTO City_Table VALUES (City_T(29, 'Mascara'));
INSERT INTO City_Table VALUES (City_T(30, 'Ouargla'));
INSERT INTO City_Table VALUES (City_T(31, 'Oran'));
INSERT INTO City_Table VALUES (City_T(32, 'El Bayadh'));
INSERT INTO City_Table VALUES (City_T(33, 'Illizi'));
INSERT INTO City_Table VALUES (City_T(34, 'Bordj Bou Arréridj'));
INSERT INTO City_Table VALUES (City_T(35, 'Boumerdès'));
INSERT INTO City_Table VALUES (City_T(36, 'El Tarf'));
INSERT INTO City_Table VALUES (City_T(37, 'Tindouf'));
INSERT INTO City_Table VALUES (City_T(38, 'Tissemsilt'));
INSERT INTO City_Table VALUES (City_T(39, 'El Oued'));
INSERT INTO City_Table VALUES (City_T(40, 'Khenchela'));
INSERT INTO City_Table VALUES (City_T(41, 'Souk Ahras'));
INSERT INTO City_Table VALUES (City_T(42, 'Tipaza'));
INSERT INTO City_Table VALUES (City_T(43, 'Mila'));
INSERT INTO City_Table VALUES (City_T(44, 'Aïn Defla'));
INSERT INTO City_Table VALUES (City_T(45, 'Naâma'));
INSERT INTO City_Table VALUES (City_T(46, 'Aïn Témouchent'));
INSERT INTO City_Table VALUES (City_T(47, 'Ghardaïa'));
INSERT INTO City_Table VALUES (City_T(48, 'Relizane'));
INSERT INTO City_Table VALUES (City_T(49, 'Timimoun'));
INSERT INTO City_Table VALUES (City_T(50, 'Bordj Badji Mokhtar'));
INSERT INTO City_Table VALUES (City_T(51, 'Ouled Djellal'));
INSERT INTO City_Table VALUES (City_T(52, 'Beni Abbas'));
INSERT INTO City_Table VALUES (City_T(53, 'In Salah'));
INSERT INTO City_Table VALUES (City_T(54, 'In Guezzam'));
INSERT INTO City_Table VALUES (City_T(55, 'Touggourt'));
INSERT INTO City_Table VALUES (City_T(56, 'Djanet'));
INSERT INTO City_Table VALUES (City_T(57, 'El M''Ghaier'));
INSERT INTO City_Table VALUES (City_T(58, 'El Meniaa'));
INSERT INTO City_Table VALUES (City_T(59, 'Aflou'));
INSERT INTO City_Table VALUES (City_T(60, 'Barika'));
INSERT INTO City_Table VALUES (City_T(61, 'El Kantara'));
INSERT INTO City_Table VALUES (City_T(62, 'Bir El Ater'));
INSERT INTO City_Table VALUES (City_T(63, 'El Aricha'));
INSERT INTO City_Table VALUES (City_T(64, 'Ksar Chellala'));
INSERT INTO City_Table VALUES (City_T(65, 'Aïn Oussera'));
INSERT INTO City_Table VALUES (City_T(66, 'Messaad'));
INSERT INTO City_Table VALUES (City_T(67, 'Ksar El Boukhari'));
INSERT INTO City_Table VALUES (City_T(68, 'Bou Saâda'));
INSERT INTO City_Table VALUES (City_T(69, 'El Abiodh Sidi Cheikh'));

-- Agency_Table :
INSERT INTO Agency_Table
SELECT Agency_T('A001', 'Rental Agency 01', 'Main street 01', 'Manager 01', REF(c), Phonelist_T('+213555000001', '+213555100001'))
FROM City_Table c WHERE c.City_id = 1;

INSERT INTO Agency_Table
SELECT Agency_T('A002', 'Rental Agency 02', 'Main street 02', 'Manager 02', REF(c), Phonelist_T('+213555000002', '+213555100002'))
FROM City_Table c WHERE c.City_id = 2;

INSERT INTO Agency_Table
SELECT Agency_T('A003', 'Rental Agency 03', 'Main street 03', 'Manager 03', REF(c), Phonelist_T('+213555000003', '+213555100003'))
FROM City_Table c WHERE c.City_id = 3;

INSERT INTO Agency_Table
SELECT Agency_T('A004', 'Rental Agency 04', 'Main street 04', 'Manager 04', REF(c), Phonelist_T('+213555000004'))
FROM City_Table c WHERE c.City_id = 4;

INSERT INTO Agency_Table
SELECT Agency_T('A005', 'Rental Agency 05', 'Main street 05', 'Manager 05', REF(c), Phonelist_T('+213555000005'))
FROM City_Table c WHERE c.City_id = 5;

INSERT INTO Agency_Table
SELECT Agency_T('A006', 'Rental Agency 06', 'Main street 06', 'Manager 06', REF(c), Phonelist_T('+213555000006'))
FROM City_Table c WHERE c.City_id = 6;

INSERT INTO Agency_Table
SELECT Agency_T('A007', 'Rental Agency 07', 'Main street 07', 'Manager 07', REF(c), Phonelist_T('+213555000007'))
FROM City_Table c WHERE c.City_id = 7;

INSERT INTO Agency_Table
SELECT Agency_T('A008', 'Rental Agency 08', 'Main street 08', 'Manager 08', REF(c), Phonelist_T('+213555000008'))
FROM City_Table c WHERE c.City_id = 8;

INSERT INTO Agency_Table
SELECT Agency_T('A009', 'Rental Agency 09', 'Main street 09', 'Manager 09', REF(c), Phonelist_T('+213555000009'))
FROM City_Table c WHERE c.City_id = 9;

INSERT INTO Agency_Table
SELECT Agency_T('A010', 'Rental Agency 10', 'Main street 10', 'Manager 10', REF(c), Phonelist_T('+213555000010'))
FROM City_Table c WHERE c.City_id = 10;

--Vehicule table : 
INSERT INTO Vehicle_Table
SELECT Passenger_Car_T('CR-0001', 'Renault', 'Model 01', 2019, 'White', 27000, REF(a), 5, 'PETROL', 'MANUAL')
FROM Agency_Table a WHERE a.A_code = 'A001';

INSERT INTO Vehicle_Table
SELECT Passenger_Car_T('CR-0002', 'Toyota', 'Model 02', 2020, 'Black', 28000, REF(a), 6, 'DIESEL', 'AUTOMATIC')
FROM Agency_Table a WHERE a.A_code = 'A002';

INSERT INTO Vehicle_Table
SELECT Passenger_Car_T('CR-0003', 'Peugeot', 'Model 03', 2021, 'Silver', 29000, REF(a), 4, 'HYBRID', 'MANUAL')
FROM Agency_Table a WHERE a.A_code = 'A003';

INSERT INTO Vehicle_Table
SELECT Passenger_Car_T('CR-0004', 'Hyundai', 'Model 04', 2022, 'Blue', 30000, REF(a), 5, 'ELECTRIC', 'AUTOMATIC')
FROM Agency_Table a WHERE a.A_code = 'A004';

INSERT INTO Vehicle_Table
SELECT Passenger_Car_T('CR-0005', 'Fiat', 'Model 05', 2023, 'White', 31000, REF(a), 6, 'PETROL', 'MANUAL')
FROM Agency_Table a WHERE a.A_code = 'A005';

INSERT INTO Vehicle_Table
SELECT Passenger_Car_T('CR-0006', 'Renault', 'Model 06', 2024, 'Black', 32000, REF(a), 4, 'DIESEL', 'AUTOMATIC')
FROM Agency_Table a WHERE a.A_code = 'A006';

INSERT INTO Vehicle_Table
SELECT Passenger_Car_T('CR-0007', 'Toyota', 'Model 07', 2019, 'Silver', 33000, REF(a), 5, 'HYBRID', 'MANUAL')
FROM Agency_Table a WHERE a.A_code = 'A007';

INSERT INTO Vehicle_Table
SELECT Passenger_Car_T('CR-0008', 'Peugeot', 'Model 08', 2020, 'Blue', 34000, REF(a), 6, 'ELECTRIC', 'AUTOMATIC')
FROM Agency_Table a WHERE a.A_code = 'A008';

INSERT INTO Vehicle_Table
SELECT Passenger_Car_T('CR-0009', 'Hyundai', 'Model 09', 2021, 'White', 35000, REF(a), 4, 'PETROL', 'MANUAL')
FROM Agency_Table a WHERE a.A_code = 'A009';

INSERT INTO Vehicle_Table
SELECT Passenger_Car_T('CR-0010', 'Fiat', 'Model 10', 2022, 'Black', 36000, REF(a), 5, 'DIESEL', 'AUTOMATIC')
FROM Agency_Table a WHERE a.A_code = 'A010';

INSERT INTO Vehicle_Table
SELECT Utility_Vehicles_T('CR-0011', 'Renault', 'Model 11', 2023, 'Silver', 37000, REF(a), 1900, 10.5)
FROM Agency_Table a WHERE a.A_code = 'A001';

INSERT INTO Vehicle_Table
SELECT Utility_Vehicles_T('CR-0012', 'Toyota', 'Model 12', 2024, 'Blue', 38000, REF(a), 2000, 11)
FROM Agency_Table a WHERE a.A_code = 'A002';

INSERT INTO Vehicle_Table
SELECT Utility_Vehicles_T('CR-0013', 'Peugeot', 'Model 13', 2019, 'White', 39000, REF(a), 2100, 11.5)
FROM Agency_Table a WHERE a.A_code = 'A003';

INSERT INTO Vehicle_Table
SELECT Utility_Vehicles_T('CR-0014', 'Hyundai', 'Model 14', 2020, 'Black', 40000, REF(a), 2200, 12)
FROM Agency_Table a WHERE a.A_code = 'A004';

INSERT INTO Vehicle_Table
SELECT Utility_Vehicles_T('CR-0015', 'Fiat', 'Model 15', 2021, 'Silver', 41000, REF(a), 2300, 12.5)
FROM Agency_Table a WHERE a.A_code = 'A005';

INSERT INTO Vehicle_Table
SELECT Utility_Vehicles_T('CR-0016', 'Renault', 'Model 16', 2022, 'Blue', 42000, REF(a), 2400, 13)
FROM Agency_Table a WHERE a.A_code = 'A006';

INSERT INTO Vehicle_Table
SELECT Utility_Vehicles_T('CR-0017', 'Toyota', 'Model 17', 2023, 'White', 43000, REF(a), 2500, 13.5)
FROM Agency_Table a WHERE a.A_code = 'A007';

INSERT INTO Vehicle_Table
SELECT Utility_Vehicles_T('CR-0018', 'Peugeot', 'Model 18', 2024, 'Black', 44000, REF(a), 2600, 14)
FROM Agency_Table a WHERE a.A_code = 'A008';

INSERT INTO Vehicle_Table
SELECT Utility_Vehicles_T('CR-0019', 'Hyundai', 'Model 19', 2019, 'Silver', 45000, REF(a), 2700, 14.5)
FROM Agency_Table a WHERE a.A_code = 'A009';

INSERT INTO Vehicle_Table
SELECT Utility_Vehicles_T('CR-0020', 'Fiat', 'Model 20', 2020, 'Blue', 46000, REF(a), 2800, 15)
FROM Agency_Table a WHERE a.A_code = 'A010';

--Client_T :
INSERT INTO Client_Table VALUES (Individual_T(1, 'Client address 01', 'client01@example.com', Phonelist_T('+213661000001', '+213770000001'), 'Family01', 'Person01', DATE '1986-01-01', 'LIC-000001', DATE '2011-01-01'));
INSERT INTO Client_Table VALUES (Individual_T(2, 'Client address 02', 'client02@example.com', Phonelist_T('+213661000002', '+213770000002'), 'Family02', 'Person02', DATE '1987-01-01', 'LIC-000002', DATE '2012-01-01'));
INSERT INTO Client_Table VALUES (Individual_T(3, 'Client address 03', 'client03@example.com', Phonelist_T('+213661000003', '+213770000003'), 'Family03', 'Person03', DATE '1988-01-01', 'LIC-000003', DATE '2012-12-31'));
INSERT INTO Client_Table VALUES (Individual_T(4, 'Client address 04', 'client04@example.com', Phonelist_T('+213661000004'), 'Family04', 'Person04', DATE '1988-12-31', 'LIC-000004', DATE '2013-12-31'));
INSERT INTO Client_Table VALUES (Individual_T(5, 'Client address 05', 'client05@example.com', Phonelist_T('+213661000005'), 'Family05', 'Person05', DATE '1989-12-31', 'LIC-000005', DATE '2014-12-31'));
INSERT INTO Client_Table VALUES (Individual_T(6, 'Client address 06', 'client06@example.com', Phonelist_T('+213661000006'), 'Family06', 'Person06', DATE '1990-12-31', 'LIC-000006', DATE '2015-12-31'));
INSERT INTO Client_Table VALUES (Individual_T(7, 'Client address 07', 'client07@example.com', Phonelist_T('+213661000007'), 'Family07', 'Person07', DATE '1991-12-31', 'LIC-000007', DATE '2016-12-30'));
INSERT INTO Client_Table VALUES (Individual_T(8, 'Client address 08', 'client08@example.com', Phonelist_T('+213661000008'), 'Family08', 'Person08', DATE '1992-12-30', 'LIC-000008', DATE '2017-12-30'));
INSERT INTO Client_Table VALUES (Individual_T(9, 'Client address 09', 'client09@example.com', Phonelist_T('+213661000009'), 'Family09', 'Person09', DATE '1993-12-30', 'LIC-000009', DATE '2018-12-30'));
INSERT INTO Client_Table VALUES (Individual_T(10, 'Client address 10', 'client10@example.com', Phonelist_T('+213661000010'), 'Family10', 'Person10', DATE '1994-12-30', 'LIC-000010', DATE '2019-12-30'));
INSERT INTO Client_Table VALUES (Company_T(11, 'Client address 11', 'client11@example.com', Phonelist_T('+213661000011'), 'Company 11', 'TAX-000011', 'Contact 11'));
INSERT INTO Client_Table VALUES (Company_T(12, 'Client address 12', 'client12@example.com', Phonelist_T('+213661000012'), 'Company 12', 'TAX-000012', 'Contact 12'));
INSERT INTO Client_Table VALUES (Company_T(13, 'Client address 13', 'client13@example.com', Phonelist_T('+213661000013'), 'Company 13', 'TAX-000013', 'Contact 13'));
INSERT INTO Client_Table VALUES (Company_T(14, 'Client address 14', 'client14@example.com', Phonelist_T('+213661000014'), 'Company 14', 'TAX-000014', 'Contact 14'));
INSERT INTO Client_Table VALUES (Company_T(15, 'Client address 15', 'client15@example.com', Phonelist_T('+213661000015'), 'Company 15', 'TAX-000015', 'Contact 15'));
INSERT INTO Client_Table VALUES (Company_T(16, 'Client address 16', 'client16@example.com', Phonelist_T('+213661000016'), 'Company 16', 'TAX-000016', 'Contact 16'));
INSERT INTO Client_Table VALUES (Company_T(17, 'Client address 17', 'client17@example.com', Phonelist_T('+213661000017'), 'Company 17', 'TAX-000017', 'Contact 17'));
INSERT INTO Client_Table VALUES (Company_T(18, 'Client address 18', 'client18@example.com', Phonelist_T('+213661000018'), 'Company 18', 'TAX-000018', 'Contact 18'));
INSERT INTO Client_Table VALUES (Company_T(19, 'Client address 19', 'client19@example.com', Phonelist_T('+213661000019'), 'Company 19', 'TAX-000019', 'Contact 19'));
INSERT INTO Client_Table VALUES (Company_T(20, 'Client address 20', 'client20@example.com', Phonelist_T('+213661000020'), 'Company 20', 'TAX-000020', 'Contact 20'));

--Rental_Table :
INSERT INTO Rental_Table
SELECT Rental_T(1, REF(c), REF(v), REF(ap), REF(ar), DATE '2026-01-02', DATE '2026-01-05', DATE '2026-01-06', 21000, 21101, 192.5)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 3 AND v.V_id = 'CR-0001' AND ap.A_code = 'A001' AND ar.A_code = 'A002';

INSERT INTO Rental_Table
SELECT Rental_T(2, REF(c), REF(v), REF(ap), REF(ar), DATE '2026-01-03', DATE '2026-01-06', DATE '2026-01-08', 22000, 22102, 280)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 6 AND v.V_id = 'CR-0002' AND ap.A_code = 'A002' AND ar.A_code = 'A003';

INSERT INTO Rental_Table
SELECT Rental_T(3, REF(c), REF(v), REF(ap), REF(ar), DATE '2026-01-04', DATE '2026-01-07', DATE '2026-01-07', 23000, 23103, 180)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 9 AND v.V_id = 'CR-0003' AND ap.A_code = 'A003' AND ar.A_code = 'A004';

INSERT INTO Rental_Table
SELECT Rental_T(4, REF(c), REF(v), REF(ap), REF(ar), DATE '2026-01-05', DATE '2026-01-08', DATE '2026-01-09', 24000, 24104, 275)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 12 AND v.V_id = 'CR-0004' AND ap.A_code = 'A004' AND ar.A_code = 'A005';

INSERT INTO Rental_Table
SELECT Rental_T(5, REF(c), REF(v), REF(ap), REF(ar), DATE '2026-01-06', DATE '2026-01-09', DATE '2026-01-11', 25000, 25105, 385)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 15 AND v.V_id = 'CR-0005' AND ap.A_code = 'A005' AND ar.A_code = 'A006';

INSERT INTO Rental_Table
SELECT Rental_T(6, REF(c), REF(v), REF(ap), REF(ar), DATE '2026-01-07', DATE '2026-01-10', DATE '2026-01-10', 26000, 26106, 240)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 18 AND v.V_id = 'CR-0006' AND ap.A_code = 'A006' AND ar.A_code = 'A007';

INSERT INTO Rental_Table
SELECT Rental_T(7, REF(c), REF(v), REF(ap), REF(ar), DATE '2026-01-08', DATE '2026-01-11', DATE '2026-01-12', 27000, 27107, 357.5)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 1 AND v.V_id = 'CR-0007' AND ap.A_code = 'A007' AND ar.A_code = 'A008';

INSERT INTO Rental_Table
SELECT Rental_T(8, REF(c), REF(v), REF(ap), REF(ar), DATE '2026-01-09', DATE '2026-01-12', DATE '2026-01-14', 28000, 28108, 490)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 4 AND v.V_id = 'CR-0008' AND ap.A_code = 'A008' AND ar.A_code = 'A009';

INSERT INTO Rental_Table
SELECT Rental_T(9, REF(c), REF(v), REF(ap), REF(ar), DATE '2026-01-10', DATE '2026-01-13', DATE '2026-01-13', 29000, 29109, 300)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 7 AND v.V_id = 'CR-0009' AND ap.A_code = 'A009' AND ar.A_code = 'A010';

INSERT INTO Rental_Table
SELECT Rental_T(10, REF(c), REF(v), REF(ap), REF(ar), DATE '2026-01-11', DATE '2026-01-14', DATE '2026-01-15', 30000, 30110, 440)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 10 AND v.V_id = 'CR-0010' AND ap.A_code = 'A010' AND ar.A_code = 'A001';

INSERT INTO Rental_Table
SELECT Rental_T(11, REF(c), REF(v), REF(ap), REF(ar), DATE '2026-03-12', DATE '2026-03-15', DATE '2026-03-17', 31150, 31261, 595)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 13 AND v.V_id = 'CR-0011' AND ap.A_code = 'A001' AND ar.A_code = 'A002';

INSERT INTO Rental_Table
SELECT Rental_T(12, REF(c), REF(v), REF(ap), REF(ar), DATE '2026-03-13', DATE '2026-03-16', DATE '2026-03-16', 32150, 32262, 360)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 16 AND v.V_id = 'CR-0012' AND ap.A_code = 'A002' AND ar.A_code = 'A003';

INSERT INTO Rental_Table
SELECT Rental_T(13, REF(c), REF(v), REF(ap), REF(ar), DATE '2026-03-14', DATE '2026-03-17', DATE '2026-03-18', 33150, 33263, 522.5)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 19 AND v.V_id = 'CR-0013' AND ap.A_code = 'A003' AND ar.A_code = 'A004';

INSERT INTO Rental_Table
SELECT Rental_T(14, REF(c), REF(v), REF(ap), REF(ar), DATE '2026-03-15', DATE '2026-03-18', DATE '2026-03-20', 34150, 34264, 700)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 2 AND v.V_id = 'CR-0014' AND ap.A_code = 'A004' AND ar.A_code = 'A005';

INSERT INTO Rental_Table
SELECT Rental_T(15, REF(c), REF(v), REF(ap), REF(ar), DATE '2026-03-16', DATE '2026-03-19', DATE '2026-03-19', 35150, 35265, 420)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 5 AND v.V_id = 'CR-0015' AND ap.A_code = 'A005' AND ar.A_code = 'A006';

INSERT INTO Rental_Table
SELECT Rental_T(16, REF(c), REF(v), REF(ap), REF(ar), DATE '2026-03-17', DATE '2026-03-20', DATE '2026-03-21', 36150, 36266, 605)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 8 AND v.V_id = 'CR-0016' AND ap.A_code = 'A006' AND ar.A_code = 'A007';

INSERT INTO Rental_Table
SELECT Rental_T(17, REF(c), REF(v), REF(ap), REF(ar), DATE '2026-03-18', DATE '2026-03-21', DATE '2026-03-23', 37150, 37267, 805)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 11 AND v.V_id = 'CR-0017' AND ap.A_code = 'A007' AND ar.A_code = 'A008';

INSERT INTO Rental_Table
SELECT Rental_T(18, REF(c), REF(v), REF(ap), REF(ar), DATE '2026-03-19', DATE '2026-03-22', DATE '2026-03-22', 38150, 38268, 480)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 14 AND v.V_id = 'CR-0018' AND ap.A_code = 'A008' AND ar.A_code = 'A009';

INSERT INTO Rental_Table
SELECT Rental_T(19, REF(c), REF(v), REF(ap), REF(ar), DATE '2026-03-20', DATE '2026-03-23', DATE '2026-03-24', 39150, 39269, 687.5)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 17 AND v.V_id = 'CR-0019' AND ap.A_code = 'A009' AND ar.A_code = 'A010';

INSERT INTO Rental_Table
SELECT Rental_T(20, REF(c), REF(v), REF(ap), REF(ar), DATE '2026-03-21', DATE '2026-03-24', DATE '2026-03-26', 40150, 40270, 910)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 20 AND v.V_id = 'CR-0020' AND ap.A_code = 'A010' AND ar.A_code = 'A001';

INSERT INTO Rental_Table
SELECT Rental_T(21, REF(c), REF(v), REF(ap), REF(ar), DATE '2027-01-02', DATE '2027-01-05', NULL, 21300, NULL, 140)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 3 AND v.V_id = 'CR-0001' AND ap.A_code = 'A001' AND ar.A_code = 'A002';

INSERT INTO Rental_Table
SELECT Rental_T(22, REF(c), REF(v), REF(ap), REF(ar), DATE '2027-01-03', DATE '2027-01-06', NULL, 22300, NULL, 160)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 6 AND v.V_id = 'CR-0002' AND ap.A_code = 'A002' AND ar.A_code = 'A003';

INSERT INTO Rental_Table
SELECT Rental_T(23, REF(c), REF(v), REF(ap), REF(ar), DATE '2027-01-04', DATE '2027-01-07', NULL, 23300, NULL, 180)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 9 AND v.V_id = 'CR-0003' AND ap.A_code = 'A003' AND ar.A_code = 'A004';

INSERT INTO Rental_Table
SELECT Rental_T(24, REF(c), REF(v), REF(ap), REF(ar), DATE '2027-01-05', DATE '2027-01-08', NULL, 24300, NULL, 200)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 12 AND v.V_id = 'CR-0004' AND ap.A_code = 'A004' AND ar.A_code = 'A005';

INSERT INTO Rental_Table
SELECT Rental_T(25, REF(c), REF(v), REF(ap), REF(ar), DATE '2027-01-06', DATE '2027-01-09', NULL, 25300, NULL, 220)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 15 AND v.V_id = 'CR-0005' AND ap.A_code = 'A005' AND ar.A_code = 'A006';

INSERT INTO Rental_Table
SELECT Rental_T(26, REF(c), REF(v), REF(ap), REF(ar), DATE '2027-01-07', DATE '2027-01-10', NULL, 26300, NULL, 240)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 18 AND v.V_id = 'CR-0006' AND ap.A_code = 'A006' AND ar.A_code = 'A007';

INSERT INTO Rental_Table
SELECT Rental_T(27, REF(c), REF(v), REF(ap), REF(ar), DATE '2027-01-08', DATE '2027-01-11', NULL, 27300, NULL, 260)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 1 AND v.V_id = 'CR-0007' AND ap.A_code = 'A007' AND ar.A_code = 'A008';

INSERT INTO Rental_Table
SELECT Rental_T(28, REF(c), REF(v), REF(ap), REF(ar), DATE '2027-01-09', DATE '2027-01-12', NULL, 28300, NULL, 280)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 4 AND v.V_id = 'CR-0008' AND ap.A_code = 'A008' AND ar.A_code = 'A009';

INSERT INTO Rental_Table
SELECT Rental_T(29, REF(c), REF(v), REF(ap), REF(ar), DATE '2027-01-10', DATE '2027-01-13', NULL, 29300, NULL, 300)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 7 AND v.V_id = 'CR-0009' AND ap.A_code = 'A009' AND ar.A_code = 'A010';

INSERT INTO Rental_Table
SELECT Rental_T(30, REF(c), REF(v), REF(ap), REF(ar), DATE '2027-01-11', DATE '2027-01-14', NULL, 30300, NULL, 320)
FROM Client_Table c, Vehicle_Table v, Agency_Table ap, Agency_Table ar
WHERE c.C_id = 10 AND v.V_id = 'CR-0010' AND ap.A_code = 'A010' AND ar.A_code = 'A001';

--Payment_Table :
INSERT INTO Payment_Table
SELECT Payment_T(1, REF(r), DATE '2026-01-03', 96.25, 'CASH')
FROM Rental_Table r WHERE r.R_id = 1;

INSERT INTO Payment_Table
SELECT Payment_T(3, REF(r), DATE '2026-01-04', 140, 'CARD')
FROM Rental_Table r WHERE r.R_id = 2;

INSERT INTO Payment_Table
SELECT Payment_T(4, REF(r), DATE '2026-01-08', 140, 'CARD')
FROM Rental_Table r WHERE r.R_id = 2;

INSERT INTO Payment_Table
SELECT Payment_T(5, REF(r), DATE '2026-01-05', 90, 'TRANSFER')
FROM Rental_Table r WHERE r.R_id = 3;

INSERT INTO Payment_Table
SELECT Payment_T(7, REF(r), DATE '2026-01-06', 137.5, 'CASH')
FROM Rental_Table r WHERE r.R_id = 4;

INSERT INTO Payment_Table
SELECT Payment_T(8, REF(r), DATE '2026-01-09', 137.5, 'CARD')
FROM Rental_Table r WHERE r.R_id = 4;

INSERT INTO Payment_Table
SELECT Payment_T(9, REF(r), DATE '2026-01-07', 192.5, 'CARD')
FROM Rental_Table r WHERE r.R_id = 5;

INSERT INTO Payment_Table
SELECT Payment_T(11, REF(r), DATE '2026-01-08', 120, 'TRANSFER')
FROM Rental_Table r WHERE r.R_id = 6;

INSERT INTO Payment_Table
SELECT Payment_T(12, REF(r), DATE '2026-01-10', 120, 'CARD')
FROM Rental_Table r WHERE r.R_id = 6;

INSERT INTO Payment_Table
SELECT Payment_T(13, REF(r), DATE '2026-01-09', 178.75, 'CASH')
FROM Rental_Table r WHERE r.R_id = 7;

INSERT INTO Payment_Table
SELECT Payment_T(15, REF(r), DATE '2026-01-10', 245, 'CARD')
FROM Rental_Table r WHERE r.R_id = 8;

INSERT INTO Payment_Table
SELECT Payment_T(16, REF(r), DATE '2026-01-14', 245, 'CARD')
FROM Rental_Table r WHERE r.R_id = 8;

INSERT INTO Payment_Table
SELECT Payment_T(17, REF(r), DATE '2026-01-11', 150, 'TRANSFER')
FROM Rental_Table r WHERE r.R_id = 9;

INSERT INTO Payment_Table
SELECT Payment_T(19, REF(r), DATE '2026-01-12', 220, 'CASH')
FROM Rental_Table r WHERE r.R_id = 10;

INSERT INTO Payment_Table
SELECT Payment_T(20, REF(r), DATE '2026-01-15', 220, 'CARD')
FROM Rental_Table r WHERE r.R_id = 10;

INSERT INTO Payment_Table
SELECT Payment_T(21, REF(r), DATE '2026-03-13', 297.5, 'CARD')
FROM Rental_Table r WHERE r.R_id = 11;

INSERT INTO Payment_Table
SELECT Payment_T(23, REF(r), DATE '2026-03-14', 180, 'TRANSFER')
FROM Rental_Table r WHERE r.R_id = 12;

INSERT INTO Payment_Table
SELECT Payment_T(24, REF(r), DATE '2026-03-16', 180, 'CARD')
FROM Rental_Table r WHERE r.R_id = 12;

INSERT INTO Payment_Table
SELECT Payment_T(25, REF(r), DATE '2026-03-15', 261.25, 'CASH')
FROM Rental_Table r WHERE r.R_id = 13;

INSERT INTO Payment_Table
SELECT Payment_T(27, REF(r), DATE '2026-03-16', 350, 'CARD')
FROM Rental_Table r WHERE r.R_id = 14;

INSERT INTO Payment_Table
SELECT Payment_T(28, REF(r), DATE '2026-03-20', 350, 'CARD')
FROM Rental_Table r WHERE r.R_id = 14;

INSERT INTO Payment_Table
SELECT Payment_T(29, REF(r), DATE '2026-03-17', 210, 'TRANSFER')
FROM Rental_Table r WHERE r.R_id = 15;

INSERT INTO Payment_Table
SELECT Payment_T(31, REF(r), DATE '2026-03-18', 302.5, 'CASH')
FROM Rental_Table r WHERE r.R_id = 16;

INSERT INTO Payment_Table
SELECT Payment_T(32, REF(r), DATE '2026-03-21', 302.5, 'CARD')
FROM Rental_Table r WHERE r.R_id = 16;

INSERT INTO Payment_Table
SELECT Payment_T(33, REF(r), DATE '2026-03-19', 402.5, 'CARD')
FROM Rental_Table r WHERE r.R_id = 17;

INSERT INTO Payment_Table
SELECT Payment_T(35, REF(r), DATE '2026-03-20', 240, 'TRANSFER')
FROM Rental_Table r WHERE r.R_id = 18;

INSERT INTO Payment_Table
SELECT Payment_T(36, REF(r), DATE '2026-03-22', 240, 'CARD')
FROM Rental_Table r WHERE r.R_id = 18;

INSERT INTO Payment_Table
SELECT Payment_T(37, REF(r), DATE '2026-03-21', 343.75, 'CASH')
FROM Rental_Table r WHERE r.R_id = 19;

INSERT INTO Payment_Table
SELECT Payment_T(39, REF(r), DATE '2026-03-22', 455, 'CARD')
FROM Rental_Table r WHERE r.R_id = 20;

INSERT INTO Payment_Table
SELECT Payment_T(40, REF(r), DATE '2026-03-26', 455, 'CARD')
FROM Rental_Table r WHERE r.R_id = 20;

INSERT INTO Payment_Table
SELECT Payment_T(41, REF(r), DATE '2027-01-03', 70, 'TRANSFER')
FROM Rental_Table r WHERE r.R_id = 21;

INSERT INTO Payment_Table
SELECT Payment_T(43, REF(r), DATE '2027-01-04', 80, 'CASH')
FROM Rental_Table r WHERE r.R_id = 22;

INSERT INTO Payment_Table
SELECT Payment_T(45, REF(r), DATE '2027-01-05', 90, 'CARD')
FROM Rental_Table r WHERE r.R_id = 23;

INSERT INTO Payment_Table
SELECT Payment_T(47, REF(r), DATE '2027-01-06', 100, 'TRANSFER')
FROM Rental_Table r WHERE r.R_id = 24;

INSERT INTO Payment_Table
SELECT Payment_T(49, REF(r), DATE '2027-01-07', 110, 'CASH')
FROM Rental_Table r WHERE r.R_id = 25;

INSERT INTO Payment_Table
SELECT Payment_T(51, REF(r), DATE '2027-01-08', 120, 'CARD')
FROM Rental_Table r WHERE r.R_id = 26;

INSERT INTO Payment_Table
SELECT Payment_T(53, REF(r), DATE '2027-01-09', 130, 'TRANSFER')
FROM Rental_Table r WHERE r.R_id = 27;

INSERT INTO Payment_Table
SELECT Payment_T(55, REF(r), DATE '2027-01-10', 140, 'CASH')
FROM Rental_Table r WHERE r.R_id = 28;

INSERT INTO Payment_Table
SELECT Payment_T(57, REF(r), DATE '2027-01-11', 150, 'CARD')
FROM Rental_Table r WHERE r.R_id = 29;

INSERT INTO Payment_Table
SELECT Payment_T(59, REF(r), DATE '2027-01-12', 160, 'TRANSFER')
FROM Rental_Table r WHERE r.R_id = 30;

--Maintenance_Table :
INSERT INTO Maintenance_Table
SELECT Maintenance_T(1, REF(v), DATE '2026-06-03', DATE '2026-06-04', 'Repair', 'Routine service record 01', 75)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0001';

INSERT INTO Maintenance_Table
SELECT Maintenance_T(2, REF(v), DATE '2026-06-05', DATE '2026-06-06', 'Inspection', 'Routine service record 02', 100)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0002';

INSERT INTO Maintenance_Table
SELECT Maintenance_T(3, REF(v), DATE '2026-06-07', DATE '2026-06-08', 'Repair', 'Routine service record 03', 125)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0003';

INSERT INTO Maintenance_Table
SELECT Maintenance_T(4, REF(v), DATE '2026-06-09', DATE '2026-06-10', 'Inspection', 'Routine service record 04', 150)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0004';

INSERT INTO Maintenance_Table
SELECT Maintenance_T(5, REF(v), DATE '2026-06-11', DATE '2026-06-12', 'Repair', 'Routine service record 05', 175)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0005';

INSERT INTO Maintenance_Table
SELECT Maintenance_T(6, REF(v), DATE '2026-06-13', DATE '2026-06-14', 'Inspection', 'Routine service record 06', 200)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0006';

INSERT INTO Maintenance_Table
SELECT Maintenance_T(7, REF(v), DATE '2026-06-15', DATE '2026-06-16', 'Repair', 'Routine service record 07', 225)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0007';

INSERT INTO Maintenance_Table
SELECT Maintenance_T(8, REF(v), DATE '2026-06-17', DATE '2026-06-18', 'Inspection', 'Routine service record 08', 250)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0008';

INSERT INTO Maintenance_Table
SELECT Maintenance_T(9, REF(v), DATE '2026-06-19', DATE '2026-06-20', 'Repair', 'Routine service record 09', 275)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0009';

INSERT INTO Maintenance_Table
SELECT Maintenance_T(10, REF(v), DATE '2026-06-21', DATE '2026-06-22', 'Inspection', 'Routine service record 10', 300)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0010';

--DailyRateHistory_Table :
INSERT INTO DailyRateHistory_Table
SELECT DailyRateHistory_T(1, REF(v), 35, DATE '2026-11-14', NULL)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0001';

INSERT INTO DailyRateHistory_Table
SELECT DailyRateHistory_T(2, REF(v), 40, DATE '2026-11-14', NULL)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0002';

INSERT INTO DailyRateHistory_Table
SELECT DailyRateHistory_T(3, REF(v), 45, DATE '2026-11-14', NULL)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0003';

INSERT INTO DailyRateHistory_Table
SELECT DailyRateHistory_T(4, REF(v), 50, DATE '2026-11-14', NULL)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0004';

INSERT INTO DailyRateHistory_Table
SELECT DailyRateHistory_T(5, REF(v), 55, DATE '2026-11-14', NULL)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0005';

INSERT INTO DailyRateHistory_Table
SELECT DailyRateHistory_T(6, REF(v), 60, DATE '2026-11-14', NULL)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0006';

INSERT INTO DailyRateHistory_Table
SELECT DailyRateHistory_T(7, REF(v), 65, DATE '2026-11-14', NULL)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0007';

INSERT INTO DailyRateHistory_Table
SELECT DailyRateHistory_T(8, REF(v), 70, DATE '2026-11-14', NULL)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0008';

INSERT INTO DailyRateHistory_Table
SELECT DailyRateHistory_T(9, REF(v), 75, DATE '2026-11-14', NULL)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0009';

INSERT INTO DailyRateHistory_Table
SELECT DailyRateHistory_T(10, REF(v), 80, DATE '2026-11-14', NULL)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0010';

INSERT INTO DailyRateHistory_Table
SELECT DailyRateHistory_T(11, REF(v), 85, DATE '2026-11-14', NULL)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0011';

INSERT INTO DailyRateHistory_Table
SELECT DailyRateHistory_T(12, REF(v), 90, DATE '2026-11-14', NULL)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0012';

INSERT INTO DailyRateHistory_Table
SELECT DailyRateHistory_T(13, REF(v), 95, DATE '2026-11-14', NULL)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0013';

INSERT INTO DailyRateHistory_Table
SELECT DailyRateHistory_T(14, REF(v), 100, DATE '2026-11-14', NULL)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0014';

INSERT INTO DailyRateHistory_Table
SELECT DailyRateHistory_T(15, REF(v), 105, DATE '2026-11-14', NULL)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0015';

INSERT INTO DailyRateHistory_Table
SELECT DailyRateHistory_T(16, REF(v), 110, DATE '2026-11-14', NULL)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0016';

INSERT INTO DailyRateHistory_Table
SELECT DailyRateHistory_T(17, REF(v), 115, DATE '2026-11-14', NULL)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0017';

INSERT INTO DailyRateHistory_Table
SELECT DailyRateHistory_T(18, REF(v), 120, DATE '2026-11-14', NULL)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0018';

INSERT INTO DailyRateHistory_Table
SELECT DailyRateHistory_T(19, REF(v), 125, DATE '2026-11-14', NULL)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0019';

INSERT INTO DailyRateHistory_Table
SELECT DailyRateHistory_T(20, REF(v), 130, DATE '2026-11-14', NULL)
FROM Vehicle_Table v WHERE v.V_id = 'CR-0020';

COMMIT ;