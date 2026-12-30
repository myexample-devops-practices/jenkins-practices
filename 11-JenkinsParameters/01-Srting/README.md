# Jenkins Parameters — String Parameter

Accepts a single-line text value from the user when triggering **Build with Parameters**.

## Common Uses
- Passing a Git branch/tag name, version number, or environment name at build time.
- Referenced inside build steps as `$PARAM_NAME` (Linux) / `%PARAM_NAME%` (Windows) or `params.PARAM_NAME` in Pipelines.
