// Quais usuários ouviram uma música especifica

MATCH (u:User)-[r:LISTEN]->(m:Music {name: "Envolver"})
RETURN u.name AS usuario, r.rating AS nota;