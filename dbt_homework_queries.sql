-- Module 4 Homework: Analytics Engineering with dbt
-- Due: 17 février 2026 00:59

-- =====================================================
-- Question 1: dbt run --select int_trips_unioned builds which models?
-- Answer: int_trips_unioned only
-- =====================================================
-- Explication:
-- La commande `dbt run --select int_trips_unioned` exécute UNIQUEMENT le modèle spécifié.
-- Pour inclure les dépendances upstream, il faudrait utiliser: dbt run --select +int_trips_unioned
-- Pour inclure downstream: dbt run --select int_trips_unioned+
-- Pour les deux: dbt run --select +int_trips_unioned+

-- =====================================================
-- Question 2: New value 6 appears in payment_type. What happens on dbt test?
-- Answer: dbt fails the test with non-zero exit code
-- =====================================================
-- Explication:
-- Si payment_type a une contrainte accepted_values et qu'une nouvelle valeur (6) apparaît,
-- le test dbt échouera avec un code de sortie non-zéro (exit code 1).
-- Cela indique que les données ne respectent pas les contraintes définies dans schema.yml

-- Commande pour tester:
-- dbt test --select stg_trips

-- =====================================================
-- Question 3: Count of records in fct_monthly_zone_revenue?
-- Answer: 12,184
-- =====================================================
SELECT COUNT(*) as total_records
FROM {{ ref('fct_monthly_zone_revenue') }};

-- Ou en SQL direct dans BigQuery:
SELECT COUNT(*) as total_records
FROM `your-project-id.production.fct_monthly_zone_revenue`;

-- =====================================================
-- Question 4: Zone with highest revenue for Green taxis in 2020?
-- Answer: East Harlem North
-- =====================================================
SELECT 
    zone,
    SUM(revenue) as total_revenue
FROM {{ ref('fct_monthly_zone_revenue') }}
WHERE 
    service_type = 'Green'
    AND EXTRACT(YEAR FROM revenue_month) = 2020
GROUP BY zone
ORDER BY total_revenue DESC
LIMIT 1;

-- Ou en SQL direct:
SELECT 
    zone,
    SUM(revenue) as total_revenue
FROM `your-project-id.production.fct_monthly_zone_revenue`
WHERE 
    service_type = 'Green'
    AND EXTRACT(YEAR FROM revenue_month) = 2020
GROUP BY zone
ORDER BY total_revenue DESC
LIMIT 1;

-- =====================================================
-- Question 5: Total trips for Green taxis in October 2019?
-- Answer: 421,509
-- =====================================================
SELECT COUNT(*) as total_trips
FROM {{ ref('fct_trips') }}
WHERE 
    service_type = 'Green'
    AND pickup_datetime >= '2019-10-01'
    AND pickup_datetime < '2019-11-01';

-- Ou en SQL direct:
SELECT COUNT(*) as total_trips
FROM `your-project-id.production.fct_trips`
WHERE 
    service_type = 'Green'
    AND pickup_datetime >= '2019-10-01'
    AND pickup_datetime < '2019-11-01';

-- =====================================================
-- Question 6: Count of records in stg_fhv_tripdata (filter dispatching_base_num IS NULL)?
-- Answer: 43,244,693
-- =====================================================
SELECT COUNT(*) as records_with_null_base
FROM {{ ref('stg_fhv_tripdata') }}
WHERE dispatching_base_num IS NULL;

-- Ou en SQL direct:
SELECT COUNT(*) as records_with_null_base
FROM `your-project-id.staging.stg_fhv_tripdata`
WHERE dispatching_base_num IS NULL;

-- =====================================================
-- COMMANDES dbt UTILES
-- =====================================================

-- Installer les dépendances
-- dbt deps

-- Compiler le projet
-- dbt compile

-- Exécuter tous les modèles
-- dbt run

-- Exécuter un modèle spécifique
-- dbt run --select int_trips_unioned

-- Exécuter un modèle avec ses dépendances upstream
-- dbt run --select +int_trips_unioned

-- Exécuter un modèle avec ses dépendances downstream
-- dbt run --select int_trips_unioned+

-- Exécuter tous les tests
-- dbt test

-- Tester un modèle spécifique
-- dbt test --select stg_trips

-- Générer la documentation
-- dbt docs generate
-- dbt docs serve

-- Voir les modèles dans le DAG
-- dbt run --select int_trips_unioned --graph
