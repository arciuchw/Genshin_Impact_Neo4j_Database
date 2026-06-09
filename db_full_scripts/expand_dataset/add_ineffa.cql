// --- DODANIE POSTACI: INEFFA ---

CREATE (c:Character {
    name: 'Ineffa',
    rarity: 5,
    model: 'Medium Female',
    constellation: 'Vanilla Planifolia',
    birthday: '02-Apr',
    special_dish: 'Thunderclap Slash!',
    release_date: '07/30/25',
    limited: true,
    voice_eng: 'Angelina Danielle Cama',
    voice_cn: 'Meijia',
    voice_jp: 'Nakajima Megumi',
    voice_kr: 'Seung Ye-won',
    ascension_stat: 'CRIT Rate',
    // Statystyki poziomy 80-90
    hp_90_90: 12613, atk_90_90: 330, def_90_90: 828,
    hp_80_90: 11720, atk_80_90: 306, def_80_90: 769,
    hp_80_80: 11120, atk_80_80: 290, def_80_80: 730,
    // Statystyki poziomy 60-80
    hp_70_80: 10240, atk_70_80: 267, def_70_80: 672,
    hp_70_70: 9640,  atk_70_70: 251, def_70_70: 633,
    hp_60_70: 8771,  atk_60_70: 229, def_60_70: 576,
    hp_60_60: 8171,  atk_60_60: 213, def_60_60: 536,
    // Statystyki poziomy 40-60
    hp_50_60: 7310,  atk_50_60: 191, def_50_60: 480,
    hp_50_50: 6513,  atk_50_50: 170, def_50_50: 427,
    hp_40_50: 5661,  atk_40_50: 148, def_40_50: 372,
    hp_40_40: 5064,  atk_40_40: 132, def_40_40: 332,
    // Statystyki poziomy 1-40
    hp_20_40: 3385,  atk_20_40: 88,  def_20_40: 222,
    hp_20_20: 2544,  atk_20_20: 66,  def_20_20: 167,
    hp_1_20: 981,    atk_1_20: 26,   def_1_20: 64,
    special_0: '0.0%', special_1: '0.0%', special_2: '4.8%', 
    special_3: '9.6%', special_4: '9.6%', special_5: '14.4%', special_6: '19.2%'
})

// Relacje świata i elementy
MERGE (electro:Element {name: 'Electro'})
MERGE (polearm:WeaponType {name: 'Polearm'})
MERGE (nodkrai:Region {name: 'Nod-Krai'})
MERGE (shop:Organization {name: 'Clink-Clank Krumkake Craftshop'})

// Materiały (Używając REQUIRES_MAT)
MERGE (m1:Material {name: 'Conflict Series', type: 'Talent Book'})
MERGE (m2:Material {name: 'Glowing Hornshroom', type: 'Local Specialty'})
MERGE (m3:Material {name: 'Secret Source Airflow Accumulator', type: 'Boss Drop'})
MERGE (m4:Material {name: 'Sentry\'s Wooden Whistle', type: 'Common Drop'})

CREATE (c)-[:USES_ELEMENT]->(electro)
CREATE (c)-[:TRAINED_IN]->(polearm)
CREATE (c)-[:MEMBER_OF]->(shop)
CREATE (shop)-[:OPERATES_IN]->(nodkrai)
CREATE (c)-[:REQUIRES_MAT]->(m1)
CREATE (c)-[:REQUIRES_MAT]->(m2)
CREATE (c)-[:REQUIRES_MAT]->(m3)
CREATE (c)-[:REQUIRES_MAT]->(m4)

RETURN c;