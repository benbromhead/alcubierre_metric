"""Vendored core of NousResearch/proof-finder (MIT, see LICENSE), pinned at upstream commit fed1efe.

Files are upstream copies with one local patch: lean_project._extract_qualified_theorems no longer drops
trailing primes from theorem names (`foo'` was registered as `foo`). Hermes-only modules (campaigns,
paper_pipeline, dashboard, desktop) are not vendored; ../server.py exposes the agent tools over MCP instead.
"""
