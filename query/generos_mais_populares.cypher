// Gêneros mais populares entre usuários

MATCH (:User)-[r:LIKE]->(g:Genre)
RETURN g.name AS genero, COUNT(r) AS popularidade
ORDER BY popularidade DESC;