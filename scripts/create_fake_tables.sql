CREATE DATABASE IF NOT EXISTS mea_agreement;

CREATE TABLE IF NOT EXISTS mea_agreement.agreements_clean
(
    unit String,
    reporting_month String,
    data_item String,
    owner String,
    monthly_target String,
    data_source String,
    submission_frequency String,
    agreement_status String,
    agreed_by String,
    agreed_date Nullable(String),
    baserow_row_id UInt64,
    ingested_at DateTime
)
ENGINE = MergeTree
ORDER BY baserow_row_id;

CREATE TABLE IF NOT EXISTS mea_agreement.agreements_messy
(
    unit String,
    reporting_month String,
    data_item String,
    owner String,
    monthly_target String,
    data_source String,
    submission_frequency String,
    agreement_status String,
    agreed_by String,
    agreed_date Nullable(String),
    baserow_row_id UInt64,
    ingested_at DateTime
)
ENGINE = MergeTree
ORDER BY baserow_row_id;

TRUNCATE TABLE mea_agreement.agreements_clean;
TRUNCATE TABLE mea_agreement.agreements_messy;

INSERT INTO mea_agreement.agreements_clean VALUES
('Agu-Awka', '2026-01', 'Energy Delivered', ' Anna ', '40', 'Baserow', 'Monthly', ' Agreed ', 'Admin', '2026-01-31', 1, now()),
('Unizik', '2026-02', 'Energy Delivered', 'John', '50', 'Baserow', 'Monthly', 'draft', 'Admin', '2026-02-28', 2, now()),
('Ifite', '2026-03', 'Energy Delivered', 'Mary', '60', 'Baserow', 'Monthly', 'agreed', 'Admin', '2026-03-31', 3, now()),
('Airport', '2026-04', 'Energy Delivered', 'Peter', '70', 'Baserow', 'Monthly', 'superseded', 'Admin', '2026-04-30', 4, now()),
('Amansea', '2026-05', 'Energy Delivered', 'Grace', '80', 'Baserow', 'Monthly', 'agreed', 'Admin', '2026-05-31', 5, now());

INSERT INTO mea_agreement.agreements_messy VALUES
('Agu-Awka', '2026-01', 'Energy Delivered', 'Anna', '40', 'Baserow', 'Monthly', 'agreed', 'Admin', '2026-01-31', 11, now() - INTERVAL 3 DAY),

('', '', '', '', '', '', '', '', '', NULL, 12, now() - INTERVAL 3 DAY),

('Unizik', '2026-02', 'Energy Delivered', 'John', '50', 'Baserow', 'Monthly', 'agree', 'Admin', '2026-02-28', 13, now() - INTERVAL 3 DAY),

('Ifite', '2026-03', 'Energy Delivered', 'Mary', 'forty', 'Baserow', 'Monthly', 'agreed', 'Admin', '2026-03-31', 14, now() - INTERVAL 3 DAY),

('Agu-Awka', '2026-01', 'Energy Delivered', 'Anna', '40', 'Baserow', 'Monthly', 'agreed', 'Admin', '2026-01-31', 15, now() - INTERVAL 3 DAY),

('Airport', '2026-04', 'Energy Delivered', 'Peter', '70', 'Baserow', 'Monthly', 'agreed', 'Admin', '2026-04-30', 16, now() - INTERVAL 3 DAY);
