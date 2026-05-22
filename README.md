# Postgres + Docker Demo

A small portfolio exercise demonstrating PostgreSQL schema design, querying patterns, and Python-database integration. Built as a hands-on companion to converting tutorial-level SQL knowledge into a demonstrable skill with Postgres-specific features.

## What this demonstrates

- **Docker** — running PostgreSQL in a container, port mapping, container lifecycle management
- **Postgres-specific features** — `SERIAL` auto-incrementing IDs, `NUMERIC(precision, scale)` for currency, `CHECK` constraints for schema-level data validation, the `DATE` type
- **SQL fundamentals** — `GROUP BY` aggregations, calculated columns, `ORDER BY` + `LIMIT`, **window functions** (`RANK() OVER (PARTITION BY ...)`)
- **Python-database bridge** — `psycopg2` connection, `pandas.read_sql()` for SQL-to-DataFrame loading

## Tech stack

- PostgreSQL 16 (running in Docker)
- Docker Desktop
- Python 3.12 with `psycopg2-binary` and `pandas`

## Files

- `schema.sql` — `CREATE TABLE` with constraints
- `seed_data.sql` — 15 sample housing listings across 6 cities
- `query_postgres.py` — Python script connecting to the database and loading query results into a pandas DataFrame
- `requirements.txt` — pinned Python dependencies

## Reproduce locally

1. **Start a Postgres container:**
```bash
   docker run --name pg-local -e POSTGRES_PASSWORD=devpassword \
       -p 5432:5432 -d postgres:16
```

2. **Create the database and load schema + data:**
```bash
   docker exec -i pg-local psql -U postgres \
       -c "CREATE DATABASE housing_demo;"
   docker exec -i pg-local psql -U postgres -d housing_demo < schema.sql
   docker exec -i pg-local psql -U postgres -d housing_demo < seed_data.sql
```

3. **Set up Python environment and run the demo script:**
```bash
   python3 -m venv venv
   source venv/bin/activate
   pip install -r requirements.txt
   python3 query_postgres.py
```

You should see a pandas DataFrame printed showing average sale prices per city.

## Scope and honesty

This is a deliberately small exercise — not a production system. It exists to:
- Convert tutorial-level PostgreSQL knowledge into hands-on practice
- Get verifiable Docker experience for resume purposes
- Demonstrate the canonical SQL-to-DataFrame data engineering pattern

In a production context, the hardcoded password would move to environment variables or a secrets manager, the raw `psycopg2` connection would be wrapped in SQLAlchemy (which pandas now prefers), and the data would live in a Docker volume rather than the container's internal storage, so it would survive `docker rm`.