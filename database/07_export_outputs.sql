-- Export 1: Top 10 strongest Pokémon

COPY (
    SELECT
        pokemon_name,
        pokemon_types,
        generation_name,
        total,
        hp,
        attack,
        defense,
        special_attack,
        special_defense,
        speed,
        is_legendary
    FROM vw_pokemon_full_profile
    ORDER BY total DESC
    LIMIT 10
)
TO '/Users/saipavanrambhatla/Desktop/Pokemon/pokemon-sql-battle-analytics/outputs/query_results/top_10_strongest_pokemon.csv'
DELIMITER ','
CSV HEADER;


-- Export 2: Type average stats

COPY (
    SELECT *
    FROM vw_type_stat_summary
    ORDER BY avg_total DESC
)
TO '/Users/saipavanrambhatla/Desktop/Pokemon/pokemon-sql-battle-analytics/outputs/query_results/type_average_stats.csv'
DELIMITER ','
CSV HEADER;


-- Export 3: Legendary vs non-legendary comparison

COPY (
    SELECT
        CASE 
            WHEN p.is_legendary = TRUE THEN 'Legendary'
            ELSE 'Non-Legendary'
        END AS pokemon_category,
        COUNT(*) AS pokemon_count,
        ROUND(AVG(ps.total), 2) AS avg_total,
        ROUND(AVG(ps.hp), 2) AS avg_hp,
        ROUND(AVG(ps.attack), 2) AS avg_attack,
        ROUND(AVG(ps.defense), 2) AS avg_defense,
        ROUND(AVG(ps.special_attack), 2) AS avg_special_attack,
        ROUND(AVG(ps.special_defense), 2) AS avg_special_defense,
        ROUND(AVG(ps.speed), 2) AS avg_speed
    FROM pokemon p
    JOIN pokemon_stats ps
        ON p.pokemon_id = ps.pokemon_id
    GROUP BY pokemon_category
    ORDER BY avg_total DESC
)
TO '/Users/saipavanrambhatla/Desktop/Pokemon/pokemon-sql-battle-analytics/outputs/query_results/legendary_vs_non_legendary.csv'
DELIMITER ','
CSV HEADER;


-- Export 4: Strongest Pokémon by generation

COPY (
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
    ORDER BY generation_name, stat_rank
)
TO '/Users/saipavanrambhatla/Desktop/Pokemon/pokemon-sql-battle-analytics/outputs/query_results/top_5_by_generation.csv'
DELIMITER ','
CSV HEADER;


-- Export 5: Balanced Pokémon score

COPY (
    WITH stat_summary AS (
        SELECT
            p.pokemon_name,
            ps.total,
            ps.hp,
            ps.attack,
            ps.defense,
            ps.special_attack,
            ps.special_defense,
            ps.speed,
            ROUND(
                (
                    ABS(ps.hp - ps.attack) +
                    ABS(ps.attack - ps.defense) +
                    ABS(ps.defense - ps.special_attack) +
                    ABS(ps.special_attack - ps.special_defense) +
                    ABS(ps.special_defense - ps.speed)
                ) / 5.0,
                2
            ) AS stat_variation
        FROM pokemon p
        JOIN pokemon_stats ps
            ON p.pokemon_id = ps.pokemon_id
    ),
    balanced_score AS (
        SELECT
            pokemon_name,
            total,
            stat_variation,
            ROUND(total - stat_variation, 2) AS balance_score
        FROM stat_summary
    )
    SELECT
        pokemon_name,
        total,
        stat_variation,
        balance_score
    FROM balanced_score
    ORDER BY balance_score DESC
    LIMIT 20
)
TO '/Users/saipavanrambhatla/Desktop/Pokemon/pokemon-sql-battle-analytics/outputs/query_results/balanced_pokemon_score.csv'
DELIMITER ','
CSV HEADER;