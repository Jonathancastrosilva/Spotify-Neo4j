// Top 5 artistas mais seguidos

MATCH (:User)-[r:FOLLOW]->(a:Artist)
RETURN a.name AS artista, COUNT(r) AS seguidores
ORDER BY seguidores DESC
LIMIT 5;