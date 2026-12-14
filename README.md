# Solar System — Knowledge Graph and GraphRAG

INF 528 — Assignment 4. Neo4j Aura, RDFLib, rdflib-neo4j and Google Colab.

## Reproduce
1. Use a fresh Neo4j database. Run `cypher/01_create_lpg.cypher`.
2. Open the notebook in Colab and execute its first five cells to generate and import the ontology. Enter your own connection details.
3. Run `02_link_instances.cypher`, then `03_validate_ontology.cypher` (expected 39 checked, zero violations).
4. Run `04_inference.cypher` and validate again (expected 51 checked, zero violations).
5. Continue the notebook from the schema cell. Copy each generated prompt to an LLM, inspect its read-only Cypher query, paste it into Colab, then paste the grounded answer back.

Alternatively, `cypher/full_create_export.cypher` reconstructs the entire graph on an empty database without the ontology loader. Do not combine the two setup routes. The export was reconstructed from the project design, not directly dumped from Aura.

## Results
21 domain entities, 39 original relationships; final graph: 29 nodes, 83 relationships including 12 inferred edges. Six manual tests are preserved in `tests/test_results.json`. The notebook has been sanitized and its outputs cleared. Evidence screenshots are cropped to remove account information.

## Limitations
Selected moons only; four ontology classes rather than the requested 2–3 to preserve a shared superclass. Manual LLM workflow; read routing is not a security boundary. The reconstructed scripts have not been executed against a fresh Aura instance. Source text selection, report and presentation remain to be finalized.
