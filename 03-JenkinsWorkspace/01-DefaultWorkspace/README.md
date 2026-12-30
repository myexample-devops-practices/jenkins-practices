# Default Jenkins Workspace

Demonstrates the default workspace path Jenkins assigns to jobs.

## Key Details
- On Linux, the default workspace is typically `/var/lib/jenkins/workspace/<JOB_NAME>`.
- On Windows, it is typically `C:\ProgramData\Jenkins\.jenkins\workspace\<JOB_NAME>`.
- Exposed inside builds via the `$WORKSPACE` (`%WORKSPACE%`) environment variable.
