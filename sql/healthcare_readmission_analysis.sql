-- ============================================================
-- Healthcare Risk Intelligence
-- 30-Day Hospital Readmission Analysis
-- ============================================================

-- 1. Overall patient encounter and readmission KPIs
SELECT
    COUNT(*) AS total_encounters,
    SUM(readmission_30d) AS readmitted_within_30_days,
    ROUND(AVG(readmission_30d) * 100, 2) AS readmission_rate_pct
FROM healthcare_readmissions;


-- 2. Readmission risk by age group
SELECT
    age,
    COUNT(*) AS total_encounters,
    SUM(readmission_30d) AS readmissions,
    ROUND(AVG(readmission_30d) * 100, 2) AS readmission_rate_pct
FROM healthcare_readmissions
GROUP BY age
ORDER BY readmission_rate_pct DESC;


-- 3. Impact of previous inpatient utilization
SELECT
    prior_inpatient,
    COUNT(*) AS total_encounters,
    SUM(readmission_30d) AS readmissions,
    ROUND(AVG(readmission_30d) * 100, 2) AS readmission_rate_pct
FROM healthcare_readmissions
GROUP BY prior_inpatient
ORDER BY readmission_rate_pct DESC;


-- 4. Impact of previous emergency utilization
SELECT
    prior_emergency,
    COUNT(*) AS total_encounters,
    SUM(readmission_30d) AS readmissions,
    ROUND(AVG(readmission_30d) * 100, 2) AS readmission_rate_pct
FROM healthcare_readmissions
GROUP BY prior_emergency
ORDER BY readmission_rate_pct DESC;


-- 5. Readmission by length of hospital stay
SELECT
    time_in_hospital,
    COUNT(*) AS total_encounters,
    SUM(readmission_30d) AS readmissions,
    ROUND(AVG(readmission_30d) * 100, 2) AS readmission_rate_pct
FROM healthcare_readmissions
GROUP BY time_in_hospital
ORDER BY time_in_hospital;


-- 6. High-risk utilization segments
SELECT
    risk_level,
    COUNT(*) AS total_encounters,
    ROUND(AVG(readmission_risk_pct), 2) AS avg_predicted_risk_pct,
    ROUND(AVG(readmission_30d) * 100, 2) AS actual_readmission_rate_pct
FROM healthcare_readmissions
GROUP BY risk_level
ORDER BY avg_predicted_risk_pct DESC;


-- 7. Highest-risk encounter profiles
SELECT
    age,
    gender,
    time_in_hospital,
    num_medications,
    number_inpatient,
    number_emergency,
    number_outpatient,
    total_prior_visits,
    readmission_risk_pct,
    risk_level,
    readmission_30d
FROM healthcare_readmissions
ORDER BY readmission_risk_pct DESC
LIMIT 20;


-- 8. Medication intensity and readmission
SELECT
    high_medication_count,
    COUNT(*) AS total_encounters,
    ROUND(AVG(num_medications), 2) AS avg_medications,
    ROUND(AVG(readmission_30d) * 100, 2) AS readmission_rate_pct
FROM healthcare_readmissions
GROUP BY high_medication_count
ORDER BY readmission_rate_pct DESC;