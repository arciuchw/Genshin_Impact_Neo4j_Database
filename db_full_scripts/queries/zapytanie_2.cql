MATCH (c:Character)-[:USES_ELEMENT]->(e:Element)
MATCH (c)-[:TRAINED_IN]->(wt:WeaponType)<-[:IS_TYPE]-(w:Weapon)
WHERE w.passive_desc CONTAINS e.name
RETURN c.name, e.name AS Element, w.name, w.passive_desc
ORDER BY e.name;