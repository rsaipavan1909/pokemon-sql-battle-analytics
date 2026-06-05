COPY raw_pokemon (
    pokemon_number,
    pokemon_name,
    type_1,
    type_2,
    total,
    hp,
    attack,
    defense,
    special_attack,
    special_defense,
    speed,
    generation,
    legendary
)
FROM '/Users/saipavanrambhatla/Desktop/Pokemon/pokemon-sql-battle-analytics/data/raw/pokemon.csv'
DELIMITER ','
CSV HEADER;