-- ============= Query1 =============
SELECT name, species, breed, age, medical_history
FROM Animals
WHERE status = 'In Care';

-- ============= Query2 =============
SELECT name, role, contact
FROM Volunteers
WHERE status = 'Active';

-- ============= Query3 =============
SELECT d.name, SUM(COALESCE(dn.amount,0) + COALESCE(cd.amount,0)) AS TotalContribution
FROM Donors d
LEFT JOIN Donations dn ON d.donor_id = dn.donor_id
LEFT JOIN CampaignDonations cd ON d.donor_id = cd.donor_id
GROUP BY d.name
ORDER BY TotalContribution DESC
LIMIT 5;

-- ============= Query4 =============
SELECT COUNT(*) AS RehomedCount
FROM Animals a
JOIN Adoption ad ON a.animal_id = ad.animal_id
WHERE YEAR(ad.adoption_date) = 2025;

-- ============= Query5 =============
SELECT name, role, contact
FROM Volunteers
WHERE status = 'Active';

-- ============= Query6 =============
SELECT MONTH(adoption_date) AS Month, SUM(fee) AS TotalFees
FROM Adoption
GROUP BY MONTH(adoption_date);
-- ============= Query7 =============
SELECT v.name, v.role, f.animal_id, f.foster_carer_name
FROM Volunteers v
JOIN Fostering f ON v.name = f.foster_carer_name;

-- ============= Query8 =============
SELECT DISTINCT d.name, a.adopter_name
FROM Donors d
JOIN Adoption a ON d.name = a.adopter_name;

-- ============= Query9 =============
SELECT name
FROM Animals a
WHERE a.animal_id NOT IN (SELECT animal_id FROM Photos);

-- ============= Query10 =============
SELECT e.name AS EventName, COUNT(v.volunteer_id) AS VolunteersCount
FROM Events e
LEFT JOIN Volunteers v ON v.status = 'Active'
GROUP BY e.name;
