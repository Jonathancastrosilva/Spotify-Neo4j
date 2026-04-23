// Recomendar músicas com base nos gêneros que o usuário gosta

MATCH (u:User {name: "Bruno"})-[:LIKE]->(g:Genre)<-[:TYPE]-(m:Music)
WHERE NOT EXISTS {MATCH (u)-[:LISTEN]->(m)}
RETURN DISTINCT m.name AS recomendacao;