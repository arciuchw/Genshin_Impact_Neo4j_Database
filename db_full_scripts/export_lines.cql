//polecenia do wykonania jedno na raz
CALL apoc.export.cypher.all('cypher_ex.cql',{});

CALL apoc.export.csv.all('export_csv.csv',{});

CALL apoc.export.json.all('export_json.json',{});