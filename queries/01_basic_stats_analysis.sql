-- Top 10 strongest Pokémon by total base stats

SELECT
    p.pokemon_name,
    ps.total,
    ps.hp,
    ps.attack,
    ps.defense,
    ps.special_attack,
    ps.special_defense,
    ps.speed
FROM pokemon p
JOIN pokemon_stats ps
    ON p.pokemon_id = ps.pokemon_id
ORDER BY ps.total DESC
LIMIT 10;

-- Top 10 fastest Pokémon

SELECT
    p.pokemon_name,
    ps.speed
FROM pokemon p
JOIN pokemon_stats ps
    ON p.pokemon_id = ps.pokemon_id
ORDER BY ps.speed DESC
LIMIT 10;

-- Top 10 Pokémon by attack

SELECT
    p.pokemon_name,
    ps.attack
FROM pokemon p
JOIN pokemon_stats ps
    ON p.pokemon_id = ps.pokemon_id
ORDER BY ps.attack DESC
LIMIT 10;

-- Top 10 Pokémon by defense

SELECT
    p.pokemon_name,
    ps.defense
FROM pokemon p
JOIN pokemon_stats ps
    ON p.pokemon_id = ps.pokemon_id
ORDER BY ps.defense DESC
LIMIT 10;

