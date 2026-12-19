
SELECT
    donation_id,
    UPPER(donor_type) AS donor_category,
    INITCAP(donor_name) AS formatted_donor_name,
    LENGTH(donor_name) AS name_length,
    CONCAT(donor_name, ' - ', donor_type) AS donor_information
FROM donation
ORDER BY LENGTH(donor_name) DESC;




SELECT
    victim_id,
    first_name,
    last_name,
    birth_date,
    registered_on,
    EXTRACT(YEAR FROM AGE(registered_on, birth_date))
        AS age_at_registration,
    EXTRACT(MONTH FROM registered_on)
        AS registration_month
FROM victim
WHERE birth_date IS NOT NULL
ORDER BY age_at_registration DESC;




SELECT
    category,
    COUNT(resource_id) AS total_resources,
    ROUND(AVG(unit_cost), 2) AS average_cost,
    MIN(unit_cost) AS cheapest_resource,
    MAX(unit_cost) AS most_expensive_resource,
    ROUND(SUM(unit_cost), 2) AS total_unit_cost
FROM resource
GROUP BY category
ORDER BY average_cost DESC;




SELECT
    v.volunteer_id,
    v.first_name,
    v.last_name,
    v.email,
    v.skill
FROM volunteer v
WHERE NOT EXISTS (
    SELECT 1
    FROM rescue_team rt
    WHERE rt.team_id = v.team_id
)
ORDER BY v.last_name;




SELECT
    d.disaster_name,
    s.shelter_name,
    COUNT(DISTINCT r.resource_id) AS different_resources,
    SUM(ds.quantity) AS total_quantity,
    ROUND(SUM(ds.quantity * r.unit_cost), 2)
        AS total_distribution_cost
FROM distribution ds
JOIN resource r
    ON ds.resource_id = r.resource_id
JOIN shelter s
    ON ds.shelter_id = s.shelter_id
JOIN disaster d
    ON ds.disaster_id = d.disaster_id
GROUP BY
    d.disaster_id,
    d.disaster_name,
    s.shelter_id,
    s.shelter_name
ORDER BY total_distribution_cost DESC;




SELECT
    rt.team_name,
    rt.specialty,
    COUNT(dep.deployment_id) AS total_deployments,
    RANK() OVER (
        ORDER BY COUNT(dep.deployment_id) DESC
    ) AS team_rank
FROM rescue_team rt
LEFT JOIN deployment dep
    ON rt.team_id = dep.team_id
GROUP BY
    rt.team_id,
    rt.team_name,
    rt.specialty
ORDER BY team_rank;




SELECT
    disaster_name,
    disaster_type,
    severity,
    start_date,
    end_date,
    COALESCE(end_date, CURRENT_DATE) - start_date
        AS duration_days,
    CASE
        WHEN severity = 5 THEN 'Catastrophic'
        WHEN severity = 4 THEN 'Severe'
        WHEN severity = 3 THEN 'Moderate'
        WHEN severity = 2 THEN 'Minor'
        ELSE 'Low'
    END AS severity_level
FROM disaster
ORDER BY severity DESC, duration_days DESC;




SELECT
    d.disaster_name,
    COUNT(v.victim_id) AS total_victims,
    COUNT(*) FILTER (
        WHERE v.health_status = 'Injured'
    ) AS injured_victims,
    COUNT(*) FILTER (
        WHERE v.health_status = 'Critical'
    ) AS critical_victims,
    COUNT(*) FILTER (
        WHERE v.health_status = 'Safe'
    ) AS safe_victims,
    COUNT(*) FILTER (
        WHERE v.health_status = 'Missing'
    ) AS missing_victims,
    COUNT(*) FILTER (
        WHERE v.health_status = 'Deceased'
    ) AS deceased_victims
FROM disaster d
LEFT JOIN victim v
    ON d.disaster_id = v.disaster_id
GROUP BY
    d.disaster_id,
    d.disaster_name
ORDER BY total_victims DESC;
