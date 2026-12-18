SELECT disaster_name, disaster_type, severity, start_date, status
FROM disaster
WHERE severity >= 4
ORDER BY severity DESC, start_date DESC;


SELECT first_name, last_name, email, skill
FROM volunteer
WHERE skill IN ('Paramedic', 'Nurse', 'Doctor', 'First Aid')AND email LIKE '%@gmail.com'
ORDER BY last_name;


SELECT first_name, last_name, health_status, registered_on
FROM victim
WHERE registered_on BETWEEN '2026-02-01' AND '2026-03-31'AND phone IS NULL
ORDER BY registered_on;


SELECT d.disaster_name, d.disaster_type, d.status,l.city, l.region, l.country
FROM disaster d
JOIN location l ON d.location_id = l.location_id
ORDER BY l.country, l.city;


SELECT rt.team_name, rt.specialty, d.disaster_name, l.city,dep.deploy_date,dep.return_date, dep.task
FROM deployment dep
JOIN rescue_team rt ON dep.team_id = rt.team_id
JOIN disaster d ON dep.disaster_id = d.disaster_id
JOIN location l ON d.location_id = l.location_id
ORDER BY dep.deploy_date;


SELECT rt.team_name, rt.specialty, COUNT(v.volunteer_id) AS volunteer_count
FROM rescue_team rt
LEFT JOIN volunteer v ON rt.team_id = v.team_id
GROUP BY rt.team_id, rt.team_name, rt.specialty
ORDER BY volunteer_count DESC, rt.team_name;


SELECT d.disaster_name,
COUNT(dn.donation_id) AS number_of_donations,
SUM(dn.amount) AS total_donated
FROM disaster d
JOIN donation dn ON d.disaster_id = dn.disaster_id
GROUP BY d.disaster_id, d.disaster_name
HAVING SUM(dn.amount) > 50000
ORDER BY total_donated DESC;


SELECT s.shelter_name, s.capacity, s.current_occupancy,
ROUND(100.0 * s.current_occupancy / s.capacity, 1) AS percent_full
FROM shelter s
WHERE s.current_occupancy > 0.8 * s.capacity
AND s.location_id IN (SELECT location_id
FROM disaster
WHERE status IN ('Active', 'Contained'))
ORDER BY percent_full DESC;
