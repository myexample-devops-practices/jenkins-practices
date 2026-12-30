# Jenkins Job Timeout

Automatically aborts a build if it runs longer than a configured time limit, preventing hung builds from blocking executors.

## How It Works
- Enabled via **Abort the build if it's stuck** (Build Timeout plugin) in Freestyle jobs, or `options { timeout(time: 10, unit: 'MINUTES') }` in Pipelines.
- Supports strategies such as **Absolute**, **Elastic**, **Likely stuck**, or **No Activity**.
