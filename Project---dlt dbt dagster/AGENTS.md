# ==============================================================================
# File: AGENTS.md
# Purpose: Repository-wide AI coding standards so multiple collaborators
#          prompting AI assistants produce consistent, Medallion-compliant code.
# ==============================================================================

# AI Development Standards (`dlt` + `dbt` + `Dagster` + `Docker`)

## 1. Medallion & Star Schema Naming Conventions
- **Bronze (`bronze` schema)**: Raw tables ingested by `dlt` must be prefixed `bronze_` (e.g., `bronze.bronze_orders`). Never rename or clean columns in Bronze; let `dlt` preserve raw values.
- **Silver (`silver` schema)**: Cleaned, typed, deduplicated `dbt` models must be prefixed `slv_` (e.g., `slv_orders.sql`). Always handle `'-'` placeholders with `NULLIF(NULLIF(TRIM(col), '-'), '')`.
- **Gold (`gold` schema)**: Star Schema `dbt` models must be prefixed `dim_` (dimensions) or `fct_` (facts) (e.g., `dim_products.sql`, `fct_sales.sql`).

## 2. Mandatory Commenting Standard
Every new or modified `.py`, `.sql`, and `.yml` file MUST include:
1. **Top-of-File Header Comment**: File name, Purpose, Layer (`Bronze` / `Silver` / `Gold` / `Orchestration`), and How to Extend.
2. **Section/Block Comments**: Concise comments above every function, Dagster asset/check/job block, and SQL CTE (`-- 1. ...`, `-- 2. ...`).

## 3. Mandatory Data Quality Tests
- Every `dbt` model in `silver/` and `gold/` MUST have an entry in its folder's `schema.yml` with at least `not_null` and `unique` (or `relationships`) tests.
- Use `assert_matches_regex` with `severity: warn` on `brz` sources in `transformation/models/bronze/sources.yml` when validating raw Excel/CSV formats.

## 4. Where to Make Changes
- **New Excel/CSV table**: Add an entry to `ingestion/configs/<domain>.yml` with `name`, `file`, and `sheet_name` (matching the Excel tab name). Do NOT edit `orchestration/definitions.py`.
- **New API or SQL DB engine**: Add a reusable engine in `ingestion/engines/` (e.g., `api_loader.py`, `sql_loader.py`), wire its asset factory in `orchestration/assets/bronze_ingestion.py`, and configure tables via YAML in `ingestion/configs/`.
- **New Silver/Gold model**: Add `.sql` + `schema.yml` entry in `transformation/models/silver/` or `transformation/models/gold/`.
- **Validation**: Always run `python scripts/validate_standards.py` (inside container) before committing.
