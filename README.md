# Pokémon Battle Analytics Database

## Project Overview

This project demonstrates relational database design and SQL-based analytics using Pokémon battle data. A raw Pokémon CSV dataset was loaded into PostgreSQL, normalized into multiple relational tables, and analyzed using SQL queries.

The project focuses on analyzing Pokémon stats, types, generations, and legendary status using joins, aggregations, CTEs, window functions, views, and indexes.

## Objectives

- Design a normalized relational database from raw CSV data
- Create primary key and foreign key relationships
- Transform raw Pokémon data into structured analytical tables
- Analyze Pokémon stats, type performance, generation trends, and legendary Pokémon comparisons
- Demonstrate SQL concepts used in real-world analytics and data engineering projects

## Tools Used

- PostgreSQL
- SQL
- pgAdmin / DBeaver
- CSV dataset
- GitHub

## Dataset

The dataset contains Pokémon information such as:

- Pokémon number
- Pokémon name
- Primary type
- Secondary type
- Total base stats
- HP
- Attack
- Defense
- Special Attack
- Special Defense
- Speed
- Generation
- Legendary status

## Database Design

The original raw CSV was loaded into a staging table called `raw_pokemon`.

The data was then normalized into the following tables:

| Table | Description |
|---|---|
| `raw_pokemon` | Raw staging table loaded directly from CSV |
| `pokemon` | Main Pokémon entity table |
| `pokemon_stats` | Stores Pokémon battle stats |
| `types` | Stores unique Pokémon types |
| `pokemon_types` | Bridge table for Pokémon and type relationships |
| `generations` | Stores Pokémon generation details |

## Database Relationships

- One generation can have many Pokémon
- One Pokémon has one stats record
- One Pokémon can have one or two types
- One type can belong to many Pokémon
- `pokemon_types` handles the many-to-many relationship between Pokémon and types

## Project Structure

```text
pokemon-sql-battle-analytics/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── database/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_load_data.sql
│   ├── 04_transform_data.sql
│   ├── 05_create_views.sql
│   ├── 06_create_indexes.sql
│   └── 07_export_outputs.sql
│
├── queries/
│   ├── 01_basic_stats_analysis.sql
│   ├── 02_type_analysis.sql
│   ├── 03_generation_analysis.sql
│   ├── 04_legendary_analysis.sql
│   └── 05_advanced_cte_analysis.sql
│
├── outputs/
│   └── query_results/
│
└── README.md
```

## SQL Concepts Demonstrated

- Database normalization
- Primary keys and foreign keys
- One-to-many relationships
- Many-to-many relationships
- Joins
- Aggregations
- Common Table Expressions, CTEs
- Window functions
- Views
- Indexes
- CSV export using SQL

## Key Analysis Questions

1. Which Pokémon have the highest total base stats?
2. Which Pokémon are the fastest?
3. Which Pokémon have the highest attack and defense?
4. Which Pokémon type has the highest average stats?
5. Which generation introduced the strongest Pokémon?
6. How do legendary Pokémon compare with non-legendary Pokémon?
7. Which Pokémon have the most balanced stat profiles?

## Sample Query: Top Pokémon by Generation

```sql
WITH ranked_pokemon AS (
    SELECT
        g.generation_name,
        p.pokemon_name,
        ps.total,
        RANK() OVER (
            PARTITION BY g.generation_name
            ORDER BY ps.total DESC
        ) AS stat_rank
    FROM pokemon p
    JOIN generations g
        ON p.generation_id = g.generation_id
    JOIN pokemon_stats ps
        ON p.pokemon_id = ps.pokemon_id
)
SELECT
    generation_name,
    pokemon_name,
    total,
    stat_rank
FROM ranked_pokemon
WHERE stat_rank <= 5
ORDER BY generation_name, stat_rank;
```

## Sample Query: Type-Level Stat Summary

```sql
SELECT
    t.type_name,
    COUNT(DISTINCT p.pokemon_id) AS pokemon_count,
    ROUND(AVG(ps.total), 2) AS avg_total,
    ROUND(AVG(ps.hp), 2) AS avg_hp,
    ROUND(AVG(ps.attack), 2) AS avg_attack,
    ROUND(AVG(ps.defense), 2) AS avg_defense,
    ROUND(AVG(ps.special_attack), 2) AS avg_special_attack,
    ROUND(AVG(ps.special_defense), 2) AS avg_special_defense,
    ROUND(AVG(ps.speed), 2) AS avg_speed
FROM pokemon p
JOIN pokemon_types pt
    ON p.pokemon_id = pt.pokemon_id
JOIN types t
    ON pt.type_id = t.type_id
JOIN pokemon_stats ps
    ON p.pokemon_id = ps.pokemon_id
GROUP BY t.type_name
ORDER BY avg_total DESC;
```

## Views Created

### `vw_pokemon_full_profile`

This view combines Pokémon details, generation, types, stats, and legendary status into one clean analytical view.

### `vw_type_stat_summary`

This view summarizes average Pokémon stats by type.

## Output Files

The SQL queries export key results into CSV files:

| Output File | Description |
|---|---|
| `top_10_strongest_pokemon.csv` | Top Pokémon by total base stats |
| `type_average_stats.csv` | Average stats by Pokémon type |
| `legendary_vs_non_legendary.csv` | Comparison between legendary and non-legendary Pokémon |
| `top_5_by_generation.csv` | Strongest Pokémon by generation |
| `balanced_pokemon_score.csv` | Pokémon ranked by custom balance score |

## Key Insights

- Legendary Pokémon have higher average total stats compared to non-legendary Pokémon.
- Some types have significantly higher average total stats than others.
- Certain generations introduced more high-stat Pokémon.
- A custom SQL-based balance score can identify Pokémon with strong and well-rounded stat distributions.
- SQL views make repeated analysis easier and improve query readability.

## How to Run This Project

### 1. Create the PostgreSQL database

```sql
CREATE DATABASE pokemon_analytics;
```

### 2. Create tables

```bash
psql pokemon_analytics -f database/02_create_tables.sql
```

### 3. Load raw CSV data

```bash
psql pokemon_analytics -f database/03_load_data.sql
```

### 4. Transform raw data into normalized tables

```bash
psql pokemon_analytics -f database/04_transform_data.sql
```

### 5. Create views and indexes

```bash
psql pokemon_analytics -f database/05_create_views.sql
psql pokemon_analytics -f database/06_create_indexes.sql
```

### 6. Run analysis queries

```bash
psql pokemon_analytics -f queries/01_basic_stats_analysis.sql
psql pokemon_analytics -f queries/02_type_analysis.sql
psql pokemon_analytics -f queries/03_generation_analysis.sql
psql pokemon_analytics -f queries/04_legendary_analysis.sql
psql pokemon_analytics -f queries/05_advanced_cte_analysis.sql
```

### 7. Export output files

```bash
psql pokemon_analytics -f database/07_export_outputs.sql
```

## Future Improvements

- Add Pokémon moves data
- Add ability data
- Add evolution chain analysis
- Add type effectiveness matrix
- Build a Pokémon team recommendation query
- Connect PostgreSQL output to Tableau or Power BI
- Create dashboard visualizations for type and generation analysis

## Resume Summary

Designed and implemented a normalized PostgreSQL database using Pokémon battle data, transforming raw CSV data into structured relational tables. Built SQL queries using joins, CTEs, aggregations, window functions, views, and indexes to analyze Pokémon stats, type performance, generation trends, legendary comparisons, and balanced stat profiles.