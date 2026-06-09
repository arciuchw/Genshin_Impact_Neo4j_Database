MATCH(m:Material)<-[REQUIRES_MAT]-(c:Character{name:'Amber'})
RETURN m.name AS Material, 'Potrzebny dla postaci' AS Cel
UNION
MATCH(m:Material{type: 'Weapon Material'})<-[REQUIRES_MAT]-(w:Weapon{ name: 'Raven Bow'})
RETURN m.name as Material, 'Potrzebny do broni' AS Cel
ORDER BY Material;