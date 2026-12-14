MATCH (m:Moon)-[:ORBITS]->(p:Planet)-[:ORBITS]->(s:Star {name:'Sun'}) MERGE (m)-[r:ORBITS_SUN_INDIRECTLY]->(s) SET r.inferred=true;
