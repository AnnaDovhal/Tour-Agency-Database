-- Fictional sample data, 5-12 rows per table

USE tour_firm;

INSERT INTO `discount` VALUES
  (1,'Initial',0),
  (2,'Basic',5),
  (3,'Extended',10),
  (4,'Premium',15),
  (5,'VIP',20);

INSERT INTO `client` VALUES
  (1,'John','Doe','William','1990-05-15','M','New York','American','2015-06-20','2025-06-20','AB123456','US Gov','ABC123456','john@example.com','+1234567890','2023-01-01','Sightseeing in Europe',1),
  (2,'Alice','Smith','Jane','1985-09-22','F','London','British','2014-07-10','2024-07-10','CD654321','UK Gov','XYZ987654','alice@example.com','+1987654321','2023-02-15','Beach vacations',2),
  (3,'Emma','Johnson',NULL,'1992-12-10','F','Los Angeles','American','2016-04-05','2026-04-05','EF789012','US Gov','DEF456789','emma@example.com','+1122334455','2023-03-20','Adventure travel',3),
  (4,'Michael','Brown','Andrew','1988-07-28','M','Chicago','American','2017-10-15','2027-10-15','GH345678','US Gov','GHI123456','michael@example.com','+9988776655','2023-04-12','Mountain trekking',4),
  (5,'Sophia','Lee','Grace','1995-03-18','F','Seoul','Korean','2018-08-25','2028-08-25','KL901234','Korean Gov','KLM987654','sophia@example.com','+8212345678','2023-05-07','Cultural tours',1),
  (6,'Max','Martinez',NULL,'1990-11-29','M','Madrid','Spanish','2017-06-30','2027-06-30','MN567890','Spain Gov','MNO345678','max@example.com','+3467890123','2023-06-18','Beach holidays',2);

INSERT INTO `international_passport` VALUES
  (1,'John','Doe','William','1990-05-15','M','New York','American','2015-06-20','2025-06-20','ABC123456','AB123456','US Gov','P','US',1),
  (2,'Alice','Smith','Jane','1985-09-22','F','London','British','2014-07-10','2024-07-10','XYZ987654','CD654321','UK Gov','P','UK',2),
  (3,'Emma','Johnson',NULL,'1992-12-10','F','Los Angeles','American','2016-04-05','2026-04-05','DEF456789','EF789012','US Gov','F','US',3),
  (4,'Michael','Brown','Andrew','1988-07-28','M','Chicago','American','2017-10-15','2027-10-15','GHI123456','GH345678','US Gov','R','US',4),
  (5,'Sophia','Lee','Grace','1995-03-18','F','Seoul','Korean','2018-08-25','2028-08-25','KLM987654','KL901234','Korean Gov','P','KR',5),
  (6,'Max','Martinez',NULL,'1990-11-29','M','Madrid','Spanish','2017-06-30','2027-06-30','MNO345678','MN567890','Spain Gov','P','ES',6);

INSERT INTO `visa_info` VALUES
  (1,'Business Schengen Visa','shengen','working',90),
  (2,'Tourist Green Visa','green','touristic',60),
  (3,'Student Schengen Visa','shengen','student',180),
  (4,'Working Green Visa','green','working',365),
  (5,'Travel Schengen Visa','shengen','touristic',30),
  (6,'Student Green Visa','green','student',270);

INSERT INTO `visa` VALUES
  (1,5,1,'2023-05-10','2023-06-09'),
  (2,5,2,'2023-05-10','2023-06-09'),
  (3,5,3,'2023-05-12','2023-06-11'),
  (4,5,4,'2023-08-15','2023-09-14'),
  (5,2,5,'2023-09-20','2023-11-19'),
  (6,2,6,'2023-09-25','2023-11-24');

INSERT INTO `country` VALUES
  (1,'France','European country famous for its art, culture, and cuisine.'),
  (2,'Spain','Known for its rich history, beautiful landscapes, and vibrant culture.'),
  (3,'Italy','Renowned for its history, art, and delicious cuisine.'),
  (4,'Germany','Country known for its technological innovation and rich cultural heritage.'),
  (5,'Greece','Known for its ancient history, stunning islands, and Mediterranean coastline.'),
  (6,'Japan','Famous for its unique blend of tradition and modernity.');

INSERT INTO `visa_country` VALUES
  (1,5,1,1,100,150,15,30,7,15),
  (2,5,2,1,120,180,20,45,10,20),
  (3,5,3,1,130,200,25,50,12,25),
  (4,5,4,0,90,130,10,25,5,12),
  (5,5,5,0,110,160,18,35,8,18),
  (6,2,6,1,140,210,30,60,15,30);

INSERT INTO `tour` VALUES
  (1,'Paris Adventure','Explore the beauty of Paris',1500,'2023-05-15','2023-05-25'),
  (2,'Sunny Spain','Discover the charm of Spain',1200,'2023-12-24','2023-12-30'),
  (3,'Italian Dream','Experience the wonders of Italy',1800,'2023-12-28','2024-01-07'),
  (4,'German Getaway','Explore the best of Germany',1000,'2023-08-20','2023-08-30'),
  (5,'Greek Odyssey','Adventures in the heart of Greece',1400,'2023-09-12','2023-09-22'),
  (6,'Japanese Journey','Discover the traditions of Japan',2000,'2023-10-08','2023-10-18');

INSERT INTO `station` VALUES
  (1,'Paris','2023-05-15','2023-05-25',1,1,'Paris','Hotel Eiffel','123 Rue de Rivoli','Cozy hotel near the Eiffel Tower','plane',1),
  (2,'Barcelona','2023-12-24','2023-12-30',2,2,'Barcelona','Beach Resort','456 Beachfront Avenue','Beautiful resort by the sea','train',1),
  (3,'Rome','2023-12-28','2024-01-07',3,3,'Rome','Roman Villa','789 Colosseum Street','Charming villa with a view of the Colosseum','plane',1),
  (4,'Berlin','2023-08-20','2023-08-30',4,4,'Berlin','City Center Apartments','101 Brandenburg Blvd','Modern apartments in the heart of the city','train',1),
  (5,'Athens','2023-09-12','2023-09-22',5,5,'Athens','Acropolis View Hotel','246 Parthenon Road','Hotel with a view of the Acropolis','plane',1),
  (6,'Tokyo','2023-10-08','2023-10-18',6,6,'Tokyo','Traditional Ryokan','369 Cherry Blossom Lane','Traditional Japanese inn experience','plane',1);

INSERT INTO `event` VALUES
  (1,'City Tour','Guided tour around the city','2023-05-16','2023-05-16','Paris','Paris','Tour',1),
  (2,'Fine Dining Experience','Exclusive dining at a renowned restaurant','2023-05-17','2023-05-17','Paris','Paris','Dining',1),
  (3,'Gothic Quarter Walk','Guided walk through the old town','2023-12-26','2023-12-26','Barcelona','Barcelona','Tour',2),
  (4,'Historical Museum Visit','Visit to a historical museum','2023-12-27','2023-12-27','Barcelona','Barcelona','Visit',2),
  (5,'Ancient Ruins Exploration','Exploring ancient ruins','2023-12-29','2023-12-29','Rome','Rome','Exploration',3),
  (6,'Italian Cuisine Cooking Class','Hands-on Italian cuisine experience','2023-12-30','2023-12-30','Rome','Rome','Cooking',3),
  (7,'Mountain Hike','Guided hike through scenic trails','2023-09-14','2023-09-14','Athens','Athens','Hike',5),
  (8,'Ancient Temples Tour','Tour of historic temples','2023-09-15','2023-09-15','Athens','Athens','Tour',5),
  (9,'Museum Island Visit','Visit to the museums in the city centre','2023-08-22','2023-08-22','Berlin','Berlin','Visit',4),
  (10,'Sushi Making Workshop','Learning to make sushi','2023-10-10','2023-10-10','Tokyo','Tokyo','Workshop',6),
  (11,'Tea Ceremony Experience','Traditional Japanese tea ceremony','2023-10-12','2023-10-12','Tokyo','Tokyo','Ceremony',6),
  (12,'Shrine Visit','Visit to a Japanese shrine','2023-10-14','2023-10-14','Tokyo','Tokyo','Visit',6);

INSERT INTO `tour_card` VALUES
  (1,1,1,'2023-03-01'),
  (2,1,2,'2023-04-10'),
  (3,1,3,'2023-05-02'),
  (4,4,4,'2023-06-15'),
  (5,6,5,'2023-08-14'),
  (6,6,6,'2023-09-05');

