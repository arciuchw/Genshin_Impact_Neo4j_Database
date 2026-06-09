# Genshin Graph — Neo4j Cypher Project

This repository contains Cypher scripts and sample data used to build and query a Neo4j graph dataset inspired by Genshin-style game data. The dataset is from https://www.kaggle.com/datasets/sophiahealy/genshin-impact-character-data/data.

## Purpose

Show a reproducible example of: data import (CSV), graph modeling with Cypher, example queries, and exported results — all ready to run in Neo4j (Browser or `cypher-shell`).

## Files included for CV / GitHub

Include the following files/folders when publishing this project on GitHub (these are the minimal, relevant artifacts for a reviewer):

- [cypher_ex.cql](cypher_ex.cql)
- [db_full_scripts/GDS_GRAPH.cql](db_full_scripts/GDS_GRAPH.cql)
- [db_full_scripts/create_albedo.cql](db_full_scripts/create_albedo.cql)
- [db_full_scripts/procedura.cql](db_full_scripts/procedura.cql)
- [db_full_scripts/queries](db_full_scripts/queries)
- [db_full_scripts/queries_optim(sekcja_4)](db_full_scripts/queries_optim(sekcja_4))
- [db_full_scripts/genshin_characters.csv](db_full_scripts/genshin_characters.csv)
- [db_full_scripts/GenshinWeaponsData.csv](db_full_scripts/GenshinWeaponsData.csv)
- [db_full_scripts/eksport/export_json.json](db_full_scripts/eksport/export_json.json)

If you prefer to publish a larger snapshot, include the full `db_full_scripts/` folder.

## Quick start

1. Install Neo4j and start a database (v4.x or v5.x recommended).
2. Open Neo4j Browser or use `cypher-shell` to run the provided `.cql` scripts in the order you prefer. For example:

```bash
cypher-shell -u <user> -p <password> < cypher_ex.cql
```

3. Inspect example queries in `db_full_scripts/queries` and `db_full_scripts/queries_optim(sekcja_4)`. The exported JSON/CSV files in `db_full_scripts/eksport/` show sample outputs.

