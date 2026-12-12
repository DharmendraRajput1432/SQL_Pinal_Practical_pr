-- =====================================================
-- Event Management System: Schema + 20 rows per table
-- (MySQL compatible)
-- =====================================================


create database Event_management;

use Event_management;
-- DROP TABLE IF EXISTS Payments;  >>>>>>     for totaly delete table if exist 
-- DROP TABLE IF EXISTS Tickets;
-- DROP TABLE IF EXISTS Attendees;
-- DROP TABLE IF EXISTS Events;
-- DROP TABLE IF EXISTS Organizers;
-- DROP TABLE IF EXISTS Venues;


-- Table .1
CREATE TABLE Venues (
    venue_id     INT PRIMARY KEY,
    venue_name   VARCHAR(100) NOT NULL,
    location     VARCHAR(100) NOT NULL,
    capacity     INT NOT NULL
);


-- Table .2
CREATE TABLE Organizers (
    organizer_id    INT PRIMARY KEY,
    organizer_name  VARCHAR(100) NOT NULL,
    contact_email   VARCHAR(100) NOT NULL,
    phone_number    VARCHAR(15)  NOT NULL
);


-- Table .3
CREATE TABLE Events (
    event_id         INT PRIMARY KEY,
    event_name       VARCHAR(100) NOT NULL,
    event_date       DATE NOT NULL,
    venue_id         INT NOT NULL,
    organizer_id     INT NOT NULL,
    ticket_price     DECIMAL(10,2) NOT NULL,
    total_seats      INT NOT NULL,
    available_seats  INT NOT NULL,
    FOREIGN KEY (venue_id)     REFERENCES Venues(venue_id),
    FOREIGN KEY (organizer_id) REFERENCES Organizers(organizer_id)
);


-- Table .4
CREATE TABLE Attendees (
    attendee_id   INT PRIMARY KEY,
    name          VARCHAR(100) NOT NULL,
    email         VARCHAR(100) NOT NULL,
    phone_number  VARCHAR(15)  NOT NULL
);


-- Table .5
CREATE TABLE Tickets (
    ticket_id     INT PRIMARY KEY,
    event_id      INT NOT NULL,
    attendee_id   INT NOT NULL,
    booking_date  DATE NOT NULL,
    status        ENUM('Confirmed','Cancelled','Pending') NOT NULL,
    FOREIGN KEY (event_id)    REFERENCES Events(event_id),
    FOREIGN KEY (attendee_id) REFERENCES Attendees(attendee_id)
);


-- Table .6
CREATE TABLE Payments (
    payment_id      INT PRIMARY KEY,
    ticket_id       INT NOT NULL,
    amount_paid     DECIMAL(10,2) NOT NULL,
    payment_status  ENUM('Success','Failed','Pending') NOT NULL,
    payment_date    DATE NOT NULL,
    FOREIGN KEY (ticket_id) REFERENCES Tickets(ticket_id)
);

-- -----------------------------------------------------
-- 1. insert data into Venues
-- -----------------------------------------------------
INSERT INTO Venues (venue_id, venue_name, location, capacity) VALUES
(1,  'Jio World Convention Centre',          'Mumbai',     5000),
(2,  'Bangalore International Exhibition Centre', 'Bengaluru', 8000),
(3,  'Pragati Maidan Hall 5',                'New Delhi',  6000),
(4,  'HITEX Exhibition Center',              'Hyderabad',  7000),
(5,  'Chennai Trade Centre',                 'Chennai',    5500),
(6,  'Balewadi Sports Complex',              'Pune',       4000),
(7,  'Science City Auditorium',              'Kolkata',    2000),
(8,  'Gujarat University Convention Hall',   'Ahmedabad',  1500),
(9,  'Jaipur Exhibition & Convention Centre','Jaipur',     3000),
(10, 'Taj Lands End Ballroom',               'Mumbai',      800),
(11, 'Phoenix Marketcity Arena',             'Pune',       1200),
(12, 'Kochi Marriott Convention Hall',       'Kochi',       900),
(13, 'Ekana Convention Hall',                'Lucknow',    2500),
(14, 'Goa Convention Centre',                'Panaji',     1800),
(15, 'Tagore Theatre',                       'Chandigarh',  700),
(16, 'Reshimbagh Ground',                    'Nagpur',     3500),
(17, 'Brilliant Convention Centre',          'Indore',     4500),
(18, 'SIECC Exhibition Hall',                'Surat',      6000),
(19, 'Minto Hall',                           'Bhopal',     1000),
(20, 'CODISSIA Trade Fair Complex',          'Coimbatore', 5000);

-- -----------------------------------------------------
-- 2. Organizers
-- -----------------------------------------------------
INSERT INTO Organizers (organizer_id, organizer_name, contact_email, phone_number) VALUES
(1,  'Skyline Events Pvt Ltd',      'info@skylineevents.in',      '9820010001'),
(2,  'BrightFuture Productions',    'contact@brightfuture.in',    '9820010002'),
(3,  'Elite Expo Group',            'hello@eliteexpo.in',         '9820010003'),
(4,  'Spark Entertainment',         'team@sparkent.in',           '9820010004'),
(5,  'Nexus Conferences',           'support@nexusconf.in',       '9820010005'),
(6,  'Vibrant Live Media',          'bookings@vibrantlive.in',    '9820010006'),
(7,  'Pinnacle Event Managers',     'admin@pinnacleevents.in',    '9820010007'),
(8,  'Lotus Cultural Society',      'office@lotuscultural.in',    '9820010008'),
(9,  'TechNova Summits',            'connect@technova.in',        '9820010009'),
(10, 'Rhythm & Beats Co.',          'hello@rhythmbeats.in',       '9820010010'),
(11, 'GreenLeaf Foundation',        'events@greenleaf.org.in',    '9820010011'),
(12, 'StartupBridge India',         'info@startupbridge.in',      '9820010012'),
(13, 'Stagecraft Studios',          'mail@stagecraft.in',         '9820010013'),
(14, 'Heritage Arts Council',       'contact@heritagearts.in',    '9820010014'),
(15, 'Momentum Sports Events',      'play@momentumsports.in',     '9820010015'),
(16, 'FoodieFest Organizers',       'hi@foodiefest.in',           '9820010016'),
(17, 'EduSpark Academy',            'events@eduspark.in',         '9820010017'),
(18, 'Fashion Forward Collective',  'team@fashionforward.in',     '9820010018'),
(19, 'CodeCraft Community',         'hello@codecraft.in',         '9820010019'),
(20, 'WellnessWave Events',         'care@wellnesswave.in',       '9820010020');

-- -----------------------------------------------------
-- 3. Events
-- -----------------------------------------------------
INSERT INTO Events (event_id, event_name, event_date, venue_id, organizer_id, ticket_price, total_seats, available_seats) VALUES
(1,  'Tech Summit 2027',            '2027-01-15', 1,  1,  1500.00, 5000, 1200),
(2,  'Mumbai Music Fest',           '2027-01-22', 10, 2,   800.00,  800,  150),
(3,  'AI & Data Science Expo',      '2027-02-05', 4,  3,  1200.00, 7000, 2300),
(4,  'Startup Pitch Conclave',      '2027-02-12', 2,  12, 2000.00, 8000, 3100),
(5,  'Stand-Up Comedy Night',       '2027-02-20', 6,  4,   500.00, 4000,  600),
(6,  'Pune Food Carnival',          '2027-03-01', 11, 16,  999.00, 1200,  340),
(7,  'Classical Dance Evening',     '2027-03-08', 7,  14,  350.00, 2000,  750),
(8,  'Ahmedabad Literature Fest',   '2027-03-14', 8,  8,   600.00, 1500,  420),
(9,  'Rajasthan Fashion Week',      '2027-03-21', 9,  18, 1800.00, 3000,  900),
(10, 'Global Business Forum',       '2027-04-02', 3,  5,  2500.00, 6000, 1800),
(11, 'Sunburn Beats Goa',           '2027-04-10', 14, 6,   750.00, 1800,  200),
(12, 'Kerala Art Biennale Talks',   '2027-04-18', 12, 14,  400.00,  900,  310),
(13, 'Lucknow Mushaira Night',      '2027-04-25', 13, 8,  1000.00, 2500,  870),
(14, 'International Jazz Festival', '2027-05-03', 5,  10, 3000.00, 5500, 1500),
(15, 'Chandigarh Theatre Fest',     '2027-05-09', 15, 13,  299.00,  700,  180),
(16, 'Nagpur Marathon Expo',        '2027-05-16', 16, 15,  450.00, 3500, 1100),
(17, 'EdTech Innovation Meet',      '2027-05-23', 17, 17,  900.00, 4500, 1600),
(18, 'Surat Textile & Design Expo', '2027-06-06', 18, 18, 1100.00, 6000, 2200),
(19, 'Bhopal Heritage Walk Gala',   '2027-06-13', 19, 11,  650.00, 1000,  390),
(20, 'Wellness & Yoga Retreat',     '2027-06-20', 20, 20, 1400.00, 5000, 1750);

-- -----------------------------------------------------
-- 4. Attendees
-- -----------------------------------------------------
INSERT INTO Attendees (attendee_id, name, email, phone_number) VALUES
(1,  'Aarav Sharma',     'aarav.sharma@gmail.com',     '9876500001'),
(2,  'Isha Patel',       'isha.patel@gmail.com',       '9876500002'),
(3,  'Rohan Mehta',      'rohan.mehta@yahoo.com',      '9876500003'),
(4,  'Priya Nair',       'priya.nair@gmail.com',       '9876500004'),
(5,  'Kunal Deshmukh',   'kunal.deshmukh@outlook.com', '9876500005'),
(6,  'Sneha Iyer',       'sneha.iyer@gmail.com',       '9876500006'),
(7,  'Vikram Singh',     'vikram.singh@gmail.com',     '9876500007'),
(8,  'Ananya Das',       'ananya.das@yahoo.com',       '9876500008'),
(9,  'Rahul Verma',      'rahul.verma@gmail.com',      '9876500009'),
(10, 'Neha Kulkarni',    'neha.kulkarni@gmail.com',    '9876500010'),
(11, 'Arjun Reddy',      'arjun.reddy@outlook.com',    '9876500011'),
(12, 'Meera Joshi',      'meera.joshi@gmail.com',      '9876500012'),
(13, 'Siddharth Rao',    'siddharth.rao@gmail.com',    '9876500013'),
(14, 'Pooja Bansal',     'pooja.bansal@yahoo.com',     '9876500014'),
(15, 'Aditya Chauhan',   'aditya.chauhan@gmail.com',   '9876500015'),
(16, 'Kavya Menon',      'kavya.menon@gmail.com',      '9876500016'),
(17, 'Harsh Trivedi',    'harsh.trivedi@outlook.com',  '9876500017'),
(18, 'Divya Shetty',     'divya.shetty@gmail.com',     '9876500018'),
(19, 'Manish Gupta',     'manish.gupta@gmail.com',     '9876500019'),
(20, 'Tanvi Bhosale',    'tanvi.bhosale@yahoo.com',    '9876500020');

-- -----------------------------------------------------
-- 5. Tickets
-- -----------------------------------------------------
INSERT INTO Tickets (ticket_id, event_id, attendee_id, booking_date, status) VALUES
(1,  1,  1,  '2026-11-02', 'Confirmed'),
(2,  2,  2,  '2026-11-05', 'Confirmed'),
(3,  3,  3,  '2026-11-08', 'Pending'),
(4,  4,  4,  '2026-11-10', 'Confirmed'),
(5,  5,  5,  '2026-11-12', 'Cancelled'),
(6,  6,  6,  '2026-11-15', 'Confirmed'),
(7,  7,  7,  '2026-11-18', 'Confirmed'),
(8,  8,  8,  '2026-11-20', 'Pending'),
(9,  9,  9,  '2026-11-22', 'Confirmed'),
(10, 10, 10, '2026-11-25', 'Confirmed'),
(11, 11, 11, '2026-11-27', 'Cancelled'),
(12, 12, 12, '2026-11-29', 'Confirmed'),
(13, 13, 13, '2026-12-01', 'Confirmed'),
(14, 14, 14, '2026-12-02', 'Pending'),
(15, 15, 15, '2026-12-03', 'Confirmed'),
(16, 16, 16, '2026-12-04', 'Confirmed'),
(17, 17, 17, '2026-12-05', 'Cancelled'),
(18, 18, 18, '2026-12-06', 'Confirmed'),
(19, 19, 19, '2026-12-08', 'Confirmed'),
(20, 20, 20, '2026-12-09', 'Confirmed');

-- -----------------------------------------------------
-- 6. Payments
-- (amount_paid = ticket price for successful payments, 0 otherwise)
-- -----------------------------------------------------
INSERT INTO Payments (payment_id, ticket_id, amount_paid, payment_status, payment_date) VALUES
(1,  1,  1500.00, 'Success', '2026-11-02'),
(2,  2,   800.00, 'Success', '2026-11-05'),
(3,  3,     0.00, 'Pending', '2026-11-08'),
(4,  4,  2000.00, 'Success', '2026-11-10'),
(5,  5,     0.00, 'Failed',  '2026-11-12'),
(6,  6,   999.00, 'Success', '2026-11-15'),
(7,  7,   350.00, 'Success', '2026-11-18'),
(8,  8,     0.00, 'Pending', '2026-11-20'),
(9,  9,  1800.00, 'Success', '2026-11-22'),
(10, 10, 2500.00, 'Success', '2026-11-25'),
(11, 11,    0.00, 'Failed',  '2026-11-27'),
(12, 12,  400.00, 'Success', '2026-11-29'),
(13, 13, 1000.00, 'Success', '2026-12-01'),
(14, 14,    0.00, 'Pending', '2026-12-02'),
(15, 15,  299.00, 'Success', '2026-12-03'),
(16, 16,  450.00, 'Success', '2026-12-04'),
(17, 17,    0.00, 'Failed',  '2026-12-05'),
(18, 18, 1100.00, 'Success', '2026-12-06'),
(19, 19,  650.00, 'Success', '2026-12-08'),
(20, 20, 1400.00, 'Success', '2026-12-09');




-- =====================================================
-- CRUD Operations: Event Management System (MySQL)
-- Run AFTER event_management_sample_data.sql
-- Order matters because of foreign keys:
--   CREATE / UPDATE : parents first  -> Venues, Organizers, Attendees, Events, Tickets, Payments
--   DELETE          : children first -> Payments, Tickets, Events, Attendees, Organizers, Venues
-- =====================================================


-- =====================================================
-- C : CREATE (INSERT)
-- =====================================================

-- 1. Venues
INSERT INTO Venues (venue_id, venue_name, location, capacity)
VALUES (21, 'Mahatma Mandir Convention Centre', 'Gandhinagar', 3500);

-- 2. Organizers
INSERT INTO Organizers (organizer_id, organizer_name, contact_email, phone_number)
VALUES (21, 'Horizon Event Planners', 'info@horizonevents.in', '9820010021');

-- 3. Attendees
INSERT INTO Attendees (attendee_id, name, email, phone_number)
VALUES (21, 'Rhea Kapoor', 'rhea.kapoor@gmail.com', '9876500021');

-- 4. Events (needs venue 21 and organizer 21)
INSERT INTO Events (event_id, event_name, event_date, venue_id, organizer_id, ticket_price, total_seats, available_seats)
VALUES (21, 'Gujarat Tech Meetup', '2027-07-04', 21, 21, 1000.00, 500, 500);

-- 5. Tickets (needs event 21 and attendee 21)
INSERT INTO Tickets (ticket_id, event_id, attendee_id, booking_date, status)
VALUES (21, 21, 21, '2026-12-11', 'Pending');

-- 6. Payments (needs ticket 21)
INSERT INTO Payments (payment_id, ticket_id, amount_paid, payment_status, payment_date)
VALUES (21, 21, 0.00, 'Pending', '2026-12-11');


-- =====================================================
-- R : READ (SELECT)
-- =====================================================

-- All rows from each table
SELECT * FROM Venues;
SELECT * FROM Organizers;
SELECT * FROM Attendees;
SELECT * FROM Events;
SELECT * FROM Tickets;
SELECT * FROM Payments;

-- Filtered reads
SELECT * FROM Venues     WHERE location = 'Mumbai';
SELECT * FROM Organizers WHERE organizer_name LIKE '%Events%';
SELECT * FROM Attendees  WHERE email LIKE '%@gmail.com';
SELECT * FROM Events     WHERE ticket_price > 1000 ORDER BY ticket_price DESC;
SELECT * FROM Tickets    WHERE status = 'Confirmed';
SELECT * FROM Payments   WHERE payment_status = 'Success';

-- Joined read: event with venue and organizer
SELECT e.event_id, e.event_name, e.event_date,
       v.venue_name, v.location, o.organizer_name
FROM Events e
JOIN Venues v     ON e.venue_id = v.venue_id
JOIN Organizers o ON e.organizer_id = o.organizer_id
ORDER BY e.event_date;

-- Joined read: ticket with attendee, event and payment
SELECT t.ticket_id, a.name AS attendee, e.event_name,
       t.status AS ticket_status, p.amount_paid, p.payment_status
FROM Tickets t
JOIN Attendees a ON t.attendee_id = a.attendee_id
JOIN Events e    ON t.event_id = e.event_id
LEFT JOIN Payments p ON p.ticket_id = t.ticket_id
ORDER BY t.ticket_id;


-- =====================================================
-- U : UPDATE
-- =====================================================

-- 1. Venues: change capacity
UPDATE Venues
SET capacity = 4000
WHERE venue_id = 21;

-- 2. Organizers: change phone number
UPDATE Organizers
SET phone_number = '9820099999'
WHERE organizer_id = 21;

-- 3. Attendees: change email
UPDATE Attendees
SET email = 'rhea.k@outlook.com'
WHERE attendee_id = 21;

-- 4. Events: change price and available seats
UPDATE Events
SET ticket_price = 1200.00,
    available_seats = 499
WHERE event_id = 21;

-- 5. Tickets: confirm the booking
UPDATE Tickets
SET status = 'Confirmed'
WHERE ticket_id = 21;

-- 6. Payments: mark as paid
UPDATE Payments
SET amount_paid = 1200.00,
    payment_status = 'Success'
WHERE payment_id = 21;

-- Verify updates
SELECT * FROM Venues     WHERE venue_id = 21;
SELECT * FROM Organizers WHERE organizer_id = 21;
SELECT * FROM Attendees  WHERE attendee_id = 21;
SELECT * FROM Events     WHERE event_id = 21;
SELECT * FROM Tickets    WHERE ticket_id = 21;
SELECT * FROM Payments   WHERE payment_id = 21;


-- =====================================================
-- D : DELETE (children first, then parents)
-- =====================================================

-- 6. Payments
DELETE FROM Payments   WHERE payment_id = 21;

-- 5. Tickets
DELETE FROM Tickets    WHERE ticket_id = 21;

-- 4. Events
DELETE FROM Events     WHERE event_id = 21;

-- 3. Attendees
DELETE FROM Attendees  WHERE attendee_id = 21;

-- 2. Organizers
DELETE FROM Organizers WHERE organizer_id = 21;

-- 1. Venues
DELETE FROM Venues     WHERE venue_id = 21;

-- Verify deletes (each should return 0)
SELECT COUNT(*) FROM Payments   WHERE payment_id = 21;
SELECT COUNT(*) FROM Tickets    WHERE ticket_id = 21;
SELECT COUNT(*) FROM Events     WHERE event_id = 21;
SELECT COUNT(*) FROM Attendees  WHERE attendee_id = 21;
SELECT COUNT(*) FROM Organizers WHERE organizer_id = 21;
SELECT COUNT(*) FROM Venues     WHERE venue_id = 21;


-- =====================================================
-- NOTE: Deleting the ORIGINAL sample rows (IDs 1-20)
-- Parent rows that are referenced by child rows cannot be deleted
-- (error 1451). Delete the child rows first. Example: remove ticket 5
-- DELETE FROM Payments WHERE ticket_id = 5;
-- DELETE FROM Tickets  WHERE ticket_id = 5;
-- =====================================================


-- =====================================================
-- Event Management System: Task Queries (MySQL)
-- Run after event_management_sample_data.sql
-- =====================================================


-- =====================================================
-- 1. CRUD OPERATIONS
-- Add / update / delete / search are in event_management_crud.sql
-- =====================================================


-- =====================================================
-- 2. SQL CLAUSES (WHERE, HAVING, LIMIT)
-- =====================================================

-- 2a. Upcoming events in a specific city (city is stored in Venues.location)
SELECT e.event_id, e.event_name, e.event_date, v.venue_name, v.location
FROM Events e
JOIN Venues v ON e.venue_id = v.venue_id
WHERE v.location = 'Mumbai'
  AND e.event_date >= CURDATE()
ORDER BY e.event_date;

-- 2b. Top 5 highest revenue-generating events
--     Revenue = sum of successful payments for the event's tickets
SELECT e.event_id, e.event_name,
       SUM(p.amount_paid) AS total_revenue
FROM Events e
JOIN Tickets t  ON t.event_id = e.event_id
JOIN Payments p ON p.ticket_id = t.ticket_id
WHERE p.payment_status = 'Success'
GROUP BY e.event_id, e.event_name
HAVING SUM(p.amount_paid) > 0
ORDER BY total_revenue DESC
LIMIT 5;

-- 2c. Attendees who booked tickets in the last 7 days
SELECT DISTINCT a.attendee_id, a.name, a.email, t.booking_date
FROM Attendees a
JOIN Tickets t ON t.attendee_id = a.attendee_id
WHERE t.booking_date >= CURDATE() - INTERVAL 7 DAY
ORDER BY t.booking_date DESC;


-- =====================================================
-- 3. SQL OPERATORS (AND, OR, NOT)
-- =====================================================

-- 3a. Events scheduled in December AND with more than 50% seats available
SELECT event_id, event_name, event_date, total_seats, available_seats,
       ROUND(available_seats * 100.0 / total_seats, 1) AS pct_available
FROM Events
WHERE MONTH(event_date) = 12
  AND available_seats > total_seats * 0.5;

-- 3b. Attendees who booked a ticket OR have a pending payment
SELECT DISTINCT a.attendee_id, a.name, a.email
FROM Attendees a
LEFT JOIN Tickets t  ON t.attendee_id = a.attendee_id
LEFT JOIN Payments p ON p.ticket_id = t.ticket_id
WHERE t.ticket_id IS NOT NULL
   OR p.payment_status = 'Pending';

-- 3c. Events that are NOT fully booked
SELECT event_id, event_name, total_seats, available_seats
FROM Events
WHERE NOT (available_seats = 0);


-- =====================================================
-- 4. SORTING & GROUPING (ORDER BY, GROUP BY)
-- =====================================================

-- 4a. Events sorted by date in ascending order
SELECT event_id, event_name, event_date
FROM Events
ORDER BY event_date ASC;

-- 4b. Number of attendees per event (cancelled tickets are not counted)
SELECT e.event_id, e.event_name,
       COUNT(DISTINCT t.attendee_id) AS attendee_count
FROM Events e
LEFT JOIN Tickets t ON t.event_id = e.event_id
                   AND t.status <> 'Cancelled'
GROUP BY e.event_id, e.event_name
ORDER BY attendee_count DESC, e.event_name;

-- 4c. Total revenue generated per event (successful payments only)
SELECT e.event_id, e.event_name,
       COALESCE(SUM(CASE WHEN p.payment_status = 'Success'
                         THEN p.amount_paid END), 0) AS total_revenue
FROM Events e
LEFT JOIN Tickets t  ON t.event_id = e.event_id
LEFT JOIN Payments p ON p.ticket_id = t.ticket_id
GROUP BY e.event_id, e.event_name
ORDER BY total_revenue DESC;


-- =====================================================
-- OPTIONAL: test data for query 3a
-- With the original sample data no event is in December and none has
-- more than 50% seats available, so 3a returns no rows. These updates
-- make two events match so you can see output (revert if you wish).
-- =====================================================
-- UPDATE Events SET event_date = '2027-12-20', available_seats = 1400 WHERE event_id = 7;
-- UPDATE Events SET event_date = '2027-12-28', available_seats = 600  WHERE event_id = 12;


-- =====================================================
-- Event Management System: Task Queries, Part 2 (MySQL 8+)
-- Run after event_management_sample_data.sql
-- =====================================================


-- =====================================================
-- 5. AGGREGATE FUNCTIONS (SUM, AVG, MAX, MIN, COUNT)
-- =====================================================

-- 5a. Total revenue generated from all events (successful payments only)
SELECT SUM(amount_paid) AS total_revenue
FROM Payments
WHERE payment_status = 'Success';

-- 5b. Event with the highest number of attendees
--     (the CTE returns every event if there is a tie for first place)
WITH event_attendees AS (
    SELECT e.event_id, e.event_name,
           COUNT(DISTINCT t.attendee_id) AS attendee_count
    FROM Events e
    LEFT JOIN Tickets t ON t.event_id = e.event_id
                       AND t.status <> 'Cancelled'
    GROUP BY e.event_id, e.event_name
)
SELECT event_id, event_name, attendee_count
FROM event_attendees
WHERE attendee_count = (SELECT MAX(attendee_count) FROM event_attendees);

-- 5c. Average ticket price across all events
SELECT ROUND(AVG(ticket_price), 2) AS avg_ticket_price
FROM Events;

-- 5d. Bonus: MIN, MAX, COUNT together
SELECT COUNT(*)           AS total_events,
       MIN(ticket_price)  AS cheapest_ticket,
       MAX(ticket_price)  AS costliest_ticket,
       ROUND(AVG(ticket_price), 2) AS avg_ticket_price
FROM Events;


-- =====================================================
-- 6. PRIMARY & FOREIGN KEY RELATIONSHIPS
-- =====================================================

-- 6a. An attendee cannot book the same event more than once:
--     UNIQUE constraint on the (event_id, attendee_id) pair in Tickets.
--     (The sample data already satisfies it.)
ALTER TABLE Tickets
ADD CONSTRAINT uq_event_attendee UNIQUE (event_id, attendee_id);

-- Test: this should FAIL with error 1062 (Duplicate entry),
-- because attendee 1 already booked event 1 (ticket 1).
-- INSERT INTO Tickets (ticket_id, event_id, attendee_id, booking_date, status)
-- VALUES (99, 1, 1, '2026-12-12', 'Pending');

-- 6b. Payments are linked to Tickets through a foreign key.
--     This is already part of the CREATE TABLE in the sample data file:
--         FOREIGN KEY (ticket_id) REFERENCES Tickets(ticket_id)
--     If your Payments table was created WITHOUT it, add it with:
-- ALTER TABLE Payments
-- ADD CONSTRAINT fk_payments_ticket
-- FOREIGN KEY (ticket_id) REFERENCES Tickets(ticket_id);

-- Test: this should FAIL with error 1452, because ticket 999 does not exist.
-- INSERT INTO Payments (payment_id, ticket_id, amount_paid, payment_status, payment_date)
-- VALUES (99, 999, 500.00, 'Pending', '2026-12-12');

-- Verify the constraints that exist
SHOW CREATE TABLE Payments;
SHOW CREATE TABLE Tickets;

SELECT TABLE_NAME, CONSTRAINT_NAME, COLUMN_NAME,
       REFERENCED_TABLE_NAME, REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = DATABASE()
  AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME;


-- =====================================================
-- 7. JOINS
-- =====================================================

-- 7a. INNER JOIN: event details with venue information
SELECT e.event_id, e.event_name, e.event_date, e.ticket_price,
       v.venue_name, v.location, v.capacity
FROM Events e
INNER JOIN Venues v ON e.venue_id = v.venue_id
ORDER BY e.event_date;

-- 7b. LEFT JOIN: attendees who booked a ticket but did not complete payment
--     (no payment row, or payment is Pending / Failed)
SELECT DISTINCT a.attendee_id, a.name, a.email,
       t.ticket_id, t.status AS ticket_status,
       p.payment_status
FROM Attendees a
INNER JOIN Tickets t  ON t.attendee_id = a.attendee_id
LEFT JOIN  Payments p ON p.ticket_id = t.ticket_id
WHERE p.payment_id IS NULL
   OR p.payment_status <> 'Success'
ORDER BY a.attendee_id;

-- 7c. RIGHT JOIN: events without any attendees
--     (returns no rows on the sample data because every event has a ticket)
SELECT e.event_id, e.event_name, e.event_date
FROM Tickets t
RIGHT JOIN Events e ON t.event_id = e.event_id
WHERE t.ticket_id IS NULL;

-- 7d. FULL OUTER JOIN: attendees who have not booked any ticket
--     MySQL has no FULL OUTER JOIN, so it is built as LEFT JOIN UNION RIGHT JOIN.
SELECT x.attendee_id, x.name, x.email
FROM (
    SELECT a.attendee_id, a.name, a.email, t.ticket_id
    FROM Attendees a
    LEFT JOIN Tickets t ON t.attendee_id = a.attendee_id
    UNION
    SELECT a.attendee_id, a.name, a.email, t.ticket_id
    FROM Attendees a
    RIGHT JOIN Tickets t ON t.attendee_id = a.attendee_id
) x
WHERE x.ticket_id IS NULL;
-- (returns no rows on the sample data because all 20 attendees have a ticket)

-- To see output for 7c and 7d, add test rows, run the queries, then remove them:
-- INSERT INTO Attendees (attendee_id, name, email, phone_number)
-- VALUES (22, 'Test Attendee', 'test@example.com', '9000000000');
-- INSERT INTO Events (event_id, event_name, event_date, venue_id, organizer_id, ticket_price, total_seats, available_seats)
-- VALUES (22, 'Test Event', '2027-09-01', 1, 1, 500.00, 100, 100);
-- ...run 7c and 7d...
-- DELETE FROM Events    WHERE event_id = 22;
-- DELETE FROM Attendees WHERE attendee_id = 22;


-- =====================================================
-- 8. SUBQUERIES
-- =====================================================

-- 8a. Events whose revenue is above the average revenue per event
--     (average is taken over all events, including those with no sales)
SELECT e.event_id, e.event_name,
       SUM(p.amount_paid) AS event_revenue
FROM Events e
JOIN Tickets t  ON t.event_id = e.event_id
JOIN Payments p ON p.ticket_id = t.ticket_id
WHERE p.payment_status = 'Success'
GROUP BY e.event_id, e.event_name
HAVING SUM(p.amount_paid) > (
    SELECT AVG(per_event.revenue)
    FROM (
        SELECT COALESCE(SUM(CASE WHEN p2.payment_status = 'Success'
                                 THEN p2.amount_paid END), 0) AS revenue
        FROM Events e2
        LEFT JOIN Tickets t2  ON t2.event_id = e2.event_id
        LEFT JOIN Payments p2 ON p2.ticket_id = t2.ticket_id
        GROUP BY e2.event_id
    ) per_event
)
ORDER BY event_revenue DESC;

-- 8b. Bonus: events priced above the average ticket price
SELECT event_id, event_name, ticket_price
FROM Events
WHERE ticket_price > (SELECT AVG(ticket_price) FROM Events)
ORDER BY ticket_price DESC;


-- =====================================================
-- Event Management System: Task Queries, Part 3 (MySQL 8+)
-- Run after event_management_sample_data.sql
-- =====================================================


-- =====================================================
-- 8 (continued). SUBQUERIES / GROUP + HAVING
-- =====================================================

-- 8c. Attendees who booked tickets for multiple events
SELECT a.attendee_id, a.name, a.email
FROM Attendees a
WHERE a.attendee_id IN (
    SELECT attendee_id
    FROM Tickets
    GROUP BY attendee_id
    HAVING COUNT(DISTINCT event_id) > 1
);
-- (returns no rows on the sample data: each attendee has exactly one ticket)

-- 8d. Organizers who have managed more than 3 events
SELECT o.organizer_id, o.organizer_name, COUNT(e.event_id) AS events_managed
FROM Organizers o
JOIN Events e ON e.organizer_id = o.organizer_id
GROUP BY o.organizer_id, o.organizer_name
HAVING COUNT(e.event_id) > 3;
-- (returns no rows on the sample data: the most any organizer has is 2)

-- To see output for 8c and 8d, run these test changes, then the queries, then revert:
-- INSERT INTO Tickets (ticket_id, event_id, attendee_id, booking_date, status)
-- VALUES (31, 2, 1, '2026-12-10', 'Confirmed');            -- attendee 1 now has 2 events
-- UPDATE Events SET organizer_id = 1 WHERE event_id IN (2, 3, 4);  -- organizer 1 now has 4 events
-- ...run 8c and 8d...
-- DELETE FROM Tickets WHERE ticket_id = 31;
-- UPDATE Events SET organizer_id = 2  WHERE event_id = 2;
-- UPDATE Events SET organizer_id = 3  WHERE event_id = 3;
-- UPDATE Events SET organizer_id = 12 WHERE event_id = 4;


-- =====================================================
-- 9. DATE & TIME FUNCTIONS
-- =====================================================

-- 9a. Extract the month from event_date to analyze event trends
SELECT event_id, event_name, event_date,
       MONTH(event_date)     AS event_month,
       MONTHNAME(event_date) AS month_name
FROM Events
ORDER BY event_date;

-- 9a (trend). Number of events per month
SELECT MONTH(event_date) AS month_no,
       MONTHNAME(event_date) AS month_name,
       COUNT(*) AS events_count
FROM Events
GROUP BY MONTH(event_date), MONTHNAME(event_date)
ORDER BY month_no;

-- 9b. Days remaining for upcoming events
SELECT event_id, event_name, event_date,
       DATEDIFF(event_date, CURDATE()) AS days_remaining
FROM Events
WHERE event_date >= CURDATE()
ORDER BY days_remaining;

-- 9c. Format payment_date as YYYY-MM-DD HH:MM:SS
--     (payment_date is a DATE column, so the time part shows 00:00:00.
--      Change the column to DATETIME if you need real times.)
SELECT payment_id, payment_date,
       DATE_FORMAT(payment_date, '%Y-%m-%d %H:%i:%s') AS payment_datetime
FROM Payments;


-- =====================================================
-- 10. STRING MANIPULATION FUNCTIONS
-- =====================================================

-- 10a. Organizer names in uppercase
SELECT organizer_id, UPPER(organizer_name) AS organizer_name_upper
FROM Organizers;

-- 10b. Remove extra spaces from attendee names
SELECT attendee_id, name, TRIM(name) AS trimmed_name
FROM Attendees;

-- 10c. Replace NULL (and blank) emails with "Not Provided"
--      (email is NOT NULL in this schema, so the sample data shows real emails;
--       the query is still correct for tables that allow NULLs)
SELECT attendee_id, name,
       COALESCE(NULLIF(TRIM(email), ''), 'Not Provided') AS email
FROM Attendees;


-- =====================================================
-- 11. WINDOW FUNCTIONS
-- =====================================================

-- 11a. Rank events by total revenue earned (successful payments)
WITH event_revenue AS (
    SELECT e.event_id, e.event_name,
           COALESCE(SUM(CASE WHEN p.payment_status = 'Success'
                             THEN p.amount_paid END), 0) AS total_revenue
    FROM Events e
    LEFT JOIN Tickets t  ON t.event_id = e.event_id
    LEFT JOIN Payments p ON p.ticket_id = t.ticket_id
    GROUP BY e.event_id, e.event_name
)
SELECT event_id, event_name, total_revenue,
       RANK()       OVER (ORDER BY total_revenue DESC) AS revenue_rank,
       DENSE_RANK() OVER (ORDER BY total_revenue DESC) AS dense_rank_no
FROM event_revenue
ORDER BY revenue_rank, event_id;

-- 11b. Cumulative sum of ticket sales over time (successful payments)
SELECT p.payment_id, p.payment_date, p.amount_paid,
       SUM(p.amount_paid) OVER (
           ORDER BY p.payment_date, p.payment_id
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS cumulative_sales
FROM Payments p
WHERE p.payment_status = 'Success'
ORDER BY p.payment_date, p.payment_id;

-- 11c. Running total of attendees registered per event (cancelled tickets excluded)
SELECT t.event_id, e.event_name, t.ticket_id, t.attendee_id, t.booking_date,
       COUNT(*) OVER (
           PARTITION BY t.event_id
           ORDER BY t.booking_date, t.ticket_id
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS running_attendee_total
FROM Tickets t
JOIN Events e ON e.event_id = t.event_id
WHERE t.status <> 'Cancelled'
ORDER BY t.event_id, t.booking_date, t.ticket_id;
-- (each event has only one booking in the sample data, so the total is 1 everywhere.
--  Add a few tickets for one event to see it grow:)
-- INSERT INTO Tickets (ticket_id, event_id, attendee_id, booking_date, status) VALUES
-- (32, 1, 2, '2026-12-10', 'Confirmed'),
-- (33, 1, 3, '2026-12-11', 'Confirmed'),
-- (34, 1, 4, '2026-12-12', 'Confirmed');
-- ...run 11c, then remove them:
-- DELETE FROM Tickets WHERE ticket_id IN (32, 33, 34);


-- =====================================================
-- 12. CASE EXPRESSIONS
-- =====================================================

-- 12a. Categorize events by demand
SELECT event_id, event_name, total_seats, available_seats,
       ROUND(available_seats * 100.0 / total_seats, 1) AS pct_available,
       CASE
           WHEN available_seats < total_seats * 0.20 THEN 'High Demand'
           WHEN available_seats BETWEEN total_seats * 0.20 AND total_seats * 0.50 THEN 'Moderate Demand'
           ELSE 'Low Demand'
       END AS demand_category
FROM Events
ORDER BY pct_available;

-- 12b. Assign payment status labels
SELECT payment_id, ticket_id, amount_paid, payment_status,
       CASE
           WHEN payment_status = 'Success' THEN 'Successful'
           WHEN payment_status = 'Failed'  THEN 'Failed'
           ELSE 'Pending'
       END AS payment_label
FROM Payments;