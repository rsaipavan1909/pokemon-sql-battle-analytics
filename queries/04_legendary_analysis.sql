-- Compare legendary and non-legendary Pokémon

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
ORDER BY avg_total DESC;

-- Legendary Pokémon count by generation

SELECT
    g.generation_name,
    COUNT(*) AS legendary_count
FROM pokemon p
JOIN generations g
    ON p.generation_id = g.generation_id
WHERE p.is_legendary = TRUE
GROUP BY g.generation_name
ORDER BY legendary_count DESC;