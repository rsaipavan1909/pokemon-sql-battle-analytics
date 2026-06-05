-- Balanced Pokémon score
-- A high score means the Pokémon has strong total stats and balanced stat distribution.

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
LIMIT 20;