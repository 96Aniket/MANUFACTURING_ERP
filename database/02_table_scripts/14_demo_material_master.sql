
-- =====================================================
-- DEMO MATERIAL MASTER DATA
-- FOR DEVELOPMENT AND TESTING ONLY
-- =====================================================

BEGIN;

INSERT INTO public."TBL_MATERIAL_MASTER"
(
    "S_MATERIAL_CODE",
    "S_MATERIAL_NAME",
    "S_MATERIAL_TYPE",
    "S_SPECIFICATION",
    "N_UNIT_ID",
    "N_MINIMUM_STOCK",
    "N_IS_ACTIVE",
    "N_DELETE_FLAG",
    "D_CREATED_DATE",
    "S_CREATED_BY"
)
VALUES
(
    'DEMO-RAW-001',
    'Aluminium Sheet',
    'RAW_MATERIAL',
    'Aluminium Sheet 2 MM',
    4, 100, 1, 0, CURRENT_TIMESTAMP, 'DEMO'
),
(
    'DEMO-RAW-002',
    'Copper Tube',
    'RAW_MATERIAL',
    'Copper Tube 12 MM',
    4, 50, 1, 0, CURRENT_TIMESTAMP, 'DEMO'
),
(
    'DEMO-RAW-003',
    'MS Sheet',
    'RAW_MATERIAL',
    'Mild Steel Sheet 3 MM',
    2, 200, 1, 0, CURRENT_TIMESTAMP, 'DEMO'
),
(
    'DEMO-RAW-004',
    'Brass Fitting',
    'RAW_MATERIAL',
    'Standard Brass Fitting',
    1, 100, 1, 0, CURRENT_TIMESTAMP, 'DEMO'
),
(
    'DEMO-CONS-001',
    'Welding Rod',
    'CONSUMABLE',
    'Industrial Welding Rod',
    2, 25, 1, 0, CURRENT_TIMESTAMP, 'DEMO'
),
(
    'DEMO-CONS-002',
    'Grinding Wheel',
    'CONSUMABLE',
    'Industrial Grinding Wheel',
    1, 20, 1, 0, CURRENT_TIMESTAMP, 'DEMO'
),
(
    'DEMO-CONS-003',
    'Industrial Paint',
    'CONSUMABLE',
    'Industrial Protective Paint',
    5, 20, 1, 0, CURRENT_TIMESTAMP, 'DEMO'
),
(
    'DEMO-CONS-004',
    'Packaging Material',
    'PACKAGING',
    'Industrial Packaging Material',
    1, 100, 1, 0, CURRENT_TIMESTAMP, 'DEMO'
),
(
    'DEMO-COMP-001',
    'Radiator Core',
    'FINISHED_COMPONENT',
    'Standard Radiator Core',
    1, 10, 1, 0, CURRENT_TIMESTAMP, 'DEMO'
),
(
    'DEMO-COMP-002',
    'Fan Assembly',
    'FINISHED_COMPONENT',
    'Industrial Fan Assembly',
    1, 10, 1, 0, CURRENT_TIMESTAMP, 'DEMO'
)
ON CONFLICT ("S_MATERIAL_CODE") DO NOTHING;

COMMIT;
