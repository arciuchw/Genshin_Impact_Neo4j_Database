UNWIND [
  {old: 'decarabian', new: 'Decarabian Tile'},
  {old: 'distantant-sea', new: 'Golden Branch of a Distant Sea'},
  {old: 'dandelion', new: 'Shackles of the Dandelion Gladiator'},
  {old: 'aerosiderite', new: 'Aerosiderite'},
  {old: 'guyun', new: 'Guyun Pillar'},
  {old: 'elixir', new: 'Mist Veiled Elixir'},
  {old: 'boreal', new: 'Boreal Wolfs Nostalgia'},
  {old: 'mask', new: 'Oni Mask'},
  {old: 'narukami', new: 'Narukamis Valor'}
] AS pair
MATCH (m:Material {name: pair.old})
SET m.name = pair.new
RETURN count(m) AS Zaktualizowano;