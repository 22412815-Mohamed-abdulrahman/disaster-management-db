INSERT INTO location (city, region, population) 
  VALUES
    ('Nicosia',   'Nicosia District',   330000),
    ('Famagusta', 'Famagusta District',  80000),
    ('Kyrenia',   'Kyrenia District',    70000),
    ('Limassol',  'Limassol District',  240000),
    ('Larnaca',   'Larnaca District',   150000),
    ('Paphos',    'Paphos District',     95000);

INSERT INTO location (city, region, country, population) 
  VALUES
    ('Antakya',  'Hatay',    'Turkey', 400000),
    ('Izmir',    'Aegean',   'Turkey', 4400000),
    ('Athens',   'Attica',   'Greece', 660000),
    ('Valencia', 'Valencia', 'Spain',  800000);

INSERT INTO rescue_team (team_name, specialty, base_city, max_members) 
  VALUES
    ('Phoenix Search Unit',       'Search and Rescue', 'Nicosia',   15),
    ('Red Crescent Medical Team', 'Medical',           'Famagusta', 12),
    ('Blue Shield Firefighters',  'Firefighting',      'Limassol',  20),
    ('Island Logistics Corps',    'Logistics',         'Larnaca',   10),
    ('Kyrenia Mountain Rescue',   'Search and Rescue', 'Kyrenia',    8),
    ('Aegean Medical Responders', 'Medical',           'Izmir',     14),
    ('Paphos Wildfire Brigade',   'Firefighting',      'Paphos',    18);

INSERT INTO rescue_team (team_name, specialty, base_city) 
  VALUES
    ('Rapid Supply Network',      'Logistics',         'Nicosia');
