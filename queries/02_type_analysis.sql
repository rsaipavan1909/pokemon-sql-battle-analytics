-- Number of Pokémon by type

SELECT
    t.type_name,
    COUNT(DISTINCT pt.pokemon_id) AS pokemon_count
FROM types t
JOIN pokemon_types pt
    ON t.type_id = pt.type_id
GROUP BY t.type_name
ORDER BY pokemon_count DESC;

-- Average stats by type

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