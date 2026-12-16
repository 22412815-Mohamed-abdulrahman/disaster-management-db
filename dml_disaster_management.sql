INSERT INTO location (city, region, population) VALUES
    ('Nicosia',   'Nicosia District',   330000),
    ('Famagusta', 'Famagusta District',  80000),
    ('Kyrenia',   'Kyrenia District',    70000),
    ('Limassol',  'Limassol District',  240000),
    ('Larnaca',   'Larnaca District',   150000),
    ('Paphos',    'Paphos District',     95000);

INSERT INTO location (city, region, country, population) VALUES
    ('Antakya',  'Hatay',    'Turkey', 400000),
    ('Izmir',    'Aegean',   'Turkey', 4400000),
    ('Athens',   'Attica',   'Greece', 660000),
    ('Valencia', 'Valencia', 'Spain',  800000);

INSERT INTO rescue_team (team_name, specialty, base_city, max_members) VALUES
    ('Phoenix Search Unit',       'Search and Rescue', 'Nicosia',   15),
    ('Red Crescent Medical Team', 'Medical',           'Famagusta', 12),
    ('Blue Shield Firefighters',  'Firefighting',      'Limassol',  20),
    ('Island Logistics Corps',    'Logistics',         'Larnaca',   10),
    ('Kyrenia Mountain Rescue',   'Search and Rescue', 'Kyrenia',    8),
    ('Aegean Medical Responders', 'Medical',           'Izmir',     14),
    ('Paphos Wildfire Brigade',   'Firefighting',      'Paphos',    18);

INSERT INTO rescue_team (team_name, specialty, base_city) VALUES
    ('Rapid Supply Network',      'Logistics',         'Nicosia');

INSERT INTO resource (resource_name, category, unit, unit_cost) VALUES
    ('Bottled Water',              'Water',    'litre',   0.40),
    ('Food Parcel',                'Food',     'box',    25.00),
    ('First Aid Kit',              'Medical',  'kit',    18.50),
    ('Blanket',                    'Shelter',  'piece',  12.00),
    ('Family Tent',                'Shelter',  'piece', 150.00),
    ('Baby Formula',               'Food',     'can',     9.75),
    ('Winter Jacket',              'Clothing', 'piece',  30.00),
    ('Hygiene Kit',                'Medical',  'kit',     8.00),
    ('Water Purification Tablets', 'Water',    'pack',    4.50),
    ('Camp Bed',                   'Shelter',  'piece',  45.00);

INSERT INTO disaster (disaster_name, disaster_type, severity, start_date, end_date, status, location_id) VALUES
    ('Hatay Earthquake',        'Earthquake', 5, '2026-02-06', '2026-04-30', 'Closed',    7),
    ('Paphos Forest Fire',      'Wildfire',   4, '2026-07-18', '2026-07-29', 'Closed',    6),
    ('Limassol Flash Flood',    'Flood',      3, '2026-01-14', '2026-01-20', 'Closed',    4),
    ('Larnaca Winter Storm',    'Storm',      2, '2026-03-03', '2026-03-05', 'Closed',    5),
    ('Izmir Earthquake',        'Earthquake', 4, '2026-05-22', '2026-06-15', 'Closed',    8),
    ('Attica Wildfires',        'Wildfire',   5, '2026-08-10', '2026-08-25', 'Closed',    9),
    ('Valencia Floods',         'Flood',      4, '2026-10-29', NULL,         'Contained', 10),
    ('Kyrenia Landslide',       'Landslide',  2, '2026-11-28', NULL,         'Active',    3);

INSERT INTO disaster (disaster_name, disaster_type, severity, start_date, location_id) VALUES
    ('Nicosia Flood',           'Flood',      3, '2026-12-02', 1);

INSERT INTO disaster (disaster_name, disaster_type, severity, start_date, end_date, status, location_id) VALUES
    ('Famagusta Storm Surge',   'Storm',      3, '2026-09-12', '2026-09-14', 'Closed',    2),
    ('Limassol Hills Wildfire', 'Wildfire',   3, '2026-06-03', '2026-06-09', 'Closed',    4),
    ('Paphos Coastal Storm',    'Storm',      1, '2026-11-05', '2026-11-06', 'Closed',    6);

INSERT INTO shelter (shelter_name, address, capacity, current_occupancy, location_id) VALUES
    ('Antakya Tent City',        'Hatay Stadium grounds',  500, 470, 7),
    ('Antakya Sports Hall',      'Iskenderun Road 12',     200, 120, 7),
    ('Paphos Municipal Hall',    'Makariou Avenue 5',      150,  40, 6);

INSERT INTO shelter (shelter_name, address, capacity, location_id) VALUES
    ('Limassol School Shelter',  'Anexartisias Street 88', 120,      4);

INSERT INTO shelter (shelter_name, address, capacity, current_occupancy, location_id) VALUES
    ('Izmir Fairground Camp',    'Kultur Park',            400, 150, 8),
    ('Athens Olympic Hall',      'Marousi',                300,  95, 9),
    ('Valencia Pavilion',        'Feria Valencia',         250, 230, 10),
    ('Kyrenia Community Centre', 'Harbour Street 3',        80,  70, 3),
    ('Nicosia Youth Centre',     'Ataturk Square 1',       150,  60, 1),
    ('Famagusta Sports Complex', 'Salamis Road',           180,  20, 2);

INSERT INTO volunteer (first_name, last_name, email, phone, skill, join_date, team_id) VALUES
    ('Can',     'Yildiz',  'can.yildiz@gmail.com',     '+90 533 100 2000', 'Paramedic',          '2025-03-10', 2),
    ('Maria',   'Pappa',   'maria.pappa@outlook.com',  '+357 99 100 200',  'Search Dog Handler', '2024-11-02', 1),
    ('Kerem',   'Aksoy',   'kerem.aksoy@ciu.edu.tr',   '+90 548 300 4000', 'Driver',             '2025-09-15', 4),
    ('Sara',    'Lopez',   'sara.lopez@gmail.com',     '+34 611 222 333',  'Firefighter',        '2023-06-20', 3),
    ('Yusuf',   'Erkan',   'yusuf.erkan@yahoo.com',    '+90 542 500 6000', 'Rope Rescue',        '2024-02-14', 5),
    ('Anna',    'Ioannou', 'anna.ioannou@gmail.com',   '+357 96 700 800',  'Nurse',              '2025-01-05', 2),
    ('Mert',    'Polat',   'mert.polat@ciu.edu.tr',    '+90 548 900 1000', 'Logistics Planner',  '2025-10-01', 8),
    ('Elena',   'Rossi',   'elena.rossi@redcross.org', '+39 320 111 222',  'Doctor',             '2022-08-30', 6),
    ('Giorgos', 'Hadjis',  'giorgos.hadjis@gmail.com', '+357 99 333 444',  'Firefighter',        '2024-05-17', 7),
    ('Nadia',   'Saleh',   'nadia.saleh@gmail.com',    '+90 533 555 6666', 'Translator',         '2026-02-08', NULL),
    ('Omer',    'Tas',     'omer.tas@hotmail.com',     '+90 532 777 8888', 'Heavy Machinery',    '2026-02-07', 1);

INSERT INTO volunteer (first_name, last_name, email, phone, skill, team_id) VALUES
    ('Lina',    'Haddad',  'lina.haddad@gmail.com',    '+90 548 121 3434', 'Psychologist',       NULL);

INSERT INTO volunteer (first_name, last_name, email, phone, skill, join_date, team_id) VALUES
    ('Tomas',   'Novak',   'tomas.novak@gmail.com',    '+420 601 222 333', 'Drone Operator',     '2025-12-01', 5),
    ('Deniz',   'Kara',    'deniz.kara@ciu.edu.tr',    '+90 548 454 5656', 'Cook',               '2026-03-20', 4),
    ('Hana',    'Kim',     'hana.kim@gmail.com',       '+82 10 1234 5678', 'First Aid',          '2026-07-19', 7);

INSERT INTO victim (first_name, last_name, gender, birth_date, phone, health_status, registered_on, disaster_id, shelter_id) VALUES
    ('Mehmet',    'Yilmaz',       'M', '1978-03-12', '+90 532 111 2233', 'Injured',  '2026-02-07', 1,  1),
    ('Ayse',      'Demir',        'F', '1985-07-25', '+90 533 222 3344', 'Safe',     '2026-02-07', 1,  1),
    ('Emre',      'Kaya',         'M', '2012-11-02', NULL,               'Safe',     '2026-02-08', 1,  1),
    ('Fatma',     'Celik',        'F', '1950-01-30', '+90 535 444 5566', 'Critical', '2026-02-08', 1,  2),
    ('Hasan',     'Ozturk',       'M', '1990-09-14', '+90 536 555 6677', 'Missing',  '2026-02-09', 1,  NULL),
    ('Zeynep',    'Arslan',       'F', '2001-04-19', '+90 537 666 7788', 'Deceased', '2026-02-07', 1,  NULL),
    ('Andreas',   'Georgiou',     'M', '1969-06-05', '+357 99 123456',   'Injured',  '2026-07-18', 2,  3),
    ('Eleni',     'Christou',     'F', '1995-12-22', '+357 99 234567',   'Safe',     '2026-07-19', 2,  3),
    ('Nikos',     'Pavlou',       'M', '1982-02-17', '+357 96 345678',   'Safe',     '2026-01-14', 3,  4),
    ('Maria',     'Ioannou',      'F', '1974-08-09', '+357 97 456789',   'Injured',  '2026-01-15', 3,  NULL),
    ('Christos',  'Nicolaou',     'M', '1960-10-27', NULL,               'Safe',     '2026-03-03', 4,  NULL),
    ('Selin',     'Aydin',        'F', '1988-05-11', '+90 538 777 8899', 'Injured',  '2026-05-22', 5,  5),
    ('Burak',     'Sahin',        'M', '1999-03-03', '+90 539 888 9900', 'Safe',     '2026-05-23', 5,  5),
    ('Elif',      'Koc',          'F', '2015-09-29', NULL,               'Safe',     '2026-05-23', 5,  5),
    ('Dimitris',  'Papadopoulos', 'M', '1957-11-15', '+30 694 111 2222', 'Critical', '2026-08-11', 6,  6),
    ('Sofia',     'Katsarou',     'F', '1992-01-08', '+30 694 222 3333', 'Safe',     '2026-08-12', 6,  6),
    ('Javier',    'Garcia',       'M', '1980-04-21', '+34 612 111 222',  'Injured',  '2026-10-30', 7,  7),
    ('Lucia',     'Martinez',     'F', '1986-06-30', '+34 612 333 444',  'Safe',     '2026-10-30', 7,  7),
    ('Pablo',     'Sanchez',      'M', '2010-02-14', NULL,               'Safe',     '2026-10-31', 7,  7),
    ('Carmen',    'Lopez',        'F', '1945-12-01', '+34 612 555 666',  'Missing',  '2026-11-01', 7,  NULL),
    ('Ahmet',     'Kurt',         'M', '1983-08-18', '+90 548 111 2233', 'Injured',  '2026-11-28', 8,  8),
    ('Derya',     'Ozkan',        'F', '1997-10-05', '+90 548 222 3344', 'Safe',     '2026-11-29', 8,  8);

INSERT INTO victim (first_name, last_name, gender, birth_date, phone, health_status, disaster_id, shelter_id) VALUES
    ('Omar',      'Haddad',       'M', '2003-07-07', '+90 533 999 0011', 'Injured',  9,  9);

INSERT INTO victim (first_name, last_name, gender, birth_date, phone, disaster_id, shelter_id) VALUES
    ('Leyla',     'Erdem',        'F', '1979-03-23', '+90 542 123 4567', 9,  9);

INSERT INTO victim (first_name, last_name, gender, birth_date, phone, health_status, registered_on, disaster_id, shelter_id) VALUES
    ('Kemal',     'Arik',         'M', '1965-05-16', NULL,               'Safe',     '2026-09-12', 10, 10),
    ('Petros',    'Andreou',      'M', '1971-01-19', '+357 99 765432',   'Injured',  '2026-06-04', 11, 4),
    ('Irini',     'Kyriakou',     'F', '1993-09-09', '+357 96 112233',   'Safe',     '2026-11-05', 12, 3);

INSERT INTO deployment (team_id, disaster_id, deploy_date, return_date, task) VALUES
    (1, 1,  '2026-02-06', '2026-03-15', 'Search collapsed buildings in Antakya'),
    (2, 1,  '2026-02-07', '2026-04-10', 'Run field hospital and triage'),
    (4, 1,  '2026-02-08', '2026-04-30', 'Deliver supplies to the tent city'),
    (7, 2,  '2026-07-18', '2026-07-29', 'Fight the forest fire front'),
    (3, 2,  '2026-07-19', '2026-07-28', 'Protect villages near the fire'),
    (4, 3,  '2026-01-14', '2026-01-19', 'Pump water and deliver sandbags'),
    (1, 5,  '2026-05-22', '2026-06-10', 'Rescue trapped residents'),
    (6, 5,  '2026-05-22', '2026-06-15', 'Medical care at the fairground camp'),
    (3, 6,  '2026-08-10', '2026-08-25', 'Firefighting support in Attica'),
    (2, 7,  '2026-10-30', NULL,         'Mobile clinic for flood victims'),
    (8, 7,  '2026-10-31', '2026-11-25', 'Set up supply chain to Valencia'),
    (5, 8,  '2026-11-28', NULL,         'Search the landslide area'),
    (8, 9,  '2026-12-03', NULL,         'Distribute supplies in Nicosia'),
    (7, 11, '2026-06-03', '2026-06-09', 'Contain the hill fire'),
    (5, 12, '2026-11-05', '2026-11-06', 'Coastal rescue patrol');

INSERT INTO distribution (resource_id, shelter_id, disaster_id, quantity, distribution_date) VALUES
    (1,  1,  1,  5000, '2026-02-08'),
    (2,  1,  1,   800, '2026-02-09'),
    (5,  1,  1,   120, '2026-02-10'),
    (4,  1,  1,   600, '2026-02-10'),
    (3,  2,  1,   150, '2026-02-11'),
    (6,  2,  1,    90, '2026-02-15'),
    (7,  1,  1,   400, '2026-02-20'),
    (1,  3,  2,  1200, '2026-07-19'),
    (8,  3,  2,   100, '2026-07-20'),
    (2,  4,  3,    60, '2026-01-15'),
    (10, 4,  3,    40, '2026-01-15'),
    (1,  5,  5,  3000, '2026-05-23'),
    (2,  5,  5,   350, '2026-05-24'),
    (3,  5,  5,   120, '2026-05-25'),
    (1,  6,  6,  2000, '2026-08-12'),
    (8,  6,  6,   150, '2026-08-13'),
    (2,  7,  7,   300, '2026-10-31'),
    (9,  7,  7,   500, '2026-11-02'),
    (4,  8,  8,    80, '2026-11-29'),
    (7,  8,  8,    60, '2026-12-01');

INSERT INTO distribution (resource_id, shelter_id, disaster_id, quantity) VALUES
    (2,  9,  9,   100);

INSERT INTO distribution (resource_id, shelter_id, disaster_id, quantity, distribution_date) VALUES
    (4,  10, 10,   50, '2026-09-13'),
    (3,  4,  11,   30, '2026-06-05'),
    (2,  9,  9,   100, '2026-12-05');

INSERT INTO donation (donor_name, donor_type, amount, donation_date, disaster_id) VALUES
    ('Cyprus Red Crescent',       'NGO',         50000.00, '2026-02-08', 1),
    ('TechNova Ltd',              'Company',    120000.00, '2026-02-10', 1),
    ('Ahmet Kaya',                'Individual',    500.00, '2026-02-11', 1),
    ('Government of Cyprus',      'Government', 250000.00, '2026-02-15', 1),
    ('Maria Georgiou',            'Individual',    150.00, '2026-01-16', 3),
    ('Limassol Rotary Club',      'NGO',          8000.00, '2026-01-20', 3),
    ('Paphos Hotels Association', 'Company',     30000.00, '2026-07-21', 2),
    ('Anonymous',                 'Individual',   1000.00, '2026-07-25', 2),
    ('Izmir Chamber of Commerce', 'Company',     75000.00, '2026-05-25', 5),
    ('Global Relief Fund',        'NGO',         40000.00, '2026-06-02', 5),
    ('Hellenic Aid',              'Government',  90000.00, '2026-08-15', 6),
    ('Sofia Nikolaidou',          'Individual',    300.00, '2026-08-20', 6),
    ('Valencia City Council',     'Government',  60000.00, '2026-11-02', 7),
    ('Mediterranean Shipping Co', 'Company',     45000.00, '2026-11-10', 7),
    ('Larnaca Lions Club',        'NGO',          2500.00, '2026-03-06', 4),
    ('Famagusta Municipality',    'Government',  12000.00, '2026-09-15', 10),
    ('CIU Student Council',       'NGO',          1800.00, '2026-12-04', 8);

INSERT INTO donation (donor_name, amount, disaster_id) VALUES
    ('Elena Petrou',                               200.00,               9);

INSERT INTO donation (donor_name, donor_type, amount, donation_date, disaster_id) VALUES
    ('Kyrenia Marina Ltd',        'Company',      9500.00, '2026-12-01', 8),
    ('Hasan Yildirim',            'Individual',    750.00, '2026-06-05', 11),
    ('Test Donor',                'Individual',     50.00, '2026-10-01', 10);

UPDATE disaster
SET    status = 'Closed',
       end_date = '2026-12-10'
WHERE  disaster_id = 7;

UPDATE deployment
SET    return_date = '2026-12-10'
WHERE  deployment_id = 10;

UPDATE victim
SET    health_status = 'Safe',
       shelter_id = 7
WHERE  victim_id = 20;

UPDATE shelter
SET    current_occupancy = current_occupancy + 15
WHERE  shelter_id = 9;

UPDATE resource
SET    unit_cost = ROUND(unit_cost * 1.10, 2)
WHERE  category = 'Food';

UPDATE volunteer
SET    team_id = 2
WHERE  volunteer_id = 10;

DELETE FROM donation
WHERE  donation_id = 21;

DELETE FROM distribution
WHERE  distribution_id = 24;

DELETE FROM volunteer
WHERE  email = 'tomas.novak@gmail.com';

DELETE FROM disaster
WHERE  disaster_id = 12;

SELECT * FROM location     ORDER BY location_id;
SELECT * FROM rescue_team  ORDER BY team_id;
SELECT * FROM resource     ORDER BY resource_id;
SELECT * FROM disaster     ORDER BY disaster_id;
SELECT * FROM shelter      ORDER BY shelter_id;
SELECT * FROM volunteer    ORDER BY volunteer_id;
SELECT * FROM victim       ORDER BY victim_id;
SELECT * FROM deployment   ORDER BY deployment_id;
SELECT * FROM distribution ORDER BY distribution_id;
SELECT * FROM donation     ORDER BY donation_id;
