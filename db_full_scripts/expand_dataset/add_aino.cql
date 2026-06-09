//add_aino

CREATE (c:Character {
    name: 'Aino',
    rarity: 4,
    model: 'Medium Female',
    constellation: 'Cervus Volans',
    birthday: '14-Nov',
    special_dish: 'Searing Stew',
    release_date: '08/28/24',
    limited: false,
    voice_eng: 'Erica Lindbeck',
    voice_cn: 'Zhuang Que',
    voice_jp: 'Asami Seto',
    voice_kr: 'Kim Bo-na',
    ascension_stat: 'Hydro DMG Bonus',
    // Statystyki poziomy 80-90 (Skalowanie 4*)
    hp_90_90: 11241, atk_90_90: 191, def_90_90: 651,
    hp_80_90: 10562, atk_80_90: 180, def_80_90: 612,
    hp_80_80: 9871,  atk_80_80: 168, def_80_80: 572,
    // Statystyki poziomy 60-80
    hp_70_80: 9194,  atk_70_80: 156, def_70_80: 533,
    hp_70_70: 8521,  atk_70_70: 145, def_70_70: 494,
    hp_60_70: 7851,  atk_60_70: 134, def_60_70: 455,
    hp_60_60: 7179,  atk_60_60: 122, def_60_60: 416,
    // Statystyki poziomy 40-60
    hp_50_60: 6511,  atk_50_60: 111, def_50_60: 377,
    hp_50_50: 5744,  atk_50_50: 98,  def_50_50: 333,
    hp_40_50: 5078,  atk_40_50: 86,  def_40_50: 294,
    hp_40_40: 4412,  atk_40_40: 75,  def_40_40: 256,
    // Statystyki poziomy 1-40
    hp_20_40: 3075,  atk_20_40: 52,  def_20_40: 178,
    hp_20_20: 2213,  atk_20_20: 38,  def_20_20: 128,
    hp_1_20: 860,    atk_1_20: 15,   def_1_20: 50,
    special_0: '0.0%', special_1: '0.0%', special_2: '6.0%', 
    special_3: '12.0%', special_4: '12.0%', special_5: '18.0%', special_6: '24.0%'
})

// Relacje świata i elementy
MERGE (hydro:Element {name: 'Hydro'})
MERGE (claymore:WeaponType {name: 'Claymore'})
MERGE (nodkrai:Region {name: 'Nod-Krai'})
MERGE (shop:Organization {name: 'Clink-Clank Krumkake Craftshop'})

// Materiały (Używając REQUIRES_MAT)
MERGE (m1:Material {name: 'Conflict Series', type: 'Talent Book'})
MERGE (m2:Material {name: 'Glowing Hornshroom', type: 'Local Specialty'})
MERGE (m3:Material {name: 'Precision Kuuvahki Stamping Die', type: 'Boss Drop'})
MERGE (m4:Material {name: 'Sentry\'s Wooden Whistle', type: 'Common Drop'})
MERGE (m5:Material {name: 'Eroded Sunfire', type: 'Weekly Boss Drop'})

MERGE(c)-[:USES_ELEMENT]->(hydro)
MERGE (c)-[:TRAINED_IN]->(claymore)
MERGE (c)-[:MEMBER_OF]->(shop)
MERGE(shop)-[:OPERATES_IN]->(nodkrai)

// Powiązania materiałów
MERGE (c)-[:REQUIRES_MAT]->(m1)
MERGE (c)-[:REQUIRES_MAT]->(m2)
MERGE (c)-[:REQUIRES_MAT]->(m3)
MERGE (c)-[:REQUIRES_MAT]->(m4)
MERGE (c)-[:REQUIRES_MAT]->(m5)

RETURN c;