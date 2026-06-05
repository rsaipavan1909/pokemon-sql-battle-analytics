-- Indexes for faster joins and filtering

CREATE INDEX IF NOT EXISTS idx_pokemon_generation
ON pokemon(generation_id);

CREATE INDEX IF NOT EXISTS idx_pokemon_name
ON pokemon(pokemon_name);

CREATE INDEX IF NOT EXISTS idx_pokemon_stats_total
ON pokemon_stats(total);

CREATE INDEX IF NOT EXISTS idx_pokemon_types_pokemon_id
ON pokemon_types(pokemon_id);

CREATE INDEX IF NOT EXISTS idx_pokemon_types_type_id
ON pokemon_types(type_id);

CREATE INDEX IF NOT EXISTS idx_types_type_name
ON types(type_name);

SELECT indexname, tablename
FROM pg_indexes
WHERE schemaname = 'public'
ORDER BY tablename, indexname;