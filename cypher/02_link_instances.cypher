MATCH (n:Resource) WHERE n.uri STARTS WITH 'https://example.org/solar-system/' SET n.name = last(split(n.uri, '/'));
MATCH (n), (c:Class) WHERE c.name IN labels(n) AND n.uri IS NULL MERGE (n)-[:INSTANCE_OF]->(c);
