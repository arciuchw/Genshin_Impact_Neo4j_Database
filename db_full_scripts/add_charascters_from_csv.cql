//2.Unique constraint - index do wstawienia - rodzaje węzłów
CREATE CONSTRAINT FOR(c:Character) REQUIRE c.character_name IS UNIQUE;
CREATE CONSTRAINT FOR(wt:WeaponType) REQUIRE wt.weapon_type IS UNIQUE;
CREATE CONSTRAINT FOR(r:Region) REQUIRE r.name IS UNIQUE;
CREATE CONSTRAINT FOR(e:Element) REQUIRE e.name IS UNIQUE;
CREATE CONSTRAINT FOR(o:Organization) REQUIRE o.name IS UNIQUE;
CREATE CONSTRAINT FOR(m: Material) REQUIRE m.name IS UNIQUE;

//csv_op
// 1. Czyszczenie bazy
MATCH (n) DETACH DELETE n;

// 2. Ładowanie pliku
LOAD CSV WITH HEADERS FROM 'file:///genshin_characters.csv' AS row
// 3. Tworzenie Postaci
CREATE (c:Character {
    name: row.character_name,
    rarity: toInteger(row.rarity),
    model: row.model,
    constellation: row.constellation,
    birthday: row.birthday,
    release_date: row.release_date,
    limited: toBoolean(row.limited),
    
    // Głosy (czyszczenie)
    voice_jp: trim(split(row.voice_jp, '(')[0]),
    voice_cn: trim(split(row.voice_cn, '(')[0]),
    voice_kr: trim(split(row.voice_kr, '(')[0]),
    voice_eng: row.voice_eng,

    // --- STATYSTYKI (toInteger) ---
    hp_90: toInteger(row.hp_90_90), atk_90: toInteger(row.atk_90_90), def_90: toInteger(row.def_90_90),
    hp_80: toInteger(row.hp_80_80), atk_80: toInteger(row.atk_80_80), def_80: toInteger(row.def_80_80),
    hp_70: toInteger(row.hp_70_70), atk_70: toInteger(row.atk_70_70), def_70: toInteger(row.def_70_70),
    hp_60: toInteger(row.hp_60_60), atk_60: toInteger(row.atk_60_60), def_60: toInteger(row.def_60_60),
    hp_50: toInteger(row.hp_50_50), atk_50: toInteger(row.atk_50_50), def_50: toInteger(row.def_50_50),
    hp_40: toInteger(row.hp_40_40), atk_40: toInteger(row.atk_40_40), def_40: toInteger(row.def_40_40),
    hp_20: toInteger(row.hp_20_20), atk_20: toInteger(row.atk_20_20), def_20: toInteger(row.def_20_20),
    hp_1: toInteger(row.hp_1_20),   atk_1: toInteger(row.atk_1_20),   def_1: toInteger(row.def_1_20),

    // --- PROGRESJA SPECJALNA ---
    asc_stat_type: row.ascension,
    special_0: row.spsecial_0, // uwaga na literówkę 'spsecial' w Twoim CSV!
    special_6: row.special_6
})

// 4. WEAPON TYPE JAKO WĘZEŁ
MERGE (w:WeaponType {name: row.weapon_type})
CREATE (c)-[:TRAINED_IN]->(w)
// 6. VISION I REGIONY
MERGE (v:Element {name: row.vision})
CREATE (c)-[:USES_ELEMENT]->(v)

MERGE (o:Organization {name: row.affiliation})
MERGE (r:Region {name: row.region})
CREATE (c)-[:MEMBER_OF]->(o)
MERGE (o)-[:OPERATES_IN]->(r)

// 7. MATERIAŁY (Naprawione Talent Books i Common Mats)
MERGE (spec:Material {name: row.ascension_specialty, type: 'Specialty'})
MERGE (boss:Material {name: row.ascension_boss, type: 'Boss Drop'})
MERGE (weekly:Material {name: row.talent_weekly, type: 'Weekly Boss'})
MERGE (book:Material {name: row.`talent_book_1-2`, type: 'Talent Book'}) // BACKTICKI!
MERGE (common:Material {name: row.ascension_material, type: 'Common Drop'})

CREATE (c)-[:REQUIRES_MAT]->(spec)
CREATE (c)-[:REQUIRES_MAT]->(boss)
CREATE (c)-[:REQUIRES_MAT]->(weekly)
CREATE (c)-[:REQUIRES_MAT]->(book)
CREATE (c)-[:REQUIRES_MAT]->(common)

// 8. LORE (Region -> Element)
WITH count(*) as dummy
MATCH (mond:Region {name: 'Mondstadt'}), (anemo:Element {name: 'Anemo'}) MERGE (mond)-[:REPRESENTS]->(anemo)
WITH count(*) as dummy
MATCH (liyue:Region {name: 'Liyue'}), (geo:Element {name: 'Geo'}) MERGE (liyue)-[:REPRESENTS]->(geo)
WITH count(*) as dummy
MATCH (ina:Region {name: 'Inazuma'}), (ele:Element {name: 'Electro'}) MERGE (ina)-[:REPRESENTS]->(ele)
WITH count(*) as dummy
MATCH (sum:Region {name: 'Sumeru'}), (den:Element {name: 'Dendro'}) MERGE (sum)-[:REPRESENTS]->(den)
WITH count(*) as dummy
MATCH (fon:Region {name: 'Fontaine'}), (hyd:Element {name: 'Hydro'}) MERGE (fon)-[:REPRESENTS]->(hyd);