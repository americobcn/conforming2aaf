---
type: "query"
date: "2026-11-26T19:37:42.775322+00:00"
question: "Why does the engine-app protocol connect Project Rules to the Timeline Model and Swift Engine Client communities?"
contributor: "graphify"
outcome: "useful"
source_nodes: ["Protocolo motor-app (CLI y eventos JSON por líneas)", "cli.py", "EngineEvent"]
---

# Q: Why does the engine-app protocol connect Project Rules to the Timeline Model and Swift Engine Client communities?

## Answer

Expanded from original query via vocab: [protocolo, motor, cli, eventos, json, engine, event, report]. SPECS.md §8 protocol node is implemented by cli.py (EXTRACTED) and EngineEvent (INFERRED 0.95, confirmed by reading the source). The graph has no direct engine<->app edges, so the shortest route between the two runs through this documented contract (2 hops; next route 6 hops). cli.py sits in the community labelled Timeline Model and EDL Reader; the bridge is cli.py, not the reader. Contract users without an edge to the node: ConformModel.baseArguments/convert (arguments), ClipStatus.swift and matcher.py (status values), engine/tests/test_cli.py (event shape). EngineClient.swift:53 drops events that fail to decode (try?), so schema drift is silent.

## Outcome

- Signal: useful

## Source Nodes

- Protocolo motor-app (CLI y eventos JSON por líneas)
- cli.py
- EngineEvent