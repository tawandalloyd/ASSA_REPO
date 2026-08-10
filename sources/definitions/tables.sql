-- EXTRACT layer: raw/landing tables
DEFINE TABLE {{db}}.EXTRACT.SAMPLE_RAW (
    id NUMBER AUTOINCREMENT,
    raw_data VARIANT,
    source_system VARCHAR(100),
    loaded_at TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
)
CHANGE_TRACKING = TRUE
COMMENT = 'Sample raw landing table';


DEFINE TABLE {{db}}.EXTRACT.RAW_MEMBERS (
    id NUMBER AUTOINCREMENT,
    raw_data VARIANT,
    source_system VARCHAR(100),
    loaded_at TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
)
CHANGE_TRACKING = TRUE
COMMENT = 'Sample raw landing table';

DEFINE TABLE {{db}}.EXTRACT.RAW_EMPLOYERS (
    id NUMBER AUTOINCREMENT,
    raw_data VARIANT,
    source_system VARCHAR(100),
    loaded_at TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
)
CHANGE_TRACKING = TRUE
COMMENT = 'Sample raw landing table';

-- STAGE layer: cleansed/conformed tables
DEFINE TABLE {{db}}.STAGE.SAMPLE_STAGED (
    id NUMBER,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    created_at TIMESTAMP_NTZ,
    staged_at TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
)
COMMENT = 'Sample staged/cleansed table';

DEFINE TABLE {{db}}.STAGE.STAGE_EMPLOYERS(
    id NUMBER,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    created_at TIMESTAMP_NTZ,
    staged_at TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
)
COMMENT = 'Sample staged/cleansed table';

DEFINE TABLE {{db}}.STAGE.STAGE_MEMBERS (
    id NUMBER,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    created_at TIMESTAMP_NTZ,
    staged_at TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
)
COMMENT = 'Sample staged/cleansed table';

-- WAREHOUSE layer: modeled/analytics tables
DEFINE TABLE {{db}}.WAREHOUSE.SAMPLE_FACT (
    id NUMBER,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    created_at TIMESTAMP_NTZ,
    updated_at TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
)
DATA_RETENTION_TIME_IN_DAYS = {{data_retention_days}}
COMMENT = 'Sample warehouse fact table';

DEFINE TABLE {{db}}.WAREHOUSE.FACTMEMBERS (
    id NUMBER,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    created_at TIMESTAMP_NTZ,
    updated_at TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
)
DATA_RETENTION_TIME_IN_DAYS = {{data_retention_days}}
COMMENT = 'Sample warehouse fact table';

DEFINE TABLE {{db}}.WAREHOUSE.FACTEMPLOYERS (
    id NUMBER,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    created_at TIMESTAMP_NTZ,
    updated_at TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
)
DATA_RETENTION_TIME_IN_DAYS = {{data_retention_days}}
COMMENT = 'Sample warehouse fact table';
