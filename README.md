# HHF Go — foundation pilot

Rootless Go 1.27.5 Alpine toolchain and pinned Git for compiling static applications. The compiler defaults to CGO_ENABLED=0 and GOTOOLCHAIN=local. No external 11notes helper or mutable edge repository is required.

## Local build and test

```sh
docker build -t hhf-factory-pilot/go:phase1 .
bash tests/smoke.sh hhf-factory-pilot/go:phase1
```

A consumer can extend this image using its own explicitly pinned build dependencies. Root is required only during image construction as appropriate, never the default user. The smoke test builds and executes a small Go program offline with only temporary writable storage, checks Git/Go versions and the expected identity. This pilot covers amd64/arm64 build definitions; runtime validation for each architecture is an independent release gate.

The original tooling layer's default Go + Git functionality is retained. The unlicensed auxiliary helper dependency and mutable edge/upgrade recipe are omitted deliberately; they are not claimed to have been reimplemented. SBOM, package/license review, security scanning and multiarch runtime verification remain production release gates. No image publication is part of this pilot.
