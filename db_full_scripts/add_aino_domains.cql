//add_aino_domains
// 1. Definicja Regionów (Musimy je zdefiniować w tym samym bloku, aby zmienne nk i nat działały)
MERGE (nk:Region {name: 'Nod-Krai'})
MERGE (nat:Region {name: 'Natlan'})

// 2. Tworzenie źródeł (Bossowie i Domeny)
MERGE (b:Boss {name: 'Knuckle Duckle'})-[:LAYS_IN]->(nk)
SET b.pos = point({x: -4800, y: 4300, crs: 'cartesian'})

MERGE (d1:Domain {name: 'Lightless Capital'})-[:LAYS_IN]->(nk)
SET d1.pos = point({x: -4200, y: 4700, crs: 'cartesian'})

MERGE (d2:Domain {name: 'Ancient Watchtower'})-[:LAYS_IN]->(nat)
SET d2.pos = point({x: -5500, y: -3000, crs: 'cartesian'})

// 3. Powiązanie materiałów - używamy MERGE zamiast MATCH
// Dzięki temu, jeśli materiału nie ma, zostanie stworzony i relacja powstanie
WITH b, d1, d2
MERGE (m1:Material {name: 'Precision Kuuvahki Stamping Die'})
MERGE (m2:Material {name: 'Eroded Sunfire'})
MERGE (m3:Material {name: 'Philosophies of Elysium'})
MERGE (m4:Material {name: 'Delirious Decadence of the Sacred Lord'})
MERGE (m5:Material {name: 'Blazing Prismshell'})

// Teraz tworzymy relacje
MERGE (m1)-[:CAN_BE_OBTAINED]->(b)
MERGE (m2)-[:CAN_BE_OBTAINED]->(b)
MERGE (m3)-[:CAN_BE_OBTAINED]->(d1)
MERGE (m4)-[:CAN_BE_OBTAINED]->(d2)
MERGE (m5)-[:CAN_BE_OBTAINED]->(d2)

// 4. Budowa sieci PATH
WITH count(*) as scope
MATCH (reg:Region)<-[:IS_A_CAPITAL_OF]-(stolica:City)
MATCH (reg)<-[:LAYS_IN]-(cel)
WHERE (cel:Boss OR cel:Domain)
  AND stolica.pos IS NOT NULL 
  AND cel.pos IS NOT NULL

WITH stolica, cel, reg, point.distance(stolica.pos, cel.pos) AS dist
MERGE (stolica)-[r:PATH]-(cel)
SET r.distance = round(dist)

RETURN stolica.name AS Stolica, 
       reg.name AS Region, 
       cel.name AS Cel, 
       r.distance AS KM;