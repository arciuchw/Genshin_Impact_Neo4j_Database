//visit_cities
MATCH path = (start:City {name: "Nasha Town"})-[:PATH*6]-(start)
// Poprawiony warunek logiczny - sprawdzamy czy wszystkie wymagane miasta są w ścieżce
WHERE all(cityName IN ["Court of Fontaine", "Mondstadt", "Liyue Harbor", "Sumeru City","Inazuma City"] 
      WHERE cityName IN [node IN nodes(path) | node.name])

WITH path, 
     reduce(totalDist = 0, r IN relationships(path) | totalDist + r.distance) AS suma_dystansu

RETURN 
    // Usuwamy ostatnią strzałkę dla estetyki
    substring(reduce(s = "", n IN nodes(path) | s + n.name + " -> "), 0, size(reduce(s = "", n IN nodes(path) | s + n.name + " -> ")) - 4) AS Pelny_Opis_Trasy,
    [n IN nodes(path) | n.name] AS Lista_Miast,
    suma_dystansu AS Dystans_Jednostki
ORDER BY suma_dystansu ASC
LIMIT 1