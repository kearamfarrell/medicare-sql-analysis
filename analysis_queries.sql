-- MEDICARE ANALYSIS PROJECT

-- COST RANKING ANALYSIS
WITH clean_program_payments AS (
    SELECT CAST(
    REPLACE(
        REPLACE(program_payments, '$', ''),
        ',', '')
        AS REAL) AS updated_payments,
    specialty
    FROM specialty_summary
) 

SELECT specialty, updated_payments
FROM clean_program_payments
ORDER BY updated_payments DESC;

-- EFFICIENCY ANALYSIS
WITH cleaned_service_data AS (
    SELECT specialty,
    CAST(
    REPLACE(persons_utilized, ',','') 
    AS REAL) AS clean_persons_utilized,
    CAST(REPLACE(services, ',', '') 
    AS REAL) AS cleaned_services
    FROM specialty_summary
    WHERE persons_utilized IS NOT NULL AND services IS NOT NULL)

SELECT specialty, cleaned_services/clean_persons_utilized AS services_per_patient
FROM cleaned_service_data 
ORDER by services_per_patient DESC
LIMIT 15;