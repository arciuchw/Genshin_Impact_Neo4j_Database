//indeks dla nazw broni
CREATE CONSTRAINT weapon_name_unique FOR (w:Weapon) REQUIRE w.name IS UNIQUE;
LOAD CSV WITH HEADERS FROM 'file:///GenshinWeaponsData.csv' AS row
MERGE (w:Weapon {name: row.name})
SET w.rarity = toInteger(row.rarity),
    w.base_attack = toInteger(row.baseAttack),
    w.sub_stat = row.subStat,
    w.passive_desc = row.passiveDesc, 
    w.location = row.location
MERGE (wt:WeaponType {name: row.type})
MERGE (w)-[:IS_TYPE]->(wt)
WITH w, row
WHERE row.ascensionMaterial IS NOT NULL
MERGE (m:Material {name: row.ascensionMaterial})
ON CREATE SET m.type = 'Weapon Material'
MERGE (w)-[:REQUIRES_MAT]->(m)
RETURN count(w);