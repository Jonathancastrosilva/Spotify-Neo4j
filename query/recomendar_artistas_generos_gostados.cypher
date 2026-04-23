// Recomendar artistas com base nos gêneros gostados

MATCH (u:User {name: "Elisa"})-[:LIKE]->(g:Genre)<-[:TYPE]-(m:Music)<-[:PUBLISH]-(a:Artist)
WHERE NOT EXISTS {MATCH (u)-[:FOLLOW]->(a)}
RETURN DISTINCT a.name AS artista_recomendado;