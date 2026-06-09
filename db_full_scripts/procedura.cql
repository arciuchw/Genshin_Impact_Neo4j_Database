CALL apoc.custom.installProcedure(
  'getCharacterPower(name :: STRING) :: (postac :: STRING, total_atk :: INTEGER)', 
  'MATCH (c:Character {name: $name})
   OPTIONAL MATCH (c)-[:EQUIPPED]->(w:Weapon)
   // Używamy atk_90, bo tak masz w csv_operations.cql
   RETURN c.name AS postac, 
          toInteger(coalesce(c.atk_90, 0) + coalesce(w.base_attack, 0)) AS total_atk', 
  'neo4j', 
  'WRITE', 
  'Oblicza całkowity atak postaci wraz z bronią'
);