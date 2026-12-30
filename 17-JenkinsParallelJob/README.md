# Jenkins Parallel Jobs

Executes multiple jobs or pipeline stages concurrently instead of sequentially, reducing total build time.

## Key Features
- Running pipeline stages are displayed visually across parallel branches.
- In Declarative Pipelines, defined with the `parallel { ... }` block.
- Useful for running independent test suites, multi-platform builds, or multi-service deployments simultaneously.
