
-- =====================================================
-- DEMO WAREHOUSE AND LOCATION DATA
-- DEVELOPMENT / TESTING ONLY
-- =====================================================

BEGIN;

-- 1. DEMO WAREHOUSE
INSERT INTO public."TBL_WAREHOUSE_MASTER"
(
    "S_WAREHOUSE_CODE",
    "S_WAREHOUSE_NAME",
    "S_WAREHOUSE_TYPE",
    "S_ADDRESS",
    "S_CITY",
    "S_STATE",
    "N_IS_ACTIVE",
    "N_DELETE_FLAG",
    "D_CREATED_DATE",
    "S_CREATED_BY"
)
VALUES
(
    'DEMO-WH-001',
    'Main Raw Material Warehouse',
    'MAIN',
    'Demo Industrial Area',
    'Pune',
    'Maharashtra',
    1,
    0,
    CURRENT_TIMESTAMP,
    'DEMO'
)
ON CONFLICT ("S_WAREHOUSE_CODE") DO NOTHING;


-- 2. DEMO STORAGE LOCATIONS
INSERT INTO public."TBL_WAREHOUSE_LOCATION"
(
    "N_WAREHOUSE_ID",
    "S_LOCATION_CODE",
    "S_LOCATION_NAME",
    "S_LOCATION_TYPE",
    "S_RACK_NUMBER",
    "S_BIN_NUMBER",
    "S_DESCRIPTION",
    "N_IS_ACTIVE",
    "N_DELETE_FLAG",
    "D_CREATED_DATE",
    "S_CREATED_BY"
)
SELECT
    w."N_WAREHOUSE_ID",
    v.location_code,
    v.location_name,
    v.location_type,
    v.rack_number,
    v.bin_number,
    v.description,
    1,
    0,
    CURRENT_TIMESTAMP,
    'DEMO'
FROM public."TBL_WAREHOUSE_MASTER" w
CROSS JOIN (
    VALUES
    (
        'RACK-A-01',
        'Raw Material Rack A',
        'RACK',
        'A',
        '01',
        'Raw material storage'
    ),
    (
        'RACK-B-01',
        'Raw Material Rack B',
        'RACK',
        'B',
        '01',
        'Secondary raw material storage'
    ),
    (
        'BIN-C-01',
        'Components Storage Bin',
        'BIN',
        'C',
        '01',
        'Finished components storage'
    )
) AS v(
    location_code,
    location_name,
    location_type,
    rack_number,
    bin_number,
    description
)
WHERE w."S_WAREHOUSE_CODE" = 'DEMO-WH-001'
ON CONFLICT ("N_WAREHOUSE_ID", "S_LOCATION_CODE") DO NOTHING;

COMMIT;
