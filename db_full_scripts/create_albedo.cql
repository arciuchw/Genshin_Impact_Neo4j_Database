
MATCH(n) DETACH DELETE n

CREATE (c:Character {
    name: 'Albedo',
    rarity: 5,
    model: 'Medium Male',
    constellation: 'Princeps Cretaceus',
    birthday: '13-Sep',
    special_dish: 'Woodland Dream',
    release_date: '12/23/20',
    limited: true,
    voice_eng: 'Khoi Dao',
    voice_cn: 'Mace',
    voice_jp: 'Kenji Nojima',
    voice_kr: 'Kim Myung-jun',
    ascension_stat: 'Geo Dmg Bonus',
    // Statystyki poziomy 80-90
    hp_90_90: 13226, atk_90_90: 251, def_90_90: 876,
    hp_80_90: 12296, atk_80_90: 233, def_80_90: 815,
    hp_80_80: 11669, atk_80_80: 222, def_80_80: 773,
    // Statystyki poziomy 60-80
    hp_70_80: 10746, atk_70_80: 204, def_70_80: 712,
    hp_70_70: 10119, atk_70_70: 192, def_70_70: 670,
    hp_60_70: 9207,  atk_60_70: 175, def_60_70: 610,
    hp_60_60: 8579,  atk_60_60: 163, def_60_60: 568,
    // Statystyki poziomy 40-60
    hp_50_60: 7675,  atk_50_60: 146, def_50_60: 508,
    hp_50_50: 6839,  atk_50_50: 130, def_50_50: 453,
    hp_40_50: 5944,  atk_40_50: 113, def_40_50: 394,
    hp_40_40: 5317,  atk_40_40: 101, def_40_40: 352,
    // Statystyki poziomy 1-40
    hp_20_40: 3554,  atk_20_40: 68,  def_20_40: 235,
    hp_20_20: 2671,  atk_20_20: 51,  def_20_20: 177,
    hp_1_20: 1030,   atk_1_20: 20,   def_1_20: 68,
    special_0: '0.0%', special_1: '0.0%', special_2: '7.2%', 
    special_3: '14.4%', special_4: '14.4%', special_5: '21.6%', special_6: '28.8%'
})
MERGE (geo:Element{name:'Geo'})
MERGE (anemo:Element{name:'Aero'})
MERGE (sword:WeaponType {name: 'Sword'})
MERGE (knights:Organization {name: 'Knights of Favonius'})
MERGE (mond:Region {name: 'Mondstadt'})
//ascension materials
MERGE (tb:Material {name: 'Ballad Series', category: 'Talent Book'})
MERGE (cecilia:Material {name: 'Cecilia', category: 'Local Specialty'})
MERGE (scroll:Material {name: 'Divining Scroll', category: 'Common Drop'})
MERGE (pillar:Material {name: 'Basalt Pillar', category: 'Boss Drop'})
MERGE (tw:Material {name: 'Tusk of Monoceros Caeli', category: 'Weekly Boss Drop'})

CREATE (c)-[:USES_ELEMENT]->(geo)
CREATE (c)-[:TRAINED_IN]->(sword)
CREATE (c)-[:MEMBER_OF]->(knights)
CREATE (knights)-[:OPERATES_IN]->(mond)
CREATE (mond)-[:REPRESENTS]->(anemo)
CREATE (c)-[:REQUIRES_ASCENSION]->(cecilia)
CREATE (c)-[:REQUIRES_ASCENSION]->(scroll)
CREATE (c)-[:REQUIRES_ASCENSION]->(pillar)
CREATE (c) -[:REQUIRES_ASCENSION]->(tb)
CREATE (c) -[:REQUIRES_ASCENSION]->(tw)
return c;