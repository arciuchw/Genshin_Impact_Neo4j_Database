//character_synergy_optim
// 1. Zaczynamy od konkretnego punktu zaczepienia (Weapon), co ogranicza przeszukiwanie
PROFILE MATCH (w:Weapon {name: ’Engulfing Lightning’})-[:IS_TYPE]->(wt:WeaponType)<-[:TRAINED_I
MATCH (c)-[:USES_ELEMENT]->(e:Element)
// 2. Wstępne obliczenie ataku i odfiltrowanie "słabych" kandydatów (opcjonalnie)
// Zanim wejdziemy w ciężkie CONTAINS, przekazujemy tylko potrzebne dane
WITH c, w, e,
(c.atk_90 + w.base_attack) AS total_attack
// 3. Wykonujemy ciężkie operacje tekstowe tylko na przefiltrowanym zbiorze
WITH c, w, e, total_attack,
CASE WHEN w.passive_desc CONTAINS e.name THEN 5 ELSE 0 END AS element_bonus,
CASE WHEN c.ascension_stat CONTAINS w.sub_stat THEN 5 ELSE 0 END AS stat_bonus
// 4. Finalne obliczenie procentów tylko dla topowych wyników (oszczędność CPU)
WITH c, e, total_attack, (element_bonus + stat_bonus) AS synergy_score, w
WHERE synergy_score > 0 // Dodatkowy filtr: szukaj tylko tych, którzy mają jakąkolwiek synergię
RETURN c.name AS Postac,
e.name AS Element,
total_attack AS Atak_Calkowity,
round(((toFloat(w.base_attack) / c.atk_90) * 100), 1) AS Wzrost_Ataku_proc,
synergy_score AS Punkty_Synergii
ORDER BY Punkty_Synergii DESC, total_attack DESC
LIMIT 5;
23