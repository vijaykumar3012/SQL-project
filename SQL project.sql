create database ridesharingdb
use ridesharingdb

CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    gender VARCHAR(10),
    created_at DATETIME
);

CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    phone VARCHAR(15),
    license_number VARCHAR(50),
    experience_years INT,
    rating DECIMAL(2,1)
);

CREATE TABLE Vehicles (
    vehicle_id INT PRIMARY KEY AUTO_INCREMENT,
    driver_id INT,
    vehicle_type VARCHAR(50),
    vehicle_model VARCHAR(50),
    vehicle_number VARCHAR(20),
    capacity INT,
    FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id)
);

CREATE TABLE Locations (
    location_id INT PRIMARY KEY AUTO_INCREMENT,
    city VARCHAR(50),
    area VARCHAR(100),
    pincode VARCHAR(10)
);

CREATE TABLE Rides (
    ride_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    driver_id INT,
    vehicle_id INT,
    pickup_location INT,
    drop_location INT,
    ride_date DATETIME,
    ride_status VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id),
    FOREIGN KEY (vehicle_id) REFERENCES Vehicles(vehicle_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    ride_id INT,
    amount DECIMAL(10,2),
    payment_method VARCHAR(50),
    payment_status VARCHAR(50),
    FOREIGN KEY (ride_id) REFERENCES Rides(ride_id)
);

CREATE TABLE Ratings (
    rating_id INT PRIMARY KEY AUTO_INCREMENT,
    ride_id INT,
    user_id INT,
    driver_id INT,
    rating INT,
    comments TEXT,
    FOREIGN KEY (ride_id) REFERENCES Rides(ride_id)
);

CREATE TABLE Ride_Cancellations (
    cancellation_id INT PRIMARY KEY AUTO_INCREMENT,
    ride_id INT,
    cancelled_by VARCHAR(50),
    reason TEXT,
    cancellation_time DATETIME,
    FOREIGN KEY (ride_id) REFERENCES Rides(ride_id)
);

CREATE TABLE Driver_Availability (
    availability_id INT PRIMARY KEY AUTO_INCREMENT,
    driver_id INT,
    available_status BOOLEAN,
    last_updated DATETIME,
    FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id)
);

CREATE TABLE Promotions (
    promo_id INT PRIMARY KEY AUTO_INCREMENT,
    promo_code VARCHAR(50),
    discount_percent INT,
    expiry_date DATE
);

CREATE TABLE Ride_Promotions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    ride_id INT,
    promo_id INT,
    FOREIGN KEY (ride_id) REFERENCES Rides(ride_id),
    FOREIGN KEY (promo_id) REFERENCES Promotions(promo_id)
);

CREATE TABLE Support_Tickets (
    ticket_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    ride_id INT,
    issue_description TEXT,
    status VARCHAR(50),
    created_at DATETIME,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Driver_Earnings (
    earning_id INT PRIMARY KEY AUTO_INCREMENT,
    driver_id INT,
    ride_id INT,
    amount DECIMAL(10,2),
    earning_date DATE,
    FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id)
);

CREATE TABLE Ride_Tracking (
    tracking_id INT PRIMARY KEY AUTO_INCREMENT,
    ride_id INT,
    latitude DECIMAL(10,6),
    longitude DECIMAL(10,6),
    tracking_time DATETIME,
    FOREIGN KEY (ride_id) REFERENCES Rides(ride_id)
);

CREATE TABLE Feedback (
    feedback_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    message TEXT,
    submitted_at DATETIME,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

INSERT INTO Users (name, email, phone, gender, created_at) VALUES
('Arun Kumar','arun1@gmail.com','9876543210','Male','2024-01-01 10:00:00'),
('Priya Sharma','priya2@gmail.com','9876543211','Female','2024-01-02 11:00:00'),
('Rahul Verma','rahul3@gmail.com','9876543212','Male','2024-01-03 12:00:00'),
('Sneha Reddy','sneha4@gmail.com','9876543213','Female','2024-01-04 09:30:00'),
('Vikram Singh','vikram5@gmail.com','9876543214','Male','2024-01-05 08:45:00'),
('Anjali Gupta','anjali6@gmail.com','9876543215','Female','2024-01-06 07:50:00'),
('Karan Mehta','karan7@gmail.com','9876543216','Male','2024-01-07 10:10:00'),
('Pooja Nair','pooja8@gmail.com','9876543217','Female','2024-01-08 11:25:00'),
('Amit Patel','amit9@gmail.com','9876543218','Male','2024-01-09 12:40:00'),
('Divya Iyer','divya10@gmail.com','9876543219','Female','2024-01-10 09:20:00'),

('Rohit Sharma','rohit11@gmail.com','9876543220','Male','2024-01-11 10:00:00'),
('Neha Kapoor','neha12@gmail.com','9876543221','Female','2024-01-12 11:15:00'),
('Suresh Babu','suresh13@gmail.com','9876543222','Male','2024-01-13 08:55:00'),
('Meena Das','meena14@gmail.com','9876543223','Female','2024-01-14 09:45:00'),
('Raj Malhotra','raj15@gmail.com','9876543224','Male','2024-01-15 07:30:00'),
('Kavita Joshi','kavita16@gmail.com','9876543225','Female','2024-01-16 06:50:00'),
('Manoj Kumar','manoj17@gmail.com','9876543226','Male','2024-01-17 11:40:00'),
('Asha Nair','asha18@gmail.com','9876543227','Female','2024-01-18 12:10:00'),
('Deepak Singh','deepak19@gmail.com','9876543228','Male','2024-01-19 08:20:00'),
('Lakshmi Devi','lakshmi20@gmail.com','9876543229','Female','2024-01-20 09:35:00'),

('Vivek Jain','vivek21@gmail.com','9876543230','Male','2024-01-21 10:50:00'),
('Shalini Rao','shalini22@gmail.com','9876543231','Female','2024-01-22 11:10:00'),
('Tarun Arora','tarun23@gmail.com','9876543232','Male','2024-01-23 07:15:00'),
('Nisha Verma','nisha24@gmail.com','9876543233','Female','2024-01-24 06:40:00'),
('Ramesh Gupta','ramesh25@gmail.com','9876543234','Male','2024-01-25 08:05:00'),
('Sunita Sharma','sunita26@gmail.com','9876543235','Female','2024-01-26 09:00:00'),
('Ajay Singh','ajay27@gmail.com','9876543236','Male','2024-01-27 10:30:00'),
('Rekha Patel','rekha28@gmail.com','9876543237','Female','2024-01-28 11:55:00'),
('Naveen Kumar','naveen29@gmail.com','9876543238','Male','2024-01-29 07:45:00'),
('Pallavi Reddy','pallavi30@gmail.com','9876543239','Female','2024-01-30 06:35:00'),

('Sanjay Mishra','sanjay31@gmail.com','9876543240','Male','2024-02-01 08:50:00'),
('Geeta Nair','geeta32@gmail.com','9876543241','Female','2024-02-02 09:40:00'),
('Ashok Kumar','ashok33@gmail.com','9876543242','Male','2024-02-03 10:15:00'),
('Anita Desai','anita34@gmail.com','9876543243','Female','2024-02-04 11:35:00'),
('Ravi Teja','ravi35@gmail.com','9876543244','Male','2024-02-05 12:05:00'),
('Bhavna Shah','bhavna36@gmail.com','9876543245','Female','2024-02-06 08:10:00'),
('Gopal Verma','gopal37@gmail.com','9876543246','Male','2024-02-07 07:20:00'),
('Kiran Rao','kiran38@gmail.com','9876543247','Female','2024-02-08 06:55:00'),
('Prakash Iyer','prakash39@gmail.com','9876543248','Male','2024-02-09 09:25:00'),
('Sita Devi','sita40@gmail.com','9876543249','Female','2024-02-10 10:45:00'),

('Harish Kumar','harish41@gmail.com','9876543250','Male','2024-02-11 11:05:00'),
('Anu Joseph','anu42@gmail.com','9876543251','Female','2024-02-12 12:20:00'),
('Karthik Reddy','karthik43@gmail.com','9876543252','Male','2024-02-13 08:30:00'),
('Deepa Menon','deepa44@gmail.com','9876543253','Female','2024-02-14 07:40:00'),
('Varun Gupta','varun45@gmail.com','9876543254','Male','2024-02-15 06:50:00'),
('Shruti Kapoor','shruti46@gmail.com','9876543255','Female','2024-02-16 09:10:00'),
('Mahesh Babu','mahesh47@gmail.com','9876543256','Male','2024-02-17 10:20:00'),
('Ritu Sharma','ritu48@gmail.com','9876543257','Female','2024-02-18 11:30:00'),
('Siddharth Jain','sid49@gmail.com','9876543258','Male','2024-02-19 12:40:00'),
('Poonam Singh','poonam50@gmail.com','9876543259','Female','2024-02-20 08:15:00');
SELECT * FROM USERS

INSERT INTO Drivers (name, phone, license_number, experience_years, rating) VALUES
('Ramesh Kumar','9000000001','DL1001',5,4.5),
('Suresh Patel','9000000002','DL1002',6,4.2),
('Manoj Singh','9000000003','DL1003',4,4.0),
('Rajesh Sharma','9000000004','DL1004',7,4.7),
('Anil Kumar','9000000005','DL1005',3,3.9),
('Vijay Verma','9000000006','DL1006',8,4.8),
('Sunil Gupta','9000000007','DL1007',5,4.1),
('Karthik Reddy','9000000008','DL1008',4,4.3),
('Praveen Nair','9000000009','DL1009',6,4.6),
('Ajay Mehta','9000000010','DL1010',7,4.4),

('Deepak Singh','9000000011','DL1011',5,4.2),
('Rahul Yadav','9000000012','DL1012',3,3.8),
('Mahesh Babu','9000000013','DL1013',9,4.9),
('Naveen Kumar','9000000014','DL1014',4,4.0),
('Ravi Teja','9000000015','DL1015',6,4.5),
('Sanjay Mishra','9000000016','DL1016',5,4.3),
('Arjun Das','9000000017','DL1017',2,3.7),
('Kiran Rao','9000000018','DL1018',3,4.1),
('Gopal Verma','9000000019','DL1019',7,4.6),
('Harish Patel','9000000020','DL1020',6,4.4),

('Ashok Kumar','9000000021','DL1021',8,4.7),
('Rohit Sharma','9000000022','DL1022',5,4.2),
('Siddharth Jain','9000000023','DL1023',4,4.0),
('Varun Gupta','9000000024','DL1024',3,3.9),
('Amit Patel','9000000025','DL1025',6,4.5),
('Tarun Arora','9000000026','DL1026',7,4.6),
('Vivek Jain','9000000027','DL1027',5,4.3),
('Prakash Iyer','9000000028','DL1028',4,4.1),
('Nitin Sharma','9000000029','DL1029',3,3.8),
('Rakesh Singh','9000000030','DL1030',6,4.4),

('Bharath Kumar','9000000031','DL1031',5,4.2),
('Chandan Das','9000000032','DL1032',4,4.0),
('Devendra Yadav','9000000033','DL1033',7,4.7),
('Ganesh Nair','9000000034','DL1034',6,4.5),
('Hari Prasad','9000000035','DL1035',3,3.9),
('Imran Khan','9000000036','DL1036',8,4.8),
('Jagdish Patel','9000000037','DL1037',5,4.1),
('Kamal Verma','9000000038','DL1038',4,4.0),
('Lokesh Gupta','9000000039','DL1039',6,4.3),
('Madan Singh','9000000040','DL1040',7,4.6),

('Naresh Kumar','9000000041','DL1041',5,4.2),
('Om Prakash','9000000042','DL1042',4,4.1),
('Pankaj Sharma','9000000043','DL1043',3,3.8),
('Qadir Hussain','9000000044','DL1044',6,4.4),
('Ravi Kumar','9000000045','DL1045',7,4.5),
('Sanjiv Mehta','9000000046','DL1046',5,4.3),
('Tushar Jain','9000000047','DL1047',4,4.0),
('Umesh Patel','9000000048','DL1048',3,3.9),
('Vinod Yadav','9000000049','DL1049',6,4.2),
('Yogesh Gupta','9000000050','DL1050',8,4.7);
SELECT *FROM DRIVERS

INSERT INTO Vehicles (driver_id, vehicle_type, vehicle_model, vehicle_number, capacity) VALUES
(1,'Car','Swift','TN01AB1001',4),
(2,'Car','Hyundai i20','TN01AB1002',4),
(3,'Car','Toyota Etios','TN01AB1003',4),
(4,'Car','Honda City','TN01AB1004',4),
(5,'Car','Maruti Dzire','TN01AB1005',4),
(6,'Car','Kia Seltos','TN01AB1006',4),
(7,'Car','Hyundai Verna','TN01AB1007',4),
(8,'Car','Toyota Innova','TN01AB1008',6),
(9,'Car','Mahindra XUV300','TN01AB1009',4),
(10,'Car','Tata Nexon','TN01AB1010',4),

(11,'Bike','Honda Activa','TN01AB1011',2),
(12,'Bike','TVS Jupiter','TN01AB1012',2),
(13,'Bike','Bajaj Pulsar','TN01AB1013',2),
(14,'Bike','Hero Splendor','TN01AB1014',2),
(15,'Bike','Yamaha FZ','TN01AB1015',2),
(16,'Bike','Royal Enfield','TN01AB1016',2),
(17,'Bike','TVS Apache','TN01AB1017',2),
(18,'Bike','Bajaj Avenger','TN01AB1018',2),
(19,'Bike','Hero Glamour','TN01AB1019',2),
(20,'Bike','Honda Shine','TN01AB1020',2),

(21,'Car','Toyota Fortuner','TN01AB1021',6),
(22,'Car','MG Hector','TN01AB1022',5),
(23,'Car','Skoda Rapid','TN01AB1023',4),
(24,'Car','Volkswagen Polo','TN01AB1024',4),
(25,'Car','Renault Kwid','TN01AB1025',4),
(26,'Car','Hyundai Creta','TN01AB1026',5),
(27,'Car','Tata Punch','TN01AB1027',4),
(28,'Car','Mahindra Thar','TN01AB1028',4),
(29,'Car','Toyota Glanza','TN01AB1029',4),
(30,'Car','Honda Amaze','TN01AB1030',4),

(31,'Auto','Bajaj RE','TN01AB1031',3),
(32,'Auto','Piaggio Ape','TN01AB1032',3),
(33,'Auto','Mahindra Alfa','TN01AB1033',3),
(34,'Auto','Atul Auto','TN01AB1034',3),
(35,'Auto','Bajaj Compact','TN01AB1035',3),
(36,'Auto','Piaggio Ape Xtra','TN01AB1036',3),
(37,'Auto','Mahindra Treo','TN01AB1037',3),
(38,'Auto','Bajaj Maxima','TN01AB1038',3),
(39,'Auto','Atul Shakti','TN01AB1039',3),
(40,'Auto','Mahindra Alfa Plus','TN01AB1040',3),

(41,'Car','Hyundai Santro','TN01AB1041',4),
(42,'Car','Maruti Alto','TN01AB1042',4),
(43,'Car','Toyota Camry','TN01AB1043',4),
(44,'Car','Honda Civic','TN01AB1044',4),
(45,'Car','Mahindra Scorpio','TN01AB1045',6),
(46,'Car','Tata Harrier','TN01AB1046',5),
(47,'Car','Kia Sonet','TN01AB1047',4),
(48,'Car','Skoda Kushaq','TN01AB1048',5),
(49,'Car','Volkswagen Virtus','TN01AB1049',4),
(50,'Car','Toyota Urban Cruiser','TN01AB1050',5);
SELECT * FROM VEHICLES

INSERT INTO Locations (city, area, pincode) VALUES
('Chennai','T Nagar','600017'),
('Chennai','Anna Nagar','600040'),
('Chennai','Velachery','600042'),
('Chennai','Adyar','600020'),
('Chennai','Tambaram','600045'),
('Chennai','Porur','600116'),
('Chennai','Guindy','600032'),
('Chennai','Perambur','600011'),
('Chennai','Egmore','600008'),
('Chennai','Kodambakkam','600024'),

('Bangalore','Whitefield','560066'),
('Bangalore','Indiranagar','560038'),
('Bangalore','BTM Layout','560076'),
('Bangalore','Electronic City','560100'),
('Bangalore','Yelahanka','560064'),
('Bangalore','Marathahalli','560037'),
('Bangalore','Jayanagar','560041'),
('Bangalore','Malleshwaram','560003'),
('Bangalore','Rajajinagar','560010'),
('Bangalore','Hebbal','560024'),

('Hyderabad','Banjara Hills','500034'),
('Hyderabad','Jubilee Hills','500033'),
('Hyderabad','Gachibowli','500032'),
('Hyderabad','Madhapur','500081'),
('Hyderabad','Secunderabad','500003'),
('Hyderabad','Begumpet','500016'),
('Hyderabad','Kukatpally','500072'),
('Hyderabad','Ameerpet','500038'),
('Hyderabad','Hitech City','500081'),
('Hyderabad','Dilsukhnagar','500060'),

('Mumbai','Andheri','400053'),
('Mumbai','Bandra','400050'),
('Mumbai','Borivali','400092'),
('Mumbai','Dadar','400014'),
('Mumbai','Goregaon','400062'),
('Mumbai','Malad','400064'),
('Mumbai','Powai','400076'),
('Mumbai','Kurla','400070'),
('Mumbai','Chembur','400071'),
('Mumbai','Colaba','400005'),

('Delhi','Connaught Place','110001'),
('Delhi','Karol Bagh','110005'),
('Delhi','Rohini','110085'),
('Delhi','Dwarka','110075'),
('Delhi','Saket','110017'),
('Delhi','Lajpat Nagar','110024'),
('Delhi','Janakpuri','110058'),
('Delhi','Pitampura','110034'),
('Delhi','Vasant Kunj','110070'),
('Delhi','Chandni Chowk','110006');
SELECT *FROM LOCATIONS

INSERT INTO Rides (user_id, driver_id, vehicle_id, pickup_location, drop_location, ride_date, ride_status) VALUES
(1,1,1,1,2,'2024-03-01 08:30:00','Completed'),
(2,2,2,3,4,'2024-03-01 09:00:00','Completed'),
(3,3,3,5,6,'2024-03-01 09:30:00','Completed'),
(4,4,4,7,8,'2024-03-01 10:00:00','Completed'),
(5,5,5,9,10,'2024-03-01 10:30:00','Completed'),
(6,6,6,11,12,'2024-03-01 11:00:00','Completed'),
(7,7,7,13,14,'2024-03-01 11:30:00','Completed'),
(8,8,8,15,16,'2024-03-01 12:00:00','Completed'),
(9,9,9,17,18,'2024-03-01 12:30:00','Completed'),
(10,10,10,19,20,'2024-03-01 13:00:00','Completed'),

(11,11,11,21,22,'2024-03-02 08:15:00','Completed'),
(12,12,12,23,24,'2024-03-02 08:45:00','Completed'),
(13,13,13,25,26,'2024-03-02 09:15:00','Completed'),
(14,14,14,27,28,'2024-03-02 09:45:00','Completed'),
(15,15,15,29,30,'2024-03-02 10:15:00','Completed'),
(16,16,16,31,32,'2024-03-02 10:45:00','Completed'),
(17,17,17,33,34,'2024-03-02 11:15:00','Completed'),
(18,18,18,35,36,'2024-03-02 11:45:00','Completed'),
(19,19,19,37,38,'2024-03-02 12:15:00','Completed'),
(20,20,20,39,40,'2024-03-02 12:45:00','Completed'),

(21,21,21,41,42,'2024-03-03 08:30:00','Completed'),
(22,22,22,43,44,'2024-03-03 09:00:00','Completed'),
(23,23,23,45,46,'2024-03-03 09:30:00','Completed'),
(24,24,24,47,48,'2024-03-03 10:00:00','Completed'),
(25,25,25,49,50,'2024-03-03 10:30:00','Completed'),
(26,26,26,2,3,'2024-03-03 11:00:00','Completed'),
(27,27,27,4,5,'2024-03-03 11:30:00','Completed'),
(28,28,28,6,7,'2024-03-03 12:00:00','Completed'),
(29,29,29,8,9,'2024-03-03 12:30:00','Completed'),
(30,30,30,10,11,'2024-03-03 13:00:00','Completed'),

(31,31,31,12,13,'2024-03-04 08:20:00','Completed'),
(32,32,32,14,15,'2024-03-04 08:50:00','Completed'),
(33,33,33,16,17,'2024-03-04 09:20:00','Completed'),
(34,34,34,18,19,'2024-03-04 09:50:00','Completed'),
(35,35,35,20,21,'2024-03-04 10:20:00','Completed'),
(36,36,36,22,23,'2024-03-04 10:50:00','Completed'),
(37,37,37,24,25,'2024-03-04 11:20:00','Completed'),
(38,38,38,26,27,'2024-03-04 11:50:00','Completed'),
(39,39,39,28,29,'2024-03-04 12:20:00','Completed'),
(40,40,40,30,31,'2024-03-04 12:50:00','Completed'),

(41,41,41,32,33,'2024-03-05 08:10:00','Completed'),
(42,42,42,34,35,'2024-03-05 08:40:00','Completed'),
(43,43,43,36,37,'2024-03-05 09:10:00','Completed'),
(44,44,44,38,39,'2024-03-05 09:40:00','Completed'),
(45,45,45,40,41,'2024-03-05 10:10:00','Completed'),
(46,46,46,42,43,'2024-03-05 10:40:00','Completed'),
(47,47,47,44,45,'2024-03-05 11:10:00','Completed'),
(48,48,48,46,47,'2024-03-05 11:40:00','Completed'),
(49,49,49,48,49,'2024-03-05 12:10:00','Completed'),
(50,50,50,1,3,'2024-03-05 12:40:00','Completed');
SELECT * FROM  RIDES

INSERT INTO Payments (ride_id, amount, payment_method, payment_status) VALUES
(1,250,'UPI','Completed'),
(2,180,'Cash','Completed'),
(3,320,'Card','Completed'),
(4,150,'UPI','Completed'),
(5,275,'Wallet','Completed'),
(6,400,'Card','Completed'),
(7,210,'UPI','Completed'),
(8,350,'Cash','Completed'),
(9,190,'Wallet','Completed'),
(10,420,'UPI','Completed'),

(11,260,'Card','Completed'),
(12,175,'UPI','Completed'),
(13,310,'Cash','Completed'),
(14,220,'Wallet','Completed'),
(15,280,'UPI','Completed'),
(16,330,'Card','Completed'),
(17,200,'Cash','Completed'),
(18,410,'UPI','Completed'),
(19,290,'Wallet','Completed'),
(20,360,'Card','Completed'),

(21,240,'UPI','Completed'),
(22,195,'Cash','Completed'),
(23,315,'Card','Completed'),
(24,170,'Wallet','Completed'),
(25,260,'UPI','Completed'),
(26,340,'Card','Completed'),
(27,210,'UPI','Completed'),
(28,375,'Cash','Completed'),
(29,230,'Wallet','Completed'),
(30,410,'UPI','Completed'),

(31,255,'Card','Completed'),
(32,180,'UPI','Completed'),
(33,300,'Cash','Completed'),
(34,215,'Wallet','Completed'),
(35,285,'UPI','Completed'),
(36,350,'Card','Completed'),
(37,205,'Cash','Completed'),
(38,420,'UPI','Completed'),
(39,295,'Wallet','Completed'),
(40,365,'Card','Completed'),

(41,245,'UPI','Completed'),
(42,190,'Cash','Completed'),
(43,305,'Card','Completed'),
(44,175,'Wallet','Completed'),
(45,265,'UPI','Completed'),
(46,335,'Card','Completed'),
(47,215,'Cash','Completed'),
(48,390,'UPI','Completed'),
(49,250,'Wallet','Completed'),
(50,430,'Card','Completed');
SELECT * FROM PAYMENTS

INSERT INTO Ratings (ride_id, user_id, driver_id, rating, comments) VALUES
(1,1,1,5,'Excellent ride'),
(2,2,2,4,'Good driver'),
(3,3,3,5,'Very comfortable ride'),
(4,4,4,3,'Average service'),
(5,5,5,4,'Smooth journey'),
(6,6,6,5,'Driver was polite'),
(7,7,7,4,'Good experience'),
(8,8,8,5,'Very professional driver'),
(9,9,9,3,'Okay ride'),
(10,10,10,4,'Nice service'),

(11,11,11,5,'Excellent driver'),
(12,12,12,4,'Comfortable ride'),
(13,13,13,5,'Very good experience'),
(14,14,14,3,'Average ride'),
(15,15,15,4,'Good driving'),
(16,16,16,5,'Friendly driver'),
(17,17,17,4,'Good trip'),
(18,18,18,5,'Great ride'),
(19,19,19,3,'Normal service'),
(20,20,20,4,'Nice driver'),

(21,21,21,5,'Excellent journey'),
(22,22,22,4,'Good behavior'),
(23,23,23,5,'Comfortable travel'),
(24,24,24,3,'Average trip'),
(25,25,25,4,'Good ride'),
(26,26,26,5,'Very smooth ride'),
(27,27,27,4,'Driver was helpful'),
(28,28,28,5,'Very good service'),
(29,29,29,3,'Okay experience'),
(30,30,30,4,'Nice ride'),

(31,31,31,5,'Perfect ride'),
(32,32,32,4,'Good driving'),
(33,33,33,5,'Driver was polite'),
(34,34,34,3,'Average journey'),
(35,35,35,4,'Good trip'),
(36,36,36,5,'Excellent service'),
(37,37,37,4,'Smooth driving'),
(38,38,38,5,'Very comfortable'),
(39,39,39,3,'Normal ride'),
(40,40,40,4,'Good experience'),

(41,41,41,5,'Fantastic ride'),
(42,42,42,4,'Nice trip'),
(43,43,43,5,'Great driver'),
(44,44,44,3,'Average ride'),
(45,45,45,4,'Good service'),
(46,46,46,5,'Very pleasant ride'),
(47,47,47,4,'Nice driving'),
(48,48,48,5,'Great experience'),
(49,49,49,3,'Okay ride'),
(50,50,50,4,'Good overall');
SELECT * FROM RATINGS

INSERT INTO Ride_Cancellations (ride_id, cancelled_by, reason, cancellation_time) VALUES
(1,'User','Change of plan','2024-03-01 08:10:00'),
(2,'Driver','Vehicle issue','2024-03-01 08:40:00'),
(3,'User','Booked another ride','2024-03-01 09:10:00'),
(4,'Driver','Traffic issue','2024-03-01 09:40:00'),
(5,'User','Delay in pickup','2024-03-01 10:05:00'),
(6,'Driver','Personal reason','2024-03-01 10:25:00'),
(7,'User','Wrong location','2024-03-01 10:45:00'),
(8,'Driver','Vehicle breakdown','2024-03-01 11:05:00'),
(9,'User','Emergency','2024-03-01 11:20:00'),
(10,'Driver','Fuel issue','2024-03-01 11:40:00'),

(11,'User','Change of schedule','2024-03-02 08:10:00'),
(12,'Driver','Heavy traffic','2024-03-02 08:30:00'),
(13,'User','Booked cab nearby','2024-03-02 08:50:00'),
(14,'Driver','Network issue','2024-03-02 09:10:00'),
(15,'User','Pickup delay','2024-03-02 09:30:00'),
(16,'Driver','Vehicle problem','2024-03-02 09:50:00'),
(17,'User','Wrong address','2024-03-02 10:10:00'),
(18,'Driver','Health issue','2024-03-02 10:30:00'),
(19,'User','Meeting cancelled','2024-03-02 10:50:00'),
(20,'Driver','Car maintenance','2024-03-02 11:10:00'),

(21,'User','Changed destination','2024-03-03 08:00:00'),
(22,'Driver','Late arrival','2024-03-03 08:20:00'),
(23,'User','Emergency call','2024-03-03 08:40:00'),
(24,'Driver','Traffic jam','2024-03-03 09:00:00'),
(25,'User','Booked by mistake','2024-03-03 09:20:00'),
(26,'Driver','Vehicle puncture','2024-03-03 09:40:00'),
(27,'User','Plan changed','2024-03-03 10:00:00'),
(28,'Driver','Low fuel','2024-03-03 10:20:00'),
(29,'User','Family emergency','2024-03-03 10:40:00'),
(30,'Driver','Engine issue','2024-03-03 11:00:00'),

(31,'User','Meeting postponed','2024-03-04 08:15:00'),
(32,'Driver','Personal work','2024-03-04 08:35:00'),
(33,'User','Booked other app','2024-03-04 08:55:00'),
(34,'Driver','Vehicle repair','2024-03-04 09:15:00'),
(35,'User','Location mistake','2024-03-04 09:35:00'),
(36,'Driver','Tyre problem','2024-03-04 09:55:00'),
(37,'User','Delay in schedule','2024-03-04 10:15:00'),
(38,'Driver','Road blocked','2024-03-04 10:35:00'),
(39,'User','Trip cancelled','2024-03-04 10:55:00'),
(40,'Driver','Weather issue','2024-03-04 11:15:00'),

(41,'User','Wrong booking','2024-03-05 08:05:00'),
(42,'Driver','Car issue','2024-03-05 08:25:00'),
(43,'User','Changed mind','2024-03-05 08:45:00'),
(44,'Driver','Maintenance','2024-03-05 09:05:00'),
(45,'User','Schedule conflict','2024-03-05 09:25:00'),
(46,'Driver','Late start','2024-03-05 09:45:00'),
(47,'User','Office closed','2024-03-05 10:05:00'),
(48,'Driver','Route blocked','2024-03-05 10:25:00'),
(49,'User','Not required','2024-03-05 10:45:00'),
(50,'Driver','Vehicle service','2024-03-05 11:05:00');
SELECT * FROM RIDE_CANCELLATIONS

INSERT INTO Driver_Availability (driver_id, available_status, last_updated) VALUES
(1,TRUE,'2024-03-01 08:00:00'),
(2,FALSE,'2024-03-01 08:05:00'),
(3,TRUE,'2024-03-01 08:10:00'),
(4,TRUE,'2024-03-01 08:15:00'),
(5,FALSE,'2024-03-01 08:20:00'),
(6,TRUE,'2024-03-01 08:25:00'),
(7,TRUE,'2024-03-01 08:30:00'),
(8,FALSE,'2024-03-01 08:35:00'),
(9,TRUE,'2024-03-01 08:40:00'),
(10,TRUE,'2024-03-01 08:45:00'),

(11,FALSE,'2024-03-01 08:50:00'),
(12,TRUE,'2024-03-01 08:55:00'),
(13,TRUE,'2024-03-01 09:00:00'),
(14,FALSE,'2024-03-01 09:05:00'),
(15,TRUE,'2024-03-01 09:10:00'),
(16,TRUE,'2024-03-01 09:15:00'),
(17,FALSE,'2024-03-01 09:20:00'),
(18,TRUE,'2024-03-01 09:25:00'),
(19,TRUE,'2024-03-01 09:30:00'),
(20,FALSE,'2024-03-01 09:35:00'),

(21,TRUE,'2024-03-01 09:40:00'),
(22,TRUE,'2024-03-01 09:45:00'),
(23,FALSE,'2024-03-01 09:50:00'),
(24,TRUE,'2024-03-01 09:55:00'),
(25,TRUE,'2024-03-01 10:00:00'),
(26,FALSE,'2024-03-01 10:05:00'),
(27,TRUE,'2024-03-01 10:10:00'),
(28,TRUE,'2024-03-01 10:15:00'),
(29,FALSE,'2024-03-01 10:20:00'),
(30,TRUE,'2024-03-01 10:25:00'),

(31,TRUE,'2024-03-01 10:30:00'),
(32,FALSE,'2024-03-01 10:35:00'),
(33,TRUE,'2024-03-01 10:40:00'),
(34,TRUE,'2024-03-01 10:45:00'),
(35,FALSE,'2024-03-01 10:50:00'),
(36,TRUE,'2024-03-01 10:55:00'),
(37,TRUE,'2024-03-01 11:00:00'),
(38,FALSE,'2024-03-01 11:05:00'),
(39,TRUE,'2024-03-01 11:10:00'),
(40,TRUE,'2024-03-01 11:15:00'),

(41,FALSE,'2024-03-01 11:20:00'),
(42,TRUE,'2024-03-01 11:25:00'),
(43,TRUE,'2024-03-01 11:30:00'),
(44,FALSE,'2024-03-01 11:35:00'),
(45,TRUE,'2024-03-01 11:40:00'),
(46,TRUE,'2024-03-01 11:45:00'),
(47,FALSE,'2024-03-01 11:50:00'),
(48,TRUE,'2024-03-01 11:55:00'),
(49,TRUE,'2024-03-01 12:00:00'),
(50,FALSE,'2024-03-01 12:05:00');
SELECT *FROM DRIVER_AVAILABILITY

INSERT INTO Promotions (promo_code, discount_percent, expiry_date) VALUES
('PROMO10',10,'2024-12-31'),
('SAVE15',15,'2024-11-30'),
('RIDE20',20,'2024-10-31'),
('TRIP25',25,'2024-09-30'),
('CAB5',5,'2024-12-15'),
('FIRST10',10,'2024-12-01'),
('NEWUSER20',20,'2024-11-20'),
('WEEKEND15',15,'2024-12-10'),
('RIDE30',30,'2024-10-15'),
('SAVE5',5,'2024-12-20'),

('CITY10',10,'2024-11-10'),
('TRAVEL15',15,'2024-10-25'),
('CAB20',20,'2024-09-20'),
('RIDE5',5,'2024-12-05'),
('SPECIAL25',25,'2024-11-18'),
('FESTIVE30',30,'2024-10-30'),
('HOLIDAY15',15,'2024-12-12'),
('NEWYEAR20',20,'2024-12-31'),
('DIWALI25',25,'2024-11-01'),
('SUMMER10',10,'2024-09-15'),

('RAINY15',15,'2024-10-10'),
('WINTER20',20,'2024-12-28'),
('SPRING10',10,'2024-11-12'),
('AUTUMN5',5,'2024-10-05'),
('FAST20',20,'2024-12-18'),
('RIDE35',35,'2024-09-30'),
('SAVE10',10,'2024-12-22'),
('TRIP15',15,'2024-11-14'),
('CAB30',30,'2024-10-08'),
('SPECIAL10',10,'2024-12-25'),

('OFFER5',5,'2024-11-07'),
('OFFER10',10,'2024-12-17'),
('OFFER15',15,'2024-10-29'),
('OFFER20',20,'2024-09-19'),
('OFFER25',25,'2024-12-03'),
('OFFER30',30,'2024-11-23'),
('MEGA10',10,'2024-12-11'),
('MEGA15',15,'2024-10-27'),
('MEGA20',20,'2024-09-21'),
('MEGA25',25,'2024-12-06'),

('SUPER5',5,'2024-11-09'),
('SUPER10',10,'2024-12-14'),
('SUPER15',15,'2024-10-19'),
('SUPER20',20,'2024-09-25'),
('SUPER25',25,'2024-12-02'),
('SUPER30',30,'2024-11-28'),
('ULTRA10',10,'2024-12-16'),
('ULTRA15',15,'2024-10-24'),
('ULTRA20',20,'2024-09-28'),
('ULTRA25',25,'2024-12-07');
SELECT * FROM PROMOTIONS

INSERT INTO Support_Tickets (user_id, ride_id, issue_description, status, created_at) VALUES
(1,1,'Driver arrived late','Open','2024-03-01 09:00:00'),
(2,2,'Payment charged twice','Resolved','2024-03-01 09:15:00'),
(3,3,'Driver rude behavior','Open','2024-03-01 09:30:00'),
(4,4,'Wrong route taken','Resolved','2024-03-01 09:45:00'),
(5,5,'Vehicle not clean','Closed','2024-03-01 10:00:00'),
(6,6,'App crashed during booking','Open','2024-03-01 10:15:00'),
(7,7,'Driver cancelled suddenly','Resolved','2024-03-01 10:30:00'),
(8,8,'Fare too high','Closed','2024-03-01 10:45:00'),
(9,9,'Driver asked extra money','Open','2024-03-01 11:00:00'),
(10,10,'Lost item in vehicle','Resolved','2024-03-01 11:15:00'),

(11,11,'Pickup location wrong','Open','2024-03-02 08:10:00'),
(12,12,'Ride cancelled automatically','Closed','2024-03-02 08:20:00'),
(13,13,'Payment failed but money deducted','Resolved','2024-03-02 08:30:00'),
(14,14,'Driver not responding','Open','2024-03-02 08:40:00'),
(15,15,'App login problem','Closed','2024-03-02 08:50:00'),
(16,16,'Vehicle AC not working','Resolved','2024-03-02 09:00:00'),
(17,17,'Driver took long route','Open','2024-03-02 09:10:00'),
(18,18,'Incorrect fare calculation','Resolved','2024-03-02 09:20:00'),
(19,19,'Driver cancelled after arrival','Closed','2024-03-02 09:30:00'),
(20,20,'Unable to apply promo code','Open','2024-03-02 09:40:00'),

(21,21,'Driver asked to cancel ride','Resolved','2024-03-03 08:05:00'),
(22,22,'Vehicle number mismatch','Open','2024-03-03 08:15:00'),
(23,23,'Ride not showing in history','Closed','2024-03-03 08:25:00'),
(24,24,'App location inaccurate','Resolved','2024-03-03 08:35:00'),
(25,25,'Driver late for pickup','Open','2024-03-03 08:45:00'),
(26,26,'Driver rude behavior','Closed','2024-03-03 08:55:00'),
(27,27,'Payment gateway error','Resolved','2024-03-03 09:05:00'),
(28,28,'Driver ended ride early','Open','2024-03-03 09:15:00'),
(29,29,'Driver driving unsafe','Closed','2024-03-03 09:25:00'),
(30,30,'App freeze during payment','Resolved','2024-03-03 09:35:00'),

(31,31,'Promo code not applied','Open','2024-03-04 08:00:00'),
(32,32,'Driver cancelled without reason','Resolved','2024-03-04 08:10:00'),
(33,33,'Vehicle condition poor','Closed','2024-03-04 08:20:00'),
(34,34,'Payment not confirmed','Open','2024-03-04 08:30:00'),
(35,35,'Driver late arrival','Resolved','2024-03-04 08:40:00'),
(36,36,'App crashed again','Closed','2024-03-04 08:50:00'),
(37,37,'Driver took different route','Open','2024-03-04 09:00:00'),
(38,38,'Fare discrepancy','Resolved','2024-03-04 09:10:00'),
(39,39,'Lost mobile phone in car','Open','2024-03-04 09:20:00'),
(40,40,'Driver not wearing ID badge','Closed','2024-03-04 09:30:00'),

(41,41,'Driver asked extra charge','Resolved','2024-03-05 08:00:00'),
(42,42,'Ride cancelled suddenly','Open','2024-03-05 08:10:00'),
(43,43,'Payment pending','Closed','2024-03-05 08:20:00'),
(44,44,'Vehicle different than shown','Resolved','2024-03-05 08:30:00'),
(45,45,'Driver rude','Open','2024-03-05 08:40:00'),
(46,46,'App slow response','Closed','2024-03-05 08:50:00'),
(47,47,'Fare higher than expected','Resolved','2024-03-05 09:00:00'),
(48,48,'Driver did not follow route','Open','2024-03-05 09:10:00'),
(49,49,'Lost bag in ride','Closed','2024-03-05 09:20:00'),
(50,50,'Unable to contact driver','Resolved','2024-03-05 09:30:00');
SELECT * FROM SUPPORT_TICKETS

INSERT INTO Driver_Earnings (driver_id, ride_id, amount, earning_date) VALUES
(1,1,180,'2024-03-01'),
(2,2,120,'2024-03-01'),
(3,3,220,'2024-03-01'),
(4,4,100,'2024-03-01'),
(5,5,190,'2024-03-01'),
(6,6,280,'2024-03-01'),
(7,7,150,'2024-03-01'),
(8,8,240,'2024-03-01'),
(9,9,130,'2024-03-01'),
(10,10,300,'2024-03-01'),

(11,11,170,'2024-03-02'),
(12,12,110,'2024-03-02'),
(13,13,210,'2024-03-02'),
(14,14,140,'2024-03-02'),
(15,15,200,'2024-03-02'),
(16,16,230,'2024-03-02'),
(17,17,120,'2024-03-02'),
(18,18,310,'2024-03-02'),
(19,19,190,'2024-03-02'),
(20,20,260,'2024-03-02'),

(21,21,160,'2024-03-03'),
(22,22,140,'2024-03-03'),
(23,23,220,'2024-03-03'),
(24,24,110,'2024-03-03'),
(25,25,170,'2024-03-03'),
(26,26,250,'2024-03-03'),
(27,27,150,'2024-03-03'),
(28,28,270,'2024-03-03'),
(29,29,180,'2024-03-03'),
(30,30,290,'2024-03-03'),

(31,31,175,'2024-03-04'),
(32,32,115,'2024-03-04'),
(33,33,205,'2024-03-04'),
(34,34,135,'2024-03-04'),
(35,35,195,'2024-03-04'),
(36,36,260,'2024-03-04'),
(37,37,145,'2024-03-04'),
(38,38,300,'2024-03-04'),
(39,39,185,'2024-03-04'),
(40,40,255,'2024-03-04'),

(41,41,165,'2024-03-05'),
(42,42,125,'2024-03-05'),
(43,43,215,'2024-03-05'),
(44,44,120,'2024-03-05'),
(45,45,175,'2024-03-05'),
(46,46,245,'2024-03-05'),
(47,47,155,'2024-03-05'),
(48,48,285,'2024-03-05'),
(49,49,190,'2024-03-05'),
(50,50,310,'2024-03-05');
SELECT * FROM DRIVER_EARNINGS

INSERT INTO Ride_Promotions (ride_id, promo_id) VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,5),
(6,6),
(7,7),
(8,8),
(9,9),
(10,10),

(11,11),
(12,12),
(13,13),
(14,14),
(15,15),
(16,16),
(17,17),
(18,18),
(19,19),
(20,20),

(21,21),
(22,22),
(23,23),
(24,24),
(25,25),
(26,26),
(27,27),
(28,28),
(29,29),
(30,30),

(31,31),
(32,32),
(33,33),
(34,34),
(35,35),
(36,36),
(37,37),
(38,38),
(39,39),
(40,40),

(41,41),
(42,42),
(43,43),
(44,44),
(45,45),
(46,46),
(47,47),
(48,48),
(49,49),
(50,50);
SELECT * FROM RIDE_PROMOTIONS

INSERT INTO Ride_Tracking (ride_id, latitude, longitude, tracking_time) VALUES
(1,13.0827,80.2707,'2024-03-01 08:31:00'),
(2,13.0830,80.2710,'2024-03-01 08:35:00'),
(3,13.0835,80.2715,'2024-03-01 08:40:00'),
(4,13.0840,80.2720,'2024-03-01 08:45:00'),
(5,13.0845,80.2725,'2024-03-01 08:50:00'),
(6,13.0850,80.2730,'2024-03-01 08:55:00'),
(7,13.0855,80.2735,'2024-03-01 09:00:00'),
(8,13.0860,80.2740,'2024-03-01 09:05:00'),
(9,13.0865,80.2745,'2024-03-01 09:10:00'),
(10,13.0870,80.2750,'2024-03-01 09:15:00'),

(11,13.0875,80.2755,'2024-03-02 08:20:00'),
(12,13.0880,80.2760,'2024-03-02 08:25:00'),
(13,13.0885,80.2765,'2024-03-02 08:30:00'),
(14,13.0890,80.2770,'2024-03-02 08:35:00'),
(15,13.0895,80.2775,'2024-03-02 08:40:00'),
(16,13.0900,80.2780,'2024-03-02 08:45:00'),
(17,13.0905,80.2785,'2024-03-02 08:50:00'),
(18,13.0910,80.2790,'2024-03-02 08:55:00'),
(19,13.0915,80.2795,'2024-03-02 09:00:00'),
(20,13.0920,80.2800,'2024-03-02 09:05:00'),

(21,13.0925,80.2805,'2024-03-03 08:10:00'),
(22,13.0930,80.2810,'2024-03-03 08:15:00'),
(23,13.0935,80.2815,'2024-03-03 08:20:00'),
(24,13.0940,80.2820,'2024-03-03 08:25:00'),
(25,13.0945,80.2825,'2024-03-03 08:30:00'),
(26,13.0950,80.2830,'2024-03-03 08:35:00'),
(27,13.0955,80.2835,'2024-03-03 08:40:00'),
(28,13.0960,80.2840,'2024-03-03 08:45:00'),
(29,13.0965,80.2845,'2024-03-03 08:50:00'),
(30,13.0970,80.2850,'2024-03-03 08:55:00'),

(31,13.0975,80.2855,'2024-03-04 08:00:00'),
(32,13.0980,80.2860,'2024-03-04 08:05:00'),
(33,13.0985,80.2865,'2024-03-04 08:10:00'),
(34,13.0990,80.2870,'2024-03-04 08:15:00'),
(35,13.0995,80.2875,'2024-03-04 08:20:00'),
(36,13.1000,80.2880,'2024-03-04 08:25:00'),
(37,13.1005,80.2885,'2024-03-04 08:30:00'),
(38,13.1010,80.2890,'2024-03-04 08:35:00'),
(39,13.1015,80.2895,'2024-03-04 08:40:00'),
(40,13.1020,80.2900,'2024-03-04 08:45:00'),

(41,13.1025,80.2905,'2024-03-05 08:00:00'),
(42,13.1030,80.2910,'2024-03-05 08:05:00'),
(43,13.1035,80.2915,'2024-03-05 08:10:00'),
(44,13.1040,80.2920,'2024-03-05 08:15:00'),
(45,13.1045,80.2925,'2024-03-05 08:20:00'),
(46,13.1050,80.2930,'2024-03-05 08:25:00'),
(47,13.1055,80.2935,'2024-03-05 08:30:00'),
(48,13.1060,80.2940,'2024-03-05 08:35:00'),
(49,13.1065,80.2945,'2024-03-05 08:40:00'),
(50,13.1070,80.2950,'2024-03-05 08:45:00');
SELECT *FROM RIDE_TRACKING

INSERT INTO Feedback (user_id, message, submitted_at) VALUES
(1,'Great ride experience','2024-03-01 09:00:00'),
(2,'Driver was very polite','2024-03-01 09:05:00'),
(3,'App is easy to use','2024-03-01 09:10:00'),
(4,'Vehicle was clean','2024-03-01 09:15:00'),
(5,'Ride was comfortable','2024-03-01 09:20:00'),
(6,'Driver arrived late','2024-03-01 09:25:00'),
(7,'Good service overall','2024-03-01 09:30:00'),
(8,'Fare was reasonable','2024-03-01 09:35:00'),
(9,'Driver was friendly','2024-03-01 09:40:00'),
(10,'Very smooth ride','2024-03-01 09:45:00'),

(11,'App interface is good','2024-03-02 08:00:00'),
(12,'Driver was helpful','2024-03-02 08:05:00'),
(13,'Booking process was quick','2024-03-02 08:10:00'),
(14,'Vehicle condition was good','2024-03-02 08:15:00'),
(15,'Driver followed navigation','2024-03-02 08:20:00'),
(16,'Pickup location was accurate','2024-03-02 08:25:00'),
(17,'Ride was safe','2024-03-02 08:30:00'),
(18,'Payment process was smooth','2024-03-02 08:35:00'),
(19,'Good driving skills','2024-03-02 08:40:00'),
(20,'Driver was professional','2024-03-02 08:45:00'),

(21,'Service was fast','2024-03-03 08:00:00'),
(22,'Vehicle AC was good','2024-03-03 08:05:00'),
(23,'Good experience','2024-03-03 08:10:00'),
(24,'Driver knew the route well','2024-03-03 08:15:00'),
(25,'Ride was enjoyable','2024-03-03 08:20:00'),
(26,'App performance is good','2024-03-03 08:25:00'),
(27,'Driver was punctual','2024-03-03 08:30:00'),
(28,'Easy payment options','2024-03-03 08:35:00'),
(29,'Ride was quick','2024-03-03 08:40:00'),
(30,'Driver behaved well','2024-03-03 08:45:00'),

(31,'Good support service','2024-03-04 08:00:00'),
(32,'Comfortable seats','2024-03-04 08:05:00'),
(33,'Nice experience overall','2024-03-04 08:10:00'),
(34,'Driver was cooperative','2024-03-04 08:15:00'),
(35,'Pickup was on time','2024-03-04 08:20:00'),
(36,'Good customer service','2024-03-04 08:25:00'),
(37,'Safe driving','2024-03-04 08:30:00'),
(38,'Vehicle was well maintained','2024-03-04 08:35:00'),
(39,'App works smoothly','2024-03-04 08:40:00'),
(40,'Good ride quality','2024-03-04 08:45:00'),

(41,'Very satisfied','2024-03-05 08:00:00'),
(42,'Driver reached early','2024-03-05 08:05:00'),
(43,'Ride was fast','2024-03-05 08:10:00'),
(44,'Driver helped with luggage','2024-03-05 08:15:00'),
(45,'Affordable ride','2024-03-05 08:20:00'),
(46,'Smooth payment','2024-03-05 08:25:00'),
(47,'Good navigation','2024-03-05 08:30:00'),
(48,'Nice service','2024-03-05 08:35:00'),
(49,'Driver was calm','2024-03-05 08:40:00'),
(50,'Excellent ride experience','2024-03-05 08:45:00');
SELECT * FROM FEEDBACK

SELECT u.user_id, u.name, r.ride_id, r.ride_date
FROM Users u
JOIN Rides r
ON u.user_id = r.user_id;

SELECT u.user_id, u.name, p.payment_method, p.amount
FROM Users u
JOIN Rides r ON u.user_id = r.user_id
JOIN Payments p ON r.ride_id = p.ride_id;

SELECT u.user_id, u.name, rt.rating
FROM Users u
JOIN Rides r ON u.user_id = r.user_id
JOIN Ratings rt ON r.ride_id = rt.ride_id;

SELECT 
u.user_id, 
u.name, 
st.ticket_id
FROM Users u
JOIN Support_Tickets st 
ON u.user_id = st.user_id;

SELECT 
u.user_id,
u.name,
r.ride_id,
p.amount,
rt.rating
FROM Users u
JOIN Rides r ON u.user_id = r.user_id
JOIN Payments p ON r.ride_id = p.ride_id
JOIN Ratings rt ON r.ride_id = rt.ride_id;

SELECT 
d.driver_id,
d.name,
r.ride_id,
r.ride_date
FROM Drivers d
JOIN Rides r
ON d.driver_id = r.driver_id;

SELECT 
d.driver_id,
d.name
FROM Drivers d
JOIN Driver_Availability da
ON d.driver_id = da.driver_id;