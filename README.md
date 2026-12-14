# Solar System — Knowledge Graph and GraphRAG

INF 528 — Assignment 4. Neo4j Aura, RDFLib, rdflib-neo4j and Google Colab.

## Reproduce
1. Use a fresh Neo4j database. Run `cypher/01_create_lpg.cypher`.
2. Open the notebook in Colab and execute its first five cells to generate and import the ontology. Enter your own connection details.
3. After importing the ontology, run the following Cypher statement in Aura to assign readable names to ontology resources:

   ```cypher
   MATCH (n:Resource)
   WHERE n.uri STARTS WITH 'https://example.org/solar-system/'
   SET n.name = last(split(n.uri, '/'));
   ```

   Then run `cypher/02_link_instances.cypher`, then `cypher/03_validate_ontology.cypher` (expected 39 checked, zero violations).
4. Run `cypher/04_inference.cypher` and validate again (expected 51 checked, zero violations).
5. Continue the notebook from the schema cell. Copy each generated prompt to an LLM, inspect its read-only Cypher query, paste it into Colab, then paste the grounded answer back.

Alternatively, `cypher/full_create_export.cypher` reconstructs the entire graph on an empty database without the ontology loader. Do not combine the two setup routes. The export was reconstructed from the project design, not directly dumped from Aura.

## Results
21 domain entities, 39 original relationships; final graph: 29 nodes, 83 relationships including 12 inferred edges. Six manual tests are preserved in `tests/test_results.json`. The notebook has been sanitized and its outputs cleared. Evidence screenshots are provided in `evidence/`.

## Limitations
Selected moons only; four ontology classes rather than the requested 2–3 to preserve a shared superclass. Manual LLM workflow; read routing is not a security boundary. The reconstructed scripts have not been executed against a fresh Aura instance. The original five-page source corpus was not preserved; retrospective references are listed in `data/source_references.md`. All eight approximate diameters have now been corroborated retrospectively (six exact matches and two rounding differences of 2–4 km); original provenance remains unknown. See the comparison in `data/source_references.md`.

## Deliverables
- [Report (PDF)](report/report.pdf)
- [Presentation (PowerPoint)](presentation/presentation.pptx)
- [Colab notebook](notebooks/SolarSystem_KnowledgeGraph.ipynb)
- [Ontology (Turtle)](ontology/solar_system.ttl)
- [Test results](tests/test_results.json)
- [Source references](data/source_references.md)
- [Full Cypher reconstruction](cypher/full_create_export.cypher)

