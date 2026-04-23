// Criação de Usuarios
MERGE (:User {name: "Ana"});
MERGE (:User {name: "Bruno"});
MERGE (:User {name: "Carla"});
MERGE (:User {name: "Daniel"});
MERGE (:User {name: "Eduarda"});
MERGE (:User {name: "Felipe"});
MERGE (:User {name: "Gabriela"});
MERGE (:User {name: "Henrique"});
MERGE (:User {name: "Isabela"});
MERGE (:User {name: "João"});
MERGE (:User {name: "Karen"});
MERGE (:User {name: "Leonardo"});
MERGE (:User {name: "Mariana"});
MERGE (:User {name: "Nicolas"});
MERGE (:User {name: "Olivia"});
MERGE (:User {name: "Paulo"});
MERGE (:User {name: "Quésia"});
MERGE (:User {name: "Rafael"});
MERGE (:User {name: "Sofia"});
MERGE (:User {name: "Thiago"});
MERGE (:User {name: "Amanda"});
MERGE (:User {name: "Bernardo"});
MERGE (:User {name: "Camila"});
MERGE (:User {name: "Diego"});
MERGE (:User {name: "Elisa"});
MERGE (:User {name: "Fernando"});
MERGE (:User {name: "Giovana"});
MERGE (:User {name: "Hugo"});
MERGE (:User {name: "Igor"});
MERGE (:User {name: "Juliana"});
MERGE (:User {name: "Kevin"});
MERGE (:User {name: "Larissa"});
MERGE (:User {name: "Mateus"});
MERGE (:User {name: "Natália"});
MERGE (:User {name: "Otávio"});
MERGE (:User {name: "Priscila"});
MERGE (:User {name: "Renato"});
MERGE (:User {name: "Simone"});
MERGE (:User {name: "Tatiane"});
MERGE (:User {name: "Vinícius"});

// Criação de Artistas
MERGE (:Artist {name: "Anitta"});
MERGE (:Artist {name: "Drake"});
MERGE (:Artist {name: "Billie Eilish"});
MERGE (:Artist {name: "The Weeknd"});
MERGE (:Artist {name: "Taylor Swift"});
MERGE (:Artist {name: "Bad Bunny"});
MERGE (:Artist {name: "Rihanna"});
MERGE (:Artist {name: "Ed Sheeran"});
MERGE (:Artist {name: "Beyoncé"});
MERGE (:Artist {name: "Kendrick Lamar"});

// Criação de Musicas
MERGE (:Music {name: "Envolver"}); // Artist: Anitta
MERGE (:Music {name: "Show das Poderosas"}); // Artist: Anitta
MERGE (:Music {name: "God's Plan"}); // Artist: Drake
MERGE (:Music {name: "Hotline Bling"}); // Artist: Drake
MERGE (:Music {name: "Bad Guy"}); // Artist: Billie Eilish
MERGE (:Music {name: "Happier Than Ever"}); // Artist: Billie Eilish
MERGE (:Music {name: "Blinding Lights"}); // Artist: The Weeknd
MERGE (:Music {name: "Save Your Tears"}); // Artist: The Weeknd
MERGE (:Music {name: "Shake It Off"}); // Artist: Taylor Swift
MERGE (:Music {name: "Anti-Hero"}); // Artist: Taylor Swift
MERGE (:Music {name: "Tití Me Preguntó"}); // Artist: Bad Bunny
MERGE (:Music {name: "Dakiti"}); // Artist: Bad Bunny
MERGE (:Music {name: "Umbrella"}); // Artist: Rihanna
MERGE (:Music {name: "Diamonds"}); // Artist: Rihanna
MERGE (:Music {name: "Shape of You"}); // Artist: Ed Sheeran
MERGE (:Music {name: "Perfect"}); // Artist: Ed Sheeran
MERGE (:Music {name: "Halo"}); // Artist: Beyoncé
MERGE (:Music {name: "Single Ladies"}); // Artist: Beyoncé
MERGE (:Music {name: "HUMBLE."}); // Artist: Kendrick Lamar
MERGE (:Music {name: "DNA."}); // Artist: Kendrick Lamar

// Criação de Generos
MERGE (:Genre {name: "Pop"});
MERGE (:Genre {name: "Hip Hop"});
MERGE (:Genre {name: "R&B"});
MERGE (:Genre {name: "Reggaeton"});
MERGE (:Genre {name: "Funk Carioca"});
MERGE (:Genre {name: "Latin Trap"});
MERGE (:Genre {name: "Synthpop"});
MERGE (:Genre {name: "Pop Rock"});
MERGE (:Genre {name: "Alternative"});
MERGE (:Genre {name: "Ballad"});

// Criação da relação PUBLISH
WITH [
  {artist: "Anitta", musics: ["Envolver", "Show das Poderosas"]},
  {artist: "Drake", musics: ["God's Plan", "Hotline Bling"]},
  {artist: "Billie Eilish", musics: ["Bad Guy", "Happier Than Ever"]},
  {artist: "The Weeknd", musics: ["Blinding Lights", "Save Your Tears"]},
  {artist: "Taylor Swift", musics: ["Shake It Off", "Anti-Hero"]},
  {artist: "Bad Bunny", musics: ["Tití Me Preguntó", "Dakiti"]},
  {artist: "Rihanna", musics: ["Umbrella", "Diamonds"]},
  {artist: "Ed Sheeran", musics: ["Shape of You", "Perfect"]},
  {artist: "Beyoncé", musics: ["Halo", "Single Ladies"]},
  {artist: "Kendrick Lamar", musics: ["HUMBLE.", "DNA."]}
] AS data

UNWIND data AS row
MATCH (a:Artist {name: row.artist})
UNWIND row.musics AS musicName
MATCH (m:Music {name: musicName})
MERGE (a)-[:PUBLISH]->(m);

// Criação da relação TYPE
WITH [
  {music: "Envolver", genres: ["Reggaeton", "Latin Trap"]},
  {music: "Show das Poderosas", genres: ["Funk Carioca"]},
  {music: "God's Plan", genres: ["Hip Hop"]},
  {music: "Hotline Bling", genres: ["R&B", "Hip Hop"]},
  {music: "Bad Guy", genres: ["Pop", "Alternative"]},
  {music: "Happier Than Ever", genres: ["Alternative", "Ballad"]},
  {music: "Blinding Lights", genres: ["Synthpop", "Pop"]},
  {music: "Save Your Tears", genres: ["Synthpop", "Pop"]},
  {music: "Shake It Off", genres: ["Pop"]},
  {music: "Anti-Hero", genres: ["Pop"]},
  {music: "Tití Me Preguntó", genres: ["Reggaeton"]},
  {music: "Dakiti", genres: ["Reggaeton"]},
  {music: "Umbrella", genres: ["R&B", "Pop"]},
  {music: "Diamonds", genres: ["Pop", "Ballad"]},
  {music: "Shape of You", genres: ["Pop"]},
  {music: "Perfect", genres: ["Ballad", "Pop"]},
  {music: "Halo", genres: ["R&B", "Ballad"]},
  {music: "Single Ladies", genres: ["R&B", "Pop"]},
  {music: "HUMBLE.", genres: ["Hip Hop"]},
  {music: "DNA.", genres: ["Hip Hop"]}
] AS data

UNWIND data AS row
MATCH (m:Music {name: row.music})
UNWIND row.genres AS genreName
MATCH (g:Genre {name: genreName})
MERGE (m)-[:TYPE]->(g);

//Criação da relação FOLLOW
WITH [
  {user: "Ana", artists: ["Anitta"]},
  {user: "Bruno", artists: ["Drake"]},
  {user: "Carla", artists: ["Billie Eilish"]},
  {user: "Daniel", artists: ["The Weeknd"]},
  {user: "Eduarda", artists: ["Anitta", "Rihanna"]},
  {user: "Felipe", artists: ["Drake", "Kendrick Lamar"]},
  {user: "Gabriela", artists: ["Taylor Swift", "Ed Sheeran"]},
  {user: "Henrique", artists: ["Bad Bunny", "Anitta", "Rihanna"]},
  {user: "Isabela", artists: ["Beyoncé", "Rihanna"]},
  {user: "João", artists: ["The Weeknd", "Drake", "Kendrick Lamar"]},
  {user: "Karen", artists: ["Taylor Swift", "Billie Eilish"]},
  {user: "Leonardo", artists: ["Ed Sheeran", "Anitta"]},
  {user: "Mariana", artists: ["Anitta", "Bad Bunny", "Drake"]},
  {user: "Nicolas", artists: ["Kendrick Lamar", "Drake"]},
  {user: "Olivia", artists: ["Billie Eilish", "The Weeknd"]},
  {user: "Paulo", artists: ["Beyoncé"]},
  {user: "Quésia", artists: ["Rihanna"]},
  {user: "Rafael", artists: ["Ed Sheeran"]},
  {user: "Sofia", artists: ["Taylor Swift", "Anitta", "Rihanna"]},
  {user: "Thiago", artists: ["Drake", "The Weeknd"]},
  {user: "Amanda", artists: ["Taylor Swift", "Billie Eilish"]},
  {user: "Bernardo", artists: ["Drake"]},
  {user: "Camila", artists: ["Anitta", "Bad Bunny"]},
  {user: "Diego", artists: ["Kendrick Lamar"]},
  {user: "Elisa", artists: ["Rihanna", "Beyoncé"]},
  {user: "Fernando", artists: ["The Weeknd", "Drake"]},
  {user: "Giovana", artists: ["Ed Sheeran"]},
  {user: "Hugo", artists: ["Anitta", "Rihanna", "Bad Bunny"]},
  {user: "Igor", artists: ["Kendrick Lamar", "Drake"]},
  {user: "Juliana", artists: ["Taylor Swift"]},
  {user: "Kevin", artists: ["The Weeknd", "Billie Eilish"]},
  {user: "Larissa", artists: ["Beyoncé"]}
] AS data

UNWIND data AS row
MATCH (u:User {name: row.user})
UNWIND row.artists AS artistName
MATCH (a:Artist {name: artistName})
MERGE (u)-[:FOLLOW]->(a);

//Criação da relação LIKE
WITH [
  {user: "Ana", genres: ["Pop"]},
  {user: "Bruno", genres: ["Hip Hop"]},
  {user: "Carla", genres: ["Alternative", "Pop"]},
  {user: "Daniel", genres: ["Synthpop"]},
  {user: "Eduarda", genres: ["Pop", "R&B"]},
  {user: "Felipe", genres: ["Hip Hop", "R&B"]},
  {user: "Gabriela", genres: ["Pop", "Pop Rock"]},
  {user: "Henrique", genres: ["Reggaeton", "Latin Trap"]},
  {user: "Isabela", genres: ["R&B", "Ballad"]},
  {user: "João", genres: ["Hip Hop", "R&B"]},
  {user: "Karen", genres: ["Pop", "Alternative"]},
  {user: "Leonardo", genres: ["Pop Rock"]},
  {user: "Mariana", genres: ["Reggaeton", "Pop"]},
  {user: "Nicolas", genres: ["Hip Hop"]},
  {user: "Olivia", genres: ["Alternative", "Ballad"]},
  {user: "Paulo", genres: ["R&B"]},
  {user: "Quésia", genres: ["Pop"]},
  {user: "Rafael", genres: ["Pop Rock"]},
  {user: "Sofia", genres: ["Pop", "R&B", "Ballad"]},
  {user: "Thiago", genres: ["Hip Hop", "Synthpop"]},
  {user: "Amanda", genres: ["Pop", "Alternative"]},
  {user: "Bernardo", genres: ["Hip Hop"]},
  {user: "Camila", genres: ["Reggaeton", "Latin Trap"]},
  {user: "Diego", genres: ["Hip Hop"]},
  {user: "Elisa", genres: ["R&B", "Ballad"]},
  {user: "Fernando", genres: ["Synthpop", "Pop"]},
  {user: "Giovana", genres: ["Pop"]},
  {user: "Hugo", genres: ["Funk Carioca", "Reggaeton"]},
  {user: "Igor", genres: ["Hip Hop"]},
  {user: "Juliana", genres: ["Pop"]},
  {user: "Kevin", genres: ["Alternative", "Synthpop"]},
  {user: "Larissa", genres: ["Ballad"]}
] AS data

UNWIND data AS row
MATCH (u:User {name: row.user})
UNWIND row.genres AS genreName
MATCH (g:Genre {name: genreName})
MERGE (u)-[:LIKE]->(g);

//Criação da relação LISTEN
WITH [
  {user: "Ana", listens: [{music: "Envolver", rating: 9}, {music: "Blinding Lights", rating: 8}]},
  {user: "Bruno", listens: [{music: "God's Plan", rating: 10}, {music: "HUMBLE.", rating: 9}]},
  {user: "Carla", listens: [{music: "Bad Guy", rating: 8}, {music: "Happier Than Ever", rating: 9}]},
  {user: "Daniel", listens: [{music: "Save Your Tears", rating: 8}]},
  {user: "Eduarda", listens: [{music: "Umbrella", rating: 9}, {music: "Diamonds", rating: 8}]},
  {user: "Felipe", listens: [{music: "DNA.", rating: 9}, {music: "God's Plan", rating: 8}]},
  {user: "Gabriela", listens: [{music: "Perfect", rating: 10}, {music: "Shape of You", rating: 9}]},
  {user: "Henrique", listens: [{music: "Dakiti", rating: 8}, {music: "Tití Me Preguntó", rating: 9}]},
  {user: "Isabela", listens: [{music: "Halo", rating: 10}]},
  {user: "João", listens: [{music: "HUMBLE.", rating: 9}, {music: "Blinding Lights", rating: 8}]},
  {user: "Karen", listens: [{music: "Anti-Hero", rating: 9}]},
  {user: "Leonardo", listens: [{music: "Shape of You", rating: 8}]},
  {user: "Mariana", listens: [{music: "Envolver", rating: 9}, {music: "Dakiti", rating: 8}]},
  {user: "Nicolas", listens: [{music: "DNA.", rating: 9}]},
  {user: "Paulo", listens: [{music: "Single Ladies", rating: 9}]},
  {user: "Quésia", listens: [{music: "Umbrella", rating: 8}]},
  {user: "Rafael", listens: [{music: "Perfect", rating: 9}]},
  {user: "Sofia", listens: [{music: "Anti-Hero", rating: 10}, {music: "Halo", rating: 9}]},
  {user: "Thiago", listens: [{music: "God's Plan", rating: 8}, {music: "Save Your Tears", rating: 7}]},

  {user: "Amanda", listens: [{music: "Bad Guy", rating: 9}]},
  {user: "Bernardo", listens: [{music: "HUMBLE.", rating: 8}]},
  {user: "Diego", listens: [{music: "DNA.", rating: 9}]},
  {user: "Elisa", listens: [{music: "Halo", rating: 10}, {music: "Diamonds", rating: 9}]},
  {user: "Fernando", listens: [{music: "Blinding Lights", rating: 9}]},
  {user: "Giovana", listens: [{music: "Perfect", rating: 10}]},
  {user: "Hugo", listens: [{music: "Tití Me Preguntó", rating: 8}]},
  {user: "Igor", listens: [{music: "God's Plan", rating: 9}]},
  {user: "Kevin", listens: [{music: "Save Your Tears", rating: 8}]},
  {user: "Larissa", listens: [{music: "Halo", rating: 9}]}
] AS data

UNWIND data AS row
MATCH (u:User {name: row.user})
UNWIND row.listens AS l
MATCH (m:Music {name: l.music})
MERGE (u)-[r:LISTEN]->(m)
SET r.rating = l.rating;