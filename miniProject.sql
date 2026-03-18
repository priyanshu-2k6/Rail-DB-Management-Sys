--PASSENGER TABLE--

CREATE TABLE passenger (ID int primary key, First_Name varchar(50), Middle_Name varchar(50), Last_Name varchar(50), Gender char, Age int, Mobile_No varchar(50), City varchar(50), State varchar(50), Pin_Code varchar(20));
Insert into passenger VALUES
(1,'Anushka', 'Kumari', 'Gupta', 'F', 20, '9890888666', 'Badarpur', 'Delhi', '110044'),
(2,'Harshita', 'Kumari', 'Prajapati','F','19','9022336760', 'Roshanara', 'Delhi', '110007'),
(3, 'Khyati', 'Kumari', 'Singh','F','19','9022336563', 'Rohini','Delhi', '110087'),
(4,'Geeta', 'Singh', 'Rajan', 'F','22','9024566760', 'Shahadra', 'Haryana', '11054'),
(5, 'Neha', 'Kumari', 'Sood','F','21','9992336760', 'Sarita Vihar', 'Haryana', '156007'),
(6,'Muskaan', 'sharma', 'Ranjan', 'F', '20','9023676760', 'Dwarka', 'Punjab', '113407'),
(7,'Aditi', 'Yadav', 'Pran', 'F', '34','9022336444', 'Lajpat Nagar','Punjab', '114507'),
(8,'Akash', 'Kumar', 'Baghel','M','24','9342336760', 'Nehru place', 'Delhi', '112307'), (9,'Sarthak', 'Sinha', 'Dagar','M','20','8042336760', 'Sangam Vihar', 'Haryana', '101007'),
(10, 'Shiv', 'Kumar', 'Bharti','M','19','9022356112', 'Dwarka', 'Delhi', '110067'),
(11, 'Mihir', 'Krishan', 'Gautam','M','30','9022311883', 'Bareilly', 'UP', '110627'),
(12,'Amit', 'Singh', 'Roshan', 'M','23','8944336760', 'Bareilly', 'UP', '158007');
select * from passenger;


--PAYMENT--
CREATE TABLE Payment (Pay_date varchar(50), Ticket_Id int, Paid_Amt int, ID int, Pay_Desc Varchar(50) );
INSERT INTO Payment VALUES
('23/06/2021', 109900,200, 1, 'UPI '),
('21/05/2020', 109834, 300, 2, 'BY cash'),
('13/02/2020', 106734, 156, 3, 'Net Banking'),
('25/06/2021', 109823,799,4,'UPI'),
('09/08/2019', 109992, 425, 5, 'BY cash'),
('30/04/2020', 107843, 677, 6,'UPI'),
('17/03/2021', 102235, 500, 7, 'Net Banking'),
('20/09/2019', 109978, 200, 8, 'Net Banking'),
('05/02/2020', 105588, 600, 9, 'UPI'),
('29/03/2021', 107823, 300, 10, 'UPI'),
('06/03/2020', 106721, 800, 11, 'BY cash'),
('05/04/2021', 102344, 500, 12, 'UPI');
SELECT * FROM Payment;

--TRAIN--
CREATE TABLE Train(Train_Name varchar(50), Train_No int primary key, Train_Desc varchar(50), Destination varchar(50), Arrival_Time varchar(50), Capacity int);
INSERT INTO Train VALUES
('Ashram Express', 1021, 'Third Class', 'Kolkata', '21:30:00', 700),
('Shatabdi Express', 1089, 'First Class', 'Allahabad', '16:30:00', 600),
('Harijan Express', 1290, 'Second Class', 'Madhya Pradesh', '13:00:00', 3600),
('Jammu Mail Express', 1345, 'Third Class', 'Madras', '22:00:00', 2500),
('Delhi Jaipur Double Decker', 1234, 'Third Class', 'Jaipur', '22:45:00', 800),
('Jaipur Delhi Double Decker', 1453, 'Third Class', 'Patna', '09:30:00', 800),
('Delhi Chandigarh Shatabdi', 1678, 'Second Class', 'Chandigarh', '20:30:00', 1200),
('Chandigarh Delhi Shatabdi', 1276,'First Class', 'Jammu Kashmir', '14:00:00', 1200),
('Ashram Express', 3121, 'Third Class', 'Lucknow', '05:15:00', 700),
('Frontier Express', 4563, 'Second Class', 'Rajasthan', '16:00:00', 800),
('Frontier Express', 5678, 'First Class', 'Delhi', '10:00:00', 800),
('Rajdhani Express', 3232, 'Second Class', 'Mumbai', '09:00:00', 2300);
select * from train;

--STATION--
CREATE TABLE Station (Train_No int, Station_No varchar(50) primary key, Name varchar(50), Arrival_Time varchar(50), Hault varchar(50), Departure varchar(50));
INSERT INTO Station VALUES
(1678, 101, 'Chandigarh','10:00:00', '00:00:30', '22:05:00'),
(5678, 120, 'Delhi', '20:40:00', '00:00:10', '18:00:00'),
(1234, 371, 'Jaipur','01:00:00','00:00:25','10:00:00'),
(3121, 230, 'Lucknow', '18:00:00', '00:00:35','03:05:00'),
(3232, 123, 'Mumbai','10:00:00', '00:00:28','18:00:00'),
(1089, 110, 'Allahbad', '10:35:00','00:00:35','22:18:00'),
(1021, 126, 'Kolkata', '10:05:00','00:00:20','18:55:00'),
(1453, 119, 'Patna','15:00:00', '00:00:10','20:00:00'),
(1345, 220, 'Madras','18:00:00', '00:00:30','18:00:00'),
(1276,189, 'Jammu Kashair', '19:55:00', '00:00:10','11:20:00'),
(4563,773, 'Rajasthan','01:45:00', '00:00:25','12:00:00'),
(1290,171, 'Madhya Pradesh','15:00:00','00:00:15','10:00:00');
select * from station;

--TICKET--
CREATE TABLE Ticket (Ticket_Id int primary key, Name varchar(50), Ticket_Price int, PNR_No varchar, Train_No int, ID int);
INSERT INTO Ticket VALUES
(109900, 'Chandigarh', 200, '2346712891', 1678, 1),
(109834, 'Delhi', 300, '4566278123', 5678, 2),
(106734, 'Jaipur', 156, '3467345672', 1234, 3),
(109823, 'Lucknow', 799, '7635423112', 3121, 4),
(109992, 'Mumbai', 425, '5467345689', 3232, 5),
(107843, 'Allahabad', 677, '7823456129', 1089, 6),
(102235, 'Kolkata', 500, '8945323127', 1021, 7),
(109978, 'Patna', 200, '9823415643', 1453, 8),
(105588, 'Madras', 600, '6723412453', 1345, 9),
(107823, 'Jammu Kashmir', 300, '2341237845', 1276, 10),
(106721, 'Rajasthan', 800, '7448545324', 4563, 11),
(102344, 'Madhya Pradesh', 500, '5634234891', 1290, 12);
SELECT * FROM Ticket;
drop table ticket;
drop table train;
--TICKET STATUS--
CREATE TABLE Ticket_Status (Ticket_Id int primary key, Confirmed varchar(50), RAC varchar(50), Waiting varchar(50), ID int);
INSERT INTO Ticket_Status VALUES(109900, 'Yes','No', 'No', 1),
(109834,'No', 'Yes','No',2),
(106734,'No', 'Yes', 'No',3),
(109823, 'No','No', 'Yes',4),
(109992, 'Yes', 'No', 'No',5),
(107843, 'No', 'No', 'Yes',6),
(102235, 'No', 'Yes', 'No',7),
(109978, 'Yes', 'No','No',8),
(105588,'No', 'No', 'Yes',9),
(107823, 'Yes', 'No','No',10),
(106721, 'No', 'Yes', 'No', 11),
(102344,'Yes', 'No', 'No',12);
select * from Ticket_Status;

--RELATIONAL TABLES--
CREATE TABLE Shows (Ticket_Id int NOT NULL, ID int NOT NULL, FOREIGN KEY (Ticket_Id) REFERENCES Ticket(Ticket_Id), FOREIGN KEY (Ticket_Id) REFERENCES Ticket_Status(Ticket_Id));
INSERT INTO Shows VALUES
(109900,1),
(109834,2),
(106734,3),	
(109823,4),
(109992,5),
(107843,6),
(102235,7),
(109978,8),
(105588,9),
(107823,10),
(106721,11),
(102344,12);
SELECT * FROM Shows;
drop table shows;


CREATE TABLE Travels_In (
    ID INT NOT NULL,
    Train_No INT NOT NULL,
    PRIMARY KEY (ID, Train_No),
    FOREIGN KEY (ID) REFERENCES passenger(ID),
    FOREIGN KEY (Train_No) REFERENCES Train(Train_No)
);
INSERT INTO Travels_In VALUES
(1, 1678),
(2, 5678),
(3, 1234),
(4, 3121),
(5, 3232),
(6, 1089),
(7, 1021),
(8, 1453),
(9, 1345),
(10, 1276),
(11, 4563),
(12, 1290);
select * from travels_in;

CREATE TABLE Books_Cancels (
  Passenger_ID int NOT NULL,
  City_Name varchar(50) NOT NULL,
  Ticket_ID int NOT NULL,
  FOREIGN KEY (Passenger_ID) REFERENCES passenger(ID),
  FOREIGN KEY (Ticket_ID) REFERENCES Ticket(Ticket_ID)
);
INSERT INTO Books_Cancels VALUES
(1, 'Chandigarh', 109900),
(2, 'Delhi', 109834),
(3, 'Jaipur', 106734),
(4, 'Lucknow', 109823),
(5, 'Mumbai', 109992),
(6, 'Allahabad', 107843),
(7, 'Kolkata', 102235),
(8, 'Patna', 109978),
(9, 'Madras', 105588),
(10, 'Jammu Kashmir', 107823),
(11, 'Rajasthan', 106721),
(12, 'Madhya Pradesh', 102344);
select * from books_cancels;


CREATE TABLE Reaches (Train_No int,
Arrival_Time varchar(50),
FOREIGN KEY(Train_No) REFERENCES Train(Train_No));
INSERT INTO Reaches VALUES
(1021, '20:40:00'),
(1089, '01:00:00'),
(1290, '18:00:00'),
(1345, '10:00:00'),
(1234, '10:35:00'),
(1453, '10:05:00'),
(1678, '15:00:00'),
(1276, '18:00:00'),
(3121, '19:55:00'),
(4563, '01:45:00');

SELECT * FROM Reaches;


CREATE TABLE Start (Train_No int,
Arrival_Time varchar(50),
FOREIGN KEY(Train_No) REFERENCES Train(Train_No));
INSERT INTO Start VALUES
(1678, '10:00:00'),
(1021, '20:40:00'),
(1089, '01:00:00'),
(1290, '18:00:00'),
(1345, '10:00:00'),
(1234, '10:05:00'),
(1453, '18:00:00'),
(1276, '19:55:00'),
(3121, '01:45:00'),
(4563, '15:00:00');

SELECT * FROM Start;


--RELATIONAL QUERIES--
SELECT Arrival_Time FROM Start
INTERSECT
SELECT Arrival_Time FROM Reaches;

SELECT Arrival_Time FROM Start
UNION
SELECT Arrival_Time FROM Reaches;

--SET DIFFERENCE--
SELECT Train_No
FROM Train
WHERE Train_No NOT IN (
    SELECT Train_No FROM Reaches
);


SELECT *
FROM Payment
WHERE Paid_Amt > 200
  AND Pay_Desc = 'UPI';


SELECT Train_Name, Destination
FROM Train
WHERE Train_Name = 'Frontier Express';


SELECT * FROM Train AS Train_Info;

INSERT INTO passenger VALUES(13, 'Soham', 'Singh', 'Kundu', 'M', '25','8944336564', 'Geeta Colony', 'Delhi', '158043');
SELECT * FROM passenger;

INSERT INTO Train VALUES
('Rajgir Express', 1034, 'Third Class', 'New Delhi', '21:23:45', 625);
SELECT * FROM Train;

UPDATE passenger set Middle_Name='Sharma' where ID = 4
UPDATE passenger set
Mobile_no='9834256148' WHERE ID = 6
select * FROM passenger;

DELETE FROM Payment WHERE ID='10';
SELECT * FROM Payment;



--ALTER--
ALTER Table Train ADD COLUMN AC_Type Varchar(50);
UPDATE Train set AC_Type='AC' where Train_No='1021';
UPDATE Train set AC_Type='NON-AC' where Train_No='1089';
UPDATE Train set AC_Type='AC' where Train_No='1290';
UPDATE Train set AC_Type='AC' where Train_No='1345';
UPDATE Train set AC_Type='NON-AC' where Train_No='1234';
UPDATE Train set AC_Type='AC' where Train_No='1453';
UPDATE Train set AC_Type='AC' where Train_No='1678';
UPDATE Train set AC_Type='NON-AC' where Train_No='1276';
UPDATE Train set AC_Type='AC' where Train_No='3121';
UPDATE Train set AC_Type='NON-AC' where Train_No='4563';
UPDATE Train set AC_Type='AC' where Train_No='5678';
UPDATE Train set AC_Type='NON-AC' where Train_No='3232';
UPDATE Train set AC_Type= 'AC' where Train_No= '1034';
SELECT * FROM Train;


--SIMPLE QUERIES--

SELECT
AVG(Paid_Amt)
FROM Payment;


SELECT
MAX(Capacity)
FROM Train;


SELECT
MIN(Capacity)
FROM Train;
