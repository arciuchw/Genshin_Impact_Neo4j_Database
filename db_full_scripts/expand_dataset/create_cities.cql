CREATE CONSTRAINT FOR(c:City) REQUIRE c.name IS UNIQUE;
UNWIND[{city:'Mondstadt',reg:'Mondstadt'},
        {city:'Liyue Harbor',reg:'Liyue'},
        {city:'Inazuma City', reg:'Inazuma'},
        {city:'Sumeru City', reg:'Sumeru'},
        {city: 'Court of Fontaine', reg:'Fontaine'},
        {city: 'Stadium of the Sacred Flame',reg:'Natlan'},
        {city: 'Nasha Town', reg:'Nod-Krai'}]as list

MERGE(c:City{name:list.city})
MERGE(r:Region{name:list.reg})
MERGE (c)-[:IS_A_CAPITAL_OF]->(r)
RETURN 
    c.name AS Miasto_Stoleczne, 
    r.name AS Region, 
    "Główny Ośrodek" AS Opis
ORDER BY r.name ASC;