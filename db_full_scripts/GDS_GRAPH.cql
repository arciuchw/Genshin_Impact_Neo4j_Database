CALL gds.graph.project(
  'fullGenshinGraph_new',           // Nazwa grafu w pamięci
  '*',                          // Wszystkie etykiety węzłów
  {
    EQUIPPED_WITH: { orientation: 'UNDIRECTED' },
    IS_A_CAPITAL_OF: { orientation: 'UNDIRECTED' },
    IS_TYPE: { orientation: 'UNDIRECTED' },
    MEMBER_OF: { orientation: 'UNDIRECTED' },
    OPERATES_IN: { orientation: 'UNDIRECTED' },
    PATH: { orientation: 'UNDIRECTED' },
    REPRESENTS: { orientation: 'UNDIRECTED' },
    REQUIRES_MAT: { orientation: 'UNDIRECTED' },
    TRAINED_IN: { orientation: 'UNDIRECTED' },
    USES_ELEMENT: { orientation: 'UNDIRECTED' },
    CAN_BE_OBTAINED: {orientation: 'UNDIRECTED'},
    LAYS_IN:{orientation: 'UNDIRECTED'}
  }
)
