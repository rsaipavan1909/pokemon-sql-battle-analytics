-- DROP TABLE IF EXISTS raw_pokemon;

CREATE TABLE raw_pokemon (
    pokemon_number INTEGER,
    pokemon_name   VARCHAR(100),
    type_1         VARCHAR(50),
    type_2         VARCHAR(50),
    total          INTEGER,
    hp             INTEGER,
    attack         INTEGER,
    defense        INTEGER,
    special_attack  INTEGER,
    special_defense INTEGER,
    speed          INTEGER,
    generation     INTEGER,
    legendary      BOOLEAN
);


DROP TABLE IF EXISTS pokemon_types;
DROP TABLE IF EXISTS pokemon_stats;
DROP TABLE IF EXISTS pokemon;
DROP TABLE IF EXISTS types;
DROP TABLE IF EXISTS generations;

CREATE TABLE generations (
    generation_id INTEGER PRIMARY KEY,
    generation_name VARCHAR(50)
);

CREATE TABLE types (
    type_id SERIAL PRIMARY KEY,
    type_name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE pokemon (
    pokemon_id SERIAL PRIMARY KEY,
    pokemon_number INTEGER,
    pokemon_name VARCHAR(100) NOT NULL,
    generation_id INTEGER REFERENCES generations(generation_id),
    is_legendary BOOLEAN
);

CREATE TABLE pokemon_stats (
    pokemon_id INTEGER PRIMARY KEY REFERENCES pokemon(pokemon_id),
    hp INTEGER,
    attack INTEGER,
    defense INTEGER,
    special_attack INTEGER,
    special_defense INTEGER,
    speed INTEGER,
    total INTEGER
);

CREATE TABLE pokemon_types (
    pokemon_id INTEGER REFERENCES pokemon(pokemon_id),
    type_id INTEGER REFERENCES types(type_id),
    type_slot INTEGER,
    PRIMARY KEY (pokemon_id, type_id)
);
