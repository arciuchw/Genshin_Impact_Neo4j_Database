//farm_report_optim
// Zmieniono na UNION ALL - brak zbędnej deduplikacji
PROFILE MATCH(m:Material)<-[:REQUIRES_MAT]-(c:Character{name:’Venti’})
RETURN m.name AS Nazwa, m.type AS Typ, ’Postać: ’ + c.name AS Cel
UNION ALL
MATCH(n:Material)<-[:REQUIRES_MAT]-(w:Weapon{name:’Favonius Warbow’})
// Dodajmy filtr na rzadkość, skoro w opisie masz "Broń 5*"
WHERE w.rarity = 5
RETURN n.name AS Nazwa, n.type AS Typ, ’Broń 5*: ’ + w.name AS Cel
ORDER BY Typ;