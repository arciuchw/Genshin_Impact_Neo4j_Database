//add_position
// 1. Ustawienie współrzędnych dla miast kontynentalnych
MATCH (c:City {name: ’Mondstadt’}) SET c.pos = point({x: 2245, y: 1560, crs: ’cartesian’});
MATCH (c:City {name: ’Liyue Harbor’}) SET c.pos = point({x: 1150, y: -850, crs: ’cartesian’});
MATCH (c:City {name: ’Inazuma City’}) SET c.pos = point({x: 4500, y: -2500, crs: ’cartesian’});
MATCH (c:City {name: ’Sumeru City’}) SET c.pos = point({x: -1200, y: -1100, crs: ’cartesian’});
MATCH (c:City {name: ’Court of Fontaine’}) SET c.pos = point({x: -1800, y: 2200, crs: ’cartesia
MATCH (c:City {name: ’Stadium of the Sacred Flame’}) SET c.pos = point({x: -5800, y: -3200, crs
MATCH (c:City {name: ’Nasha Town’})
SET c.pos = point({x: -4500, y: 4500, crs: ’cartesian’}),
c.is_island = true;