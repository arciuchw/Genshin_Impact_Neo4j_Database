//profil_logistyczny_agregacje
MATCH (c1:City)
WHERE c1.pos IS NOT NULL
MATCH (c2:City)
WHERE c1 <> c2 AND c2.pos IS NOT NULL
// Obliczamy dystans między każdą parą
WITH c1, c2, point.distance(c1.pos, c2.pos) AS dist
// Agregujemy dane dla każdego miasta startowego (c1)
RETURN
c1.name AS Miasto,
round(avg(dist)) AS Sredni_Dystans,
round(max(dist)) AS Najdalsza_Podroz,
count(CASE WHEN dist < 4500 THEN 1 END) AS Liczba_Bliskich_Miast,
// Logika biznesowa/lore: Klasyfikacja izolacji
CASE
WHEN avg(dist) > 7000 THEN ’Ekstremalna Izolacja (Wyspiarska)’
WHEN avg(dist) > 5000 THEN ’Peryferia’
ELSE ’Centrum Kontynentu’
END AS Status_Geograficzny
ORDER BY Sredni_Dystans DESC