
-- =====================================================
-- DEMO SUPPLIER MASTER
-- DEVELOPMENT / TESTING ONLY
-- =====================================================

BEGIN;

INSERT INTO public."TBL_SUPPLIER_MASTER"
(
    "S_SUPPLIER_CODE",
    "S_SUPPLIER_NAME",
    "S_CONTACT_PERSON",
    "S_EMAIL",
    "S_MOBILE",
    "S_GSTIN",
    "S_ADDRESS",
    "S_CITY",
    "S_STATE",
    "S_PINCODE",
    "N_IS_ACTIVE",
    "N_DELETE_FLAG",
    "D_CREATED_DATE",
    "S_CREATED_BY"
)
VALUES
(
    'DEMO-SUP-001',
    'Demo Industrial Supplier',
    'Demo Contact',
    'demo.supplier@opsnova.test',
    '9999999999',
    NULL,
    'Demo Industrial Area',
    'Pune',
    'Maharashtra',
    '411001',
    1,
    0,
    CURRENT_TIMESTAMP,
    'DEMO'
)
ON CONFLICT ("S_SUPPLIER_CODE") DO NOTHING;

COMMIT;
