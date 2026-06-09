//add_aino_weapon
CREATE (w:Weapon {
    name: 'Flame-Forged Insight',
    rarity: 4,
    base_attack: 565,
    sub_stat: 'Elemental Mastery',
    sub_stat_value: '110',
    passive_name: 'Smoldering Intuition',
    passive_desc: 'After an Elemental Skill hits an opponent, the character gains a "Heat-Seeker" stack (max 3). Each stack increases Hydro and Pyro DMG by 8% for 12s. At max stacks, Elemental Mastery is increased by 40.',
    location: 'Event Wish'
})

// Typ broni
MERGE (wt:WeaponType {name: 'Claymore'})
MERGE (w)-[:IS_TYPE]->(wt)

// Materiały broni - Seria Sacret Lord (Maski)
MERGE (mw1:Material {name: 'Delirious Decadence of the Sacred Lord', type: 'Weapon Material'})
MERGE (mw2:Material {name: 'Delirious Desolation of the Sacred Lord', type: 'Weapon Material'})
MERGE (mw3:Material {name: 'Delirious Demeanor of the Sacred Lord', type: 'Weapon Material'})
MERGE (mw4:Material {name: 'Delirious Divinity of the Sacred Lord', type: 'Weapon Material'})

// Materiały broni - Odłamki pancerza (Shellshard/Prismshell)
MERGE (ms1:Material {name: 'Cold-Cracked Shellshard', type: 'Elite Drop'})
MERGE (ms2:Material {name: 'Warm Back-Shell', type: 'Elite Drop'})
MERGE (ms3:Material {name: 'Blazing Prismshell', type: 'Elite Drop'})

// Materiały broni - Perły (Transoceanic/Xenochromatic)
MERGE (mp1:Material {name: 'Transoceanic Pearl', type: 'Common Drop'})
MERGE (mp2:Material {name: 'Transoceanic Chunk', type: 'Common Drop'})
MERGE (mp3:Material {name: 'Xenochromatic Crystal', type: 'Common Drop'})

// Tworzenie relacji REQUIRES_MAT
CREATE (w)-[:REQUIRES_MAT]->(mw1)
CREATE (w)-[:REQUIRES_MAT]->(mw2)
CREATE (w)-[:REQUIRES_MAT]->(mw3)
CREATE (w)-[:REQUIRES_MAT]->(mw4)
CREATE (w)-[:REQUIRES_MAT]->(ms1)
CREATE (w)-[:REQUIRES_MAT]->(ms2)
CREATE (w)-[:REQUIRES_MAT]->(ms3)
CREATE (w)-[:REQUIRES_MAT]->(mp1)
CREATE (w)-[:REQUIRES_MAT]->(mp2)
CREATE (w)-[:REQUIRES_MAT]->(mp3)

// Połączenie z Aino
WITH w
MATCH (c:Character {name: 'Aino'})
MERGE (c)-[:EQUIPPED_WITH]->(w)

RETURN w.name AS Bron