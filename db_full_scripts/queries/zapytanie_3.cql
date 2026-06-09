MATCH (c:Character {name: 'Amber'})
MATCH (w:Weapon {name: 'Raven Bow'})
MERGE (c)-[r:EQUIPPED_WITH]->(w)
RETURN c.name + " używa teraz " + w.name AS Wynik_Operacji;