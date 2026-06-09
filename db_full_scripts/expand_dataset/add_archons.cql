UNWIND [
  {char: 'Venti', org: 'Anemo Archon', reg: 'Mondstadt'},
  {char: 'Raiden Shogun', org: 'Electro Archon', reg: 'Inazuma'},
  {char: 'Zhongli', org: 'Geo Archon', reg: 'Liyue'},
  {char: 'Mavuika', org: 'Pyro Archon', reg: 'Natlan'},
  {char: 'Nahida', org: 'Dendro Archon', reg: 'Sumeru'}
] AS row

// 1. Znajdź postać i upewnij się, że region istnieje (lub stwórz go)
MATCH (c:Character {name: row.char})
MERGE (r:Region {name: row.reg})

// 2. Stwórz nową organizację
MERGE (o:Organization {name: row.org})

// 3. Usuń STARE powiązania (OPTIONAL MATCH zapobiega zatrzymaniu zapytania, jeśli postać nie ma organizacji)
WITH c, o, r
OPTIONAL MATCH (c)-[old_r:MEMBER_OF]->()
DELETE old_r

// 4. Stwórz NOWE powiązania
MERGE (c)-[:MEMBER_OF]->(o)
MERGE (o)-[:OPERATES_IN]->(r)

RETURN c.name AS Postac, o.name AS Nowa_Organizacja, r.name AS Region;