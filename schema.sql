-- Chuyển từ MySQL (car_dev) sang PostgreSQL

BEGIN;

-- ---------------------------------------------------------
-- Bảng brands
-- ---------------------------------------------------------
CREATE TABLE brands (
  id      SERIAL PRIMARY KEY,
  name    VARCHAR(255) NOT NULL,
  image   VARCHAR(1000),
  detail  TEXT NOT NULL
);

INSERT INTO brands (id, name, image, detail) VALUES
(1, 'Toyota', 'logo-Toyota.png_20190905014803', 'Toyota Motor Corporation is a Japanese multinational automotive manufacturer headquartered in Toyota, Aichi, Japan. In 2017, Toyota corporate structure consisted of 364,445 employees worldwide and, as of September 2018, was the sixth-largest company in the world by revenue. As of 2017, Toyota is the largest automotive manufacturer. Toyota was the world first automobile manufacturer to produce more than 10 million vehicles per year which it has done since 2012, when it also reported the production of its 200-millionth vehicle. As of July 2014, Toyota was the largest listed company in Japan by market capitalization (worth more than twice as much as number 2-ranked SoftBank) and by revenue.

Toyota is the world market leader in sales of hybrid electric vehicles, and one of the largest companies to encourage the mass-market adoption of hybrid vehicles across the globe. Toyota is also a market leader in hydrogen fuel-cell vehicles. Cumulative global sales of Toyota and Lexus hybrid passenger car models achieved the 10 million milestone in January 2017. Its Prius family is the world top selling hybrid nameplate with over 6 million units sold worldwide as of January 2017.'),
(5, 'Mercedes', 'mercedeslogo.jpg_20190904104132', 'Mercedes-Benz is a German global automobile marque and a division of Daimler AG. The brand is known for luxury vehicles, buses, coaches, and trucks. The headquarters is in Stuttgart, Baden-Württemberg. The name first appeared in 1926 under Daimler-Benz. In 2018, Mercedes-Benz was the biggest selling premium vehicle brand in the world, having sold 2.31 million passenger cars.

Mercedes-Benz traces its origins to Daimler-Motoren-Gesellschafts 1901 Mercedes and Karl Benzs 1886 Benz Patent-Motorwagen, which is widely regarded as the first gasoline-powered automobile. The slogan for the brand is "the best or nothing".');

SELECT setval(pg_get_serial_sequence('brands', 'id'), (SELECT MAX(id) FROM brands));

-- ---------------------------------------------------------
-- Bảng categories
-- ---------------------------------------------------------
CREATE TABLE categories (
  id        SERIAL PRIMARY KEY,
  category  VARCHAR(255) NOT NULL,
  detail    TEXT NOT NULL
);

INSERT INTO categories (id, category, detail) VALUES
(27, 'Hatchback', 'A hatchback is a car with a hatch-type rear door that opens upwards and often a shared volume for the passenger and cargo areas.

When the body style of a car is described as a hatchback, typically it is referring to a utilitarian small car; however hatchback doors are also used on several sports cars, SUVs and large luxury cars. The modern form of the hatchback body style was developed through the 1960s and rose in popularity through the 1970s.'),
(28, 'SEDAN', 'A sedan — also saloon — is a passenger car in a three-box configuration with separate compartments for engine, passenger, and cargo.

First recorded use as a name for a car body was in 1912. The name comes from a 17th-century development of a litter, the sedan chair, a one-person enclosed box with windows and carried by porters.

Variations of the sedan style of body include: close-coupled sedan, club sedan, convertible sedan, fastback sedan, hardtop sedan, notchback sedan and sedanet/sedanette.'),
(29, 'SUV', 'Sport utility vehicle (SUV) is a category of motor vehicles that combine elements of road-going passenger cars with features from off-road vehicles, such as raised ground clearance and four-wheel drive.

There is no commonly agreed definition of an SUV, and usage varies between countries. Some definitions claim that an SUV must be built on a light truck chassis; however, broader definitions consider any vehicle with off-road design features to be an SUV. Crossover SUV is defined as an SUV built with a unibody construction (as per passenger cars), however in many cases crossovers are simply referred to as SUVs. In some countries—such as the United States—SUVs have been classified as "light trucks", resulting in more lenient regulations compared to passenger cars.

The predecessors to SUVs date back to military and low-volume models from the late 1930s, and the four-wheel drive station wagons and carryalls that began to be introduced in 1949. The 1984 Jeep Cherokee (XJ) is considered to be the first SUV in the modern style. Most SUVs produced today use unibody construction (as per passenger cars); however, in the past many SUVs used body-on-frame construction.

During the late 1990s and early 2000s, the popularity of SUVs greatly increased, often at the expense of the popularity of large sedans and station wagons. More recently, smaller SUVs, mid-size and crossovers have become increasingly popular. SUVs are currently the world largest automotive segment and accounted for 36.8% of the world passenger car market in 2017.'),
(30, 'VAN', 'A van is a type of road vehicle used for transporting goods or people. Depending on the type of van, it can be bigger or smaller than a truck and SUV, and bigger than a common car. There is some varying in the scope of the word across the different English-speaking countries. The smallest vans, microvans, are used for transporting either goods or people in tiny quantities.

Mini MPVs, Compact MPVs, and MPVs are all small vans usually used for transporting people in small quantities. Larger vans with passenger seats are used for institutional purposes, such as transporting students. Larger vans with only front seats are often used for business purposes, to carry goods and equipment. Specially-equipped vans are used by television stations as mobile studios. Postal services and courier companies use large step vans to deliver packages.');

SELECT setval(pg_get_serial_sequence('categories', 'id'), (SELECT MAX(id) FROM categories));

-- ---------------------------------------------------------
-- Bảng cars
-- ---------------------------------------------------------
CREATE TABLE cars (
  id           SERIAL PRIMARY KEY,
  name         VARCHAR(255) NOT NULL,
  brand_id     INTEGER NOT NULL,
  category_id  INTEGER NOT NULL,
  price        INTEGER NOT NULL,
  image        VARCHAR(1000),
  detail       TEXT,
  status       SMALLINT NOT NULL DEFAULT 1,
  story        TEXT NOT NULL
);

COMMENT ON COLUMN cars.status IS '1. New - 2. Old';

INSERT INTO cars (id, name, brand_id, category_id, price, image, detail, status, story) VALUES
(3, 'Toyota Corolla altis 1.8G AT 2010', 1, 28, 20579, 'toyota_corolla_altis.jpg_20190903195638', '- Origin: Assembled in the country
- Status: Used car
- Category: Sedan
- Number of Km traveled: 130000 Km
- Exterior color: Black
- Interior color: Cream
- Number of doors: 4 doors
- Number of seats: 5 seats
- Fuel: Gasoline
- Gearbox: Automatic', 2, 'Mr. L used this car to travel around Vietnam.

He is a careful person who drives safely all the time.'),
(6, 'Mercedes Benz A class A200 - 2013', 5, 27, 32154, 'mercedes-benz-a-class-a200-2013.jpg', '- Origin: Import
- Status: Used car
- Model: Hatchback
- Km traveled: 56000 km
- Exterior color: White
- Interior color: Black
- Number of doors: 5 doors
- Number of seats: 5 seats
- Fuel: Gasoline
- Fuel injection system: Electronic Injection
- Gearbox: Automatic
- Fuel consumption: 8 L / 100Km', 2, 'This is a secondhand car but very good.

The owner of this car loves it very much.'),
(8, 'Mercedes Benz GL 550 2008', 5, 29, 46302, 'Mercedes-Benz-550.jpg_20190904112059', '- Origin: Import
- Status: Used car
- Model: SUV
- Number of Km traveled: 70000 Km
- Exterior color: Black
- Interior color: Cream
- Number of doors: 5 doors
- Number of seats: 7 seats', 1, ''),
(9, 'Kia Morning Van 1.0 AT 2016', 1, 30, 12433, 'Kia-Morning-Van-10-AT-2016.jpg_20190904060012', '- Origin: Import
- Status: Used car
- Models: Van
- Number of Km traveled: 25000 Km
- Exterior color: Red
- Interior color: Gray
- Number of doors: 5 doors
- Number of seats: 2 seats
- Fuel: Gasoline
- Fuel injection system: Electronic Injection
- Gearbox: Automatic
- Fuel consumption: 6 L / 100Km', 2, 'ddd');

SELECT setval(pg_get_serial_sequence('cars', 'id'), (SELECT MAX(id) FROM cars));

-- ---------------------------------------------------------
-- Bảng company
-- ---------------------------------------------------------
CREATE TABLE company (
  id       SERIAL PRIMARY KEY,
  detail   TEXT NOT NULL,
  address  VARCHAR(100) NOT NULL,
  email    VARCHAR(50) NOT NULL,
  image    TEXT NOT NULL
);

INSERT INTO company (id, detail, address, email, image) VALUES
(1, 'We are CARVAN AUTO. The ‘CARVAN’ is largest online car market. It caters to needs of everyone, be it a family, business or individuals. This initiative is aimed towards providing information and details about CAR’s to buyers.

The site provides details and specifications of various models offered by the companies. It also provide pictures and images to have a better look.

‘CARVAN’ is looking to provide information and also connect with prospective customers.

We are the best AUTO ever!

Welcome to our page!

Some events are as belows:
', '111 Kim Ma Street, Hanoi, Vietnam', 'test222@yahoo.com', 'car_company.jpg');

SELECT setval(pg_get_serial_sequence('company', 'id'), (SELECT MAX(id) FROM company));

-- ---------------------------------------------------------
-- Bảng events
-- ---------------------------------------------------------
CREATE TABLE events (
  id     SERIAL PRIMARY KEY,
  date   DATE NOT NULL,
  event  TEXT NOT NULL
);

INSERT INTO events (id, date, event) VALUES
(6,  '2019-08-04', 'This is an interesting event!'),
(7,  '2019-08-29', 'Birthday of MJ'),
(9,  '2019-08-17', 'SALE OFF day'),
(13, '2019-08-18', 'Birthday of GD'),
(14, '2019-08-11', 'This is test event info'),
(15, '2019-09-04', 'Birthday of CARVAN founder'),
(17, '2019-09-05', 'School day');

SELECT setval(pg_get_serial_sequence('events', 'id'), (SELECT MAX(id) FROM events));

-- ---------------------------------------------------------
-- Bảng order_details
-- ---------------------------------------------------------
CREATE TABLE order_details (
  id            SERIAL PRIMARY KEY,
  car_id        INTEGER NOT NULL,
  car_name      VARCHAR(255) NOT NULL,
  car_price     REAL NOT NULL,
  name          VARCHAR(20) NOT NULL,
  email         VARCHAR(30) NOT NULL,
  phone_number  VARCHAR(11) NOT NULL,
  status        INTEGER NOT NULL DEFAULT 1
);

COMMENT ON COLUMN order_details.status IS '1. New - 2. Inprogress - 3. Cancel - 4. Complete';

INSERT INTO order_details (id, car_id, car_name, car_price, name, email, phone_number, status) VALUES
(16, 3, 'Toyota Corolla altis 1.8G AT 2010', 20579, 'linh', 'linh@yahoo.com', '0123456789', 1),
(19, 9, 'Kia Morning Van 1.0 AT 2016', 12433, 'linhishere', 'nguyenbaolinh2904@gmail.com', '0333222111', 3),
(20, 8, 'Mercedes Benz GL 550 2008', 46302, 'iamlinh', 'iamlinh@gmail.com', '0987654321', 4);

SELECT setval(pg_get_serial_sequence('order_details', 'id'), (SELECT MAX(id) FROM order_details));

-- ---------------------------------------------------------
-- Bảng staff
-- ---------------------------------------------------------
CREATE TABLE staff (
  id        SERIAL PRIMARY KEY,
  username  VARCHAR(50) NOT NULL,
  password  VARCHAR(50) NOT NULL
);

INSERT INTO staff (id, username, password) VALUES
(1, 'admin', 'd033e22ae348aeb5660fc2140aec35850c4da997'),
(2, 'staff', '6ccb4b7c39a6e77f76ecfa935a855c6c46ad5611'),
(3, 'linhnb', '7c222fb2927d828af22f592134e8932480637c0d');

SELECT setval(pg_get_serial_sequence('staff', 'id'), (SELECT MAX(id) FROM staff));

COMMIT;