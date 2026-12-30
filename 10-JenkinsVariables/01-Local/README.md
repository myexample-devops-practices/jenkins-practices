# Jenkins Local Variables

Defines variables scoped to a specific job, stage, or build step rather than across all of Jenkins.

## Key Details
- In Freestyle jobs: set via shell/batch commands or **Inject environment variables**.
- In Declarative Pipelines: defined in an `environment { ... }` block at the `stage` or `pipeline` level.
- Built-in local/build variables include `$BUILD_NUMBER`, `$JOB_NAME`, and `$WORKSPACE`.
