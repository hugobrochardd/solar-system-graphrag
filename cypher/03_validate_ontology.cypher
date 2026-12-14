MATCH (a)-[r]->(b)
MATCH (p:Property)-[:domain]->(d:Class)
MATCH (p)-[:range]->(rg:Class)
WHERE p.name = type(r)
WITH a,r,b,d,rg,
 EXISTS { MATCH (a)-[:INSTANCE_OF]->(:Class)-[:subClassOf*0..]->(d) } AS validDomain,
 EXISTS { MATCH (b)-[:INSTANCE_OF]->(:Class)-[:subClassOf*0..]->(rg) } AS validRange
RETURN type(r) AS relationship, count(*) AS checked,
 sum(CASE WHEN validDomain AND validRange THEN 0 ELSE 1 END) AS violations;
