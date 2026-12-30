# Poll SCM

Periodically checks the configured source code repository for new commits and triggers a build only if changes are detected.

## How It Works
- Uses cron syntax (e.g., `H/5 * * * *` to check every 5 minutes).
- If no new commits exist since the last build, no build is triggered.
- Useful when webhooks cannot reach Jenkins, though webhooks are preferred for instant feedback and lower overhead.
