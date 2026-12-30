USE crm;
SELECT COUNT(*)                                            AS total_leads,
       SUM(converted_numeric)                              AS converted_leads,
       ROUND(100.0 * SUM(converted_numeric) / COUNT(*), 1) AS conversion_rate_pct
FROM leads;
SELECT lead_source,
       COUNT(*) AS leads,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 0) AS pct_of_top6
FROM (
    SELECT lead_source
    FROM leads
    WHERE lead_source IS NOT NULL
) t
GROUP BY lead_source
ORDER BY leads DESC
LIMIT 6;
WITH top6 AS (
    SELECT lead_source, COUNT(*) AS leads
    FROM leads
    WHERE lead_source IS NOT NULL
    GROUP BY lead_source
    ORDER BY leads DESC
    LIMIT 6
)
SELECT lead_source,
       leads,
       ROUND(100.0 * leads / SUM(leads) OVER (), 0) AS pct_of_top6
FROM top6;
SELECT status, COUNT(*) AS leads
FROM leads
GROUP BY status
ORDER BY leads DESC;
SELECT COALESCE(lead_source, '(blank)')          AS lead_source,
       COUNT(*)                                  AS leads,
       SUM(converted_numeric)                    AS converted,
       ROUND(100.0 * AVG(converted_numeric), 1)  AS conversion_rate_pct
FROM leads
GROUP BY COALESCE(lead_source, '(blank)')
ORDER BY conversion_rate_pct DESC
LIMIT 8;
SELECT created_month,
       COUNT(*)               AS total_leads,
       SUM(converted_numeric) AS converted_leads
FROM leads
GROUP BY created_month
ORDER BY created_month;
SELECT COALESCE(industry, '(blank)') AS industry,
       COUNT(*)                      AS leads
FROM leads
GROUP BY COALESCE(industry, '(blank)')
ORDER BY leads DESC
LIMIT 8;
SET @lead_source = 'Website';
SET @status      = NULL;
SET @industry    = NULL;

SELECT COUNT(*)                                  AS total_leads,
       SUM(converted_numeric)                    AS converted_leads,
       ROUND(100.0 * AVG(converted_numeric), 1)  AS conversion_rate_pct
FROM leads
WHERE (@lead_source IS NULL OR lead_source = @lead_source)
  AND (@status      IS NULL OR status      = @status)
  AND (@industry    IS NULL OR industry    = @industry);
  CREATE OR REPLACE VIEW vw_lead_dashboard AS
SELECT lead_id,
       created_month,
       COALESCE(lead_source, '(blank)') AS lead_source,
       status,
       COALESCE(industry, '(blank)')    AS industry,
       converted_numeric
FROM leads;
DROP TABLE leads_clean;
DROP TABLE IF EXISTS leads_clean;