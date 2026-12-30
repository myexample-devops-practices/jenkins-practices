# Jenkins Throttle Builds

Limits how many builds of a job (or group of jobs) can run concurrently or within a given time period.

## Key Features
- Prevents resource exhaustion on Jenkins controller/agents.
- Configured using **Throttle concurrent builds** (per node or globally) or **Execute concurrent builds if necessary** / `disableConcurrentBuilds()` in Pipelines.
