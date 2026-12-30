# Build Periodically

Schedules a Jenkins job to run automatically at fixed intervals using cron syntax, regardless of SCM changes.

## Cron Format
`MINUTE HOUR DOM MONTH DOW`
- Example: `H/15 * * * *` (every 15 minutes)
- Example: `H 2 * * *` (once a day around 2:00 AM)
- Use `H` (hash) to spread load evenly across the schedule window.
