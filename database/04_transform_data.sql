-- Step 1: Insert Generations
INSERT INTO generations (generation_id, generation_name)
SELECT DISTINCT
    generation,
    'Generation ' || generation
FROM raw_pokemon
ORDER BY generation;

-- Step 2: Insert Types
INSERT INTO types (type_name)
SELECT DISTINCT type_1
FROM raw_pokemon
WHERE type_1 IS NOT NULL

UNION

SELECT DISTINCT type_2
FROM raw_pokemon
WHERE type_2 IS NOT NULL AND type_2 <> '';

-- Step 3: Insert Pokemon
INSERT INTO pokemon (
    pokemon_number,
    pokemon_name,
    generation_id,
    is_legendary
)
SELECT
    pokemon_number,
    pokemon_name,
    generation,
    legendary
FROM raw_pokemon;

-- Step 4: Insert Pokemon Stats
INSERT INTO pokemon_stats (
    pokemon_id,
    hp,
    attack,
    defense,
    special_attack,
    special_defense,
    speed,
    total
)
SELECT
    p.pokemon_id,
    r.hp,
    r.attack,
    r.defense,
    r.special_attack,
    r.special_defense,
    r.speed,
    r.total
FROM pokemon p
JOIN raw_pokemon r
    ON p.pokemon_name = r.pokemon_name
   AND p.pokemon_number = r.pokemon_number;

-- Step 5: Insert Primary Types
INSERT INTO pokemon_types (
    pokemon_id,
    type_id,
    type_slot
)
SELECT
    p.pokemon_id,
    t.type_id,
    1 AS type_slot
FROM pokemon p
JOIN raw_pokemon r
    ON p.pokemon_name = r.pokemon_name
   AND p.pokemon_number = r.pokemon_number
JOIN types t
    ON r.type_1 = t.type_name;

-- Step 6: Insert Secondary Types
INSERT INTO pokemon_types (
    pokemon_id,
    type_id,
    type_slot
)
SELECT
    p.pokemon_id,
    t.type_id,
    2 AS type_slot
FROM pokemon p
JOIN raw_pokemon r
    ON p.pokemon_name = r.pokemon_name
   AND p.pokemon_number = r.pokemon_number
JOIN types t
    ON r.type_2 = t.type_name
WHERE r.type_2 IS NOT NULL
  AND r.type_2 <> '';

-- Step 7: Count Records
SELECT COUNT(*) FROM generations;
SELECT COUNT(*) FROM types;  
SELECT COUNT(*) FROM pokemon;      
SELECT COUNT(*) FROM pokemon_stats;
SELECT COUNT(*) FROM pokemon_types;

SELECT
    p.pokemon_name,
    g.generation_name,
    ps.total,
    p.is_legendary
FROM pokemon p
JOIN generations g
    ON p.generation_id = g.generation_id
JOIN pokemon_stats ps
    ON p.pokemon_id = ps.pokemon_id
LIMIT 10;

