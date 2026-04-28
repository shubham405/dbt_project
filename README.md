# test_dbt_connector_project

Simple dbt project with staging and transformed models.

## Project Structure

- `models/` - dbt SQL models and schema tests
- `seeds/` - CSV seed files used by models
- `dbt_project.yml` - dbt project configuration

## Getting Started

1. Install dbt core and your adapter.
2. Configure your dbt profile in `~/.dbt/profiles.yml`.
3. From this directory, run:

```bash
dbt deps
dbt seed
dbt run
dbt test
```

## Adapter Install Commands

Pick one adapter based on your warehouse:

```bash
pip install dbt-core dbt-duckdb
pip install dbt-core dbt-postgres
pip install dbt-core dbt-bigquery
pip install dbt-core dbt-snowflake
pip install dbt-core dbt-redshift
pip install dbt-core dbt-databricks
```

## Example `profiles.yml` Configs

Use profile name: `test_dbt_connector_project`.

DuckDB:

```yaml
test_dbt_connector_project:
  target: dev
  outputs:
    dev:
      type: duckdb
      path: ./test_dbt_connector_project.duckdb
      threads: 4
```

Postgres:

```yaml
test_dbt_connector_project:
  target: dev
  outputs:
    dev:
      type: postgres
      host: localhost
      port: 5432
      user: your_user
      pass: your_password
      dbname: your_database
      schema: public
      threads: 4
```

BigQuery:

```yaml
test_dbt_connector_project:
  target: dev
  outputs:
    dev:
      type: bigquery
      method: service-account
      project: your_gcp_project
      dataset: analytics
      keyfile: /path/to/keyfile.json
      threads: 4
      timeout_seconds: 300
```

Snowflake:

```yaml
test_dbt_connector_project:
  target: dev
  outputs:
    dev:
      type: snowflake
      account: your_account
      user: your_user
      password: your_password
      role: analyst
      database: analytics
      warehouse: transform_wh
      schema: public
      threads: 4
```

Redshift:

```yaml
test_dbt_connector_project:
  target: dev
  outputs:
    dev:
      type: redshift
      host: your-redshift-cluster.region.redshift.amazonaws.com
      port: 5439
      user: your_user
      pass: your_password
      dbname: your_database
      schema: public
      threads: 4
```

Databricks:

```yaml
test_dbt_connector_project:
  target: dev
  outputs:
    dev:
      type: databricks
      host: dbc-xxxx.cloud.databricks.com
      http_path: /sql/1.0/warehouses/xxxx
      token: your_databricks_token
      catalog: main
      schema: analytics
      threads: 4
```

## Useful Commands

- `dbt compile` - Compile SQL without running
- `dbt docs generate` - Generate documentation artifacts
- `dbt docs serve` - Serve docs locally
