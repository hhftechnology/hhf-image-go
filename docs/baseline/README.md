# Upstream reference snapshot — non-executable

Source: 11notes/docker-go commit `679927a883bfdbfc8bcb052b271875d3ab832c56`, under the MIT license in ../../LICENSE. These exact workflow YAML, Dockerfiles and metadata are preserved as inert text for reference; SHA256SUMS authenticates byte preservation. They may contain unavailable external helper calls, mutable edge repository upgrades and registry writes. None is active in HHF.

Phase 1 keeps the upstream official Go Alpine compiler and Git functionality, pins their inputs and runs rootless. The external util binary bundle and mutable edge repos are not included. Instead of claiming a replacement for every eleven subcommand, the active recipe installs only its required toolchain and dependencies, and a new targeted smoke test checks offline operation.
