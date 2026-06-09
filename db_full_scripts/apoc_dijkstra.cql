// 1. Znajdź punkt startowy i końcowy
MATCH (startNode:Domain {name: 'Ancient Watchtower'})
MATCH (endNode:City {name: 'Mondstadt'})

// 2. Uruchom algorytm Dijkstry
CALL apoc.algo.dijkstra(
    startNode, 
    endNode, 
    'PATH',      
    'distance'
) 
YIELD path, weight

// 3. Zwróć czytelne wyniki
RETURN 
    [n in nodes(path) | n.name] AS Przystanki,
    weight AS Calkowity_Dystans_KM