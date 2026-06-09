MATCH (w:Weapon {name: 'Raven Bow'})-[:IS_TYPE]->(wt:WeaponType)<-[:TRAINED_IN]-(c:Character)
MATCH (c)-[:USES_ELEMENT]->(e:Element)

WITH c, w, e,
     (c.atk_90 + w.base_attack) AS total_attack,
     round(((toFloat(w.base_attack) / c.atk_90) * 100), 1) AS attack_boost_pct

WITH c, w, e, total_attack, attack_boost_pct,
     CASE WHEN w.passive_desc CONTAINS e.name THEN 5 ELSE 0 END AS element_bonus,
     CASE WHEN c.asc_stat_type CONTAINS w.sub_stat THEN 5 ELSE 0 END AS stat_bonus

RETURN c.name AS Postac,
       e.name AS Element,
       total_attack AS Atak_Calkowity,
       attack_boost_pct AS Wzrost_Ataku_proc,
       (element_bonus + stat_bonus) AS Punkty_Synergii
ORDER BY Punkty_Synergii DESC, total_attack DESC, attack_boost_pct DESC
LIMIT 5;