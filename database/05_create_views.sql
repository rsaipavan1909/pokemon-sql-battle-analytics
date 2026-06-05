-- View: Full Pokémon profile with types and stats

CREATE OR REPLACE VIEW vw_pokemon_full_profile AS
SELECT
    p.pokemon_id,
    p.pokemon_number,
    p.pokemon_name,
    g.generation_name,
    STRING_AGG(t.type_name, ', ' ORDER BY pt.type_slot) AS pokemon_types,
    ps.hp,
    ps.attack,
    ps.defense,
    ps.special_attack,
    ps.special_defense,
    ps.speed,
    ps.total,
    p.is_legendary
FROM pokemon p
JOIN generations g
    ON p.generation_id = g.generation_id
JOIN pokemon_stats ps
    ON p.pokemon_id = ps.pokemon_id
JOIN pokemon_types pt
    ON p.pokemon_id = pt.pokemon_id
JOIN types t
    ON pt.type_id = t.type_id
GROUP BY
    p.pokemon_id,
    p.pokemon_number,
    p.pokemon_name,
    g.generation_name,
    ps.hp,
    ps.attack,
    ps.defense,
    ps.special_attack,
    ps.special_defense,
    ps.speed,
    ps.total,
    p.is_legendary;

SELECT *
FROM vw_pokemon_full_profile
LIMIT 200;

-- View: Type-level stat summary

CREATE OR REPLACE VIEW vw_type_stat_summary AS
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
GROUP BY t.type_name;

SELECT *
FROM vw_type_stat_summary
ORDER BY avg_total DESC;