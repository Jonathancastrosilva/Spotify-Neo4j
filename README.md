# Spotify Neo4j
Projeto de exemplo para modelagem de usuários, músicas, artistas e gêneros em um banco de grafos Neo4j.

## Sobre
Este repositório contém um conjunto de dados fictícios com nós e relacionamentos para um projeto em Neo4j. O foco é representar usuários, músicas, artistas e gêneros, além de suas relações.

## Estrutura do repositório
- `imagens/`: imagens do grafo para visualizar a estrutura do projeto.
- `query/`: arquivos Cypher para criar nós e relacionamentos (`criacao_nos_e_relacoes.cypher`) e consultas de exemplo (arquivos restantes).

## Conteúdo do script Cypher
O arquivo `query/criacao_nos_e_relacoes.cypher` inclui:
- Criação de nós para `User`, `Artist`, `Music` e `Genre`.
- Relacionamentos `PUBLISH` entre os nós `Artist` e `Music`.
- Relacionamentos `TYPE` entre os nós `Music` e `Genre`.
- Relacionamentos `FOLLOW` entre os nós `User` e `Artist`.
- Relacionamentos `LIKE` entre os nós `User` e `Genre`.
- Relacionamentos `LISTEN` entre os nós `User` e `Music`, com um atributo `rating`.

Os arquivos arquivos restantes da pasta `query/` contêm exemplos de consultas MATCH e RETURN para recuperar dados do grafo.

## Observações
- As imagens em `imagens/` ajudam a entender a modelagem visual do grafo.
- Esta atividade foi feita pelo Neo4j Desktop.