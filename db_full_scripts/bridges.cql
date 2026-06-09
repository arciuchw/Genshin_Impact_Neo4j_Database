CALL gds.bridges.stream(
’fullGenshinGraph_new’, // Nazwa Twojego grafu jako STRING
{} // Pusta mapa konfiguracji
)
YIELD
from, // Tylko nazwa zmiennej (ID węzła startowego)
to, // Tylko nazwa zmiennej (ID węzła końcowego)
remainingSizes // Tylko nazwa zmiennej (Lista rozmiarów komponentów)
/* Szybkie wyszukanie nazw węzłów po ich wewnętrznych identyfikatorach ID */
MATCH (start) WHERE id(start) = from
MATCH (end) WHERE id(end) = to
RETURN
start.name AS Element_A,
labels(start) AS Typ_A,
’--- MOST ---’ AS Relacja,
end.name AS Element_B,
labels(end) AS Typ_B,
remainingSizes AS Rozmiary_Czesci
ORDER BY remainingSizes DESC