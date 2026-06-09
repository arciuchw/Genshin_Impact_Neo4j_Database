    MATCH (c:Character{name:'Amber'})-[:TRAINED_IN]->(wt:WeaponType)<-[:IS_TYPE]-(w:Weapon)
WHERE 
  (c.asc_stat_type CONTAINS 'ATK' AND w.sub_stat CONTAINS 'ATK') OR
  (c.asc_stat_type CONTAINS 'CRIT' AND w.sub_stat CONTAINS 'CRIT') OR
  (c.asc_stat_type CONTAINS 'Energy Recharge' AND w.sub_stat CONTAINS 'Energy')
RETURN c.name AS Postac, 
       c.asc_stat_type AS Bonus_Postaci, 
       w.name AS Rekomendowana_Bron, 
       w.sub_stat AS Statystyka_Broni
ORDER BY c.name
LIMIT 15;