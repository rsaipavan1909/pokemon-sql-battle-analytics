-- Pokémon count and average stats by generation

SELECT
    g.generation_name,
    COUNT(p.pokemon_id) AS pokemon_count,
    ROUND(AVG(ps.total), 2) AS avg_total_stats,
    MAX(ps.total) AS max_total_stats,
    MIN(ps.total) AS min_total_stats,
    ROUND(AVG(ps.attack), 2) AS avg_attack,
    ROUND(AVG(ps.defense), 2) AS avg_defense,
    ROUND(AVG(ps.speed), 2) AS avg_speed
FROM pokemon p
JOIN generations g
    ON p.generation_id = g.generation_id
JOIN pokemon_stats ps
    ON p.pokemon_id = ps.pokemon_id
GROUP BY g.generation_name
ORDER BY g.generation_name;

-- Top 5 strongest Pokémon in each generation using CTE and window function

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