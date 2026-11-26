
BEGIN;

-- 1. CREATE DEMO PURCHASE ORDER HEADER

WITH PO_INSERT AS
(
    INSERT INTO public."TBL_PURCHASE_ORDER"
    (
        "S_PO_NUMBER",
        "N_SUPPLIER_ID",
        "D_PO_DATE",
        "D_EXPECTED_DELIVERY_DATE",
        "S_STATUS",
        "N_SUBTOTAL",
        "N_DISCOUNT_AMOUNT",
        "N_TAX_AMOUNT",
        "N_GRAND_TOTAL",
        "N_IS_ACTIVE",
        "N_DELETE_FLAG",
        "D_CREATED_DATE",
        "S_CREATED_BY",
        "S_REMARKS"
    )
    SELECT
        'DEMO-PO-001',
        s."N_SUPPLIER_ID",
        CURRENT_DATE,
        CURRENT_DATE + 7,
        'DRAFT',
        52000,
        0,
        0,
        52000,
        1,
        0,
        CURRENT_TIMESTAMP,
        'DEMO',
        'Demo PO for inventory testing'
    FROM public."TBL_SUPPLIER_MASTER" s
    WHERE s."S_SUPPLIER_CODE" = 'DEMO-SUP-001'
      AND s."N_IS_ACTIVE" = 1
      AND s."N_DELETE_FLAG" = 0
    ON CONFLICT ("S_PO_NUMBER") DO NOTHING
    RETURNING "N_PURCHASE_ORDER_ID"
)

SELECT * FROM PO_INSERT;


-- 2. INSERT PO DETAIL LINES
-- Only insert if the demo PO exists.
INSERT INTO public."TBL_PURCHASE_ORDER_DETAIL"
(
    "N_PURCHASE_ORDER_ID",
    "N_LINE_NUMBER",
    "N_MATERIAL_ID",
    "N_UNIT_ID",
    "N_ORDERED_QTY",
    "N_UNIT_RATE",
    "N_DISCOUNT_PERCENTAGE",
    "N_DISCOUNT_AMOUNT",
    "N_TAX_PERCENTAGE",
    "N_TAX_AMOUNT",
    "N_LINE_TOTAL",
    "S_SPECIFICATION",
    "S_REMARKS",
    "N_IS_ACTIVE",
    "N_DELETE_FLAG",
    "D_CREATED_DATE",
    "S_CREATED_BY"
)
SELECT
    po."N_PURCHASE_ORDER_ID",
    v.line_number,
    m."N_MATERIAL_ID",
    m."N_UNIT_ID",
    v.ordered_qty,
    v.unit_rate,
    0,
    0,
    0,
    0,
    v.ordered_qty * v.unit_rate,
    m."S_SPECIFICATION",
    'Demo purchase order line',
    1,
    0,
    CURRENT_TIMESTAMP,
    'DEMO'
FROM public."TBL_PURCHASE_ORDER" po
JOIN (
    VALUES
        (1, 'DEMO-RAW-001', 100::NUMERIC, 250::NUMERIC),
        (2, 'DEMO-RAW-002', 50::NUMERIC, 180::NUMERIC),
        (3, 'DEMO-RAW-003', 200::NUMERIC, 90::NUMERIC)
) AS v(line_number, material_code, ordered_qty, unit_rate)
    ON TRUE
JOIN public."TBL_MATERIAL_MASTER" m
    ON m."S_MATERIAL_CODE" = v.material_code
WHERE po."S_PO_NUMBER" = 'DEMO-PO-001'
  AND po."N_DELETE_FLAG" = 0
  AND NOT EXISTS
  (
      SELECT 1
      FROM public."TBL_PURCHASE_ORDER_DETAIL" d
      WHERE d."N_PURCHASE_ORDER_ID" = po."N_PURCHASE_ORDER_ID"
        AND d."N_LINE_NUMBER" = v.line_number
  );

COMMIT;
