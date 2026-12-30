# Jenkins Upstream & Downstream Jobs

Chains multiple Jenkins jobs together so one job's completion triggers the next.

## Key Concepts
- **Upstream job**: the job that runs first and triggers another job (via **Post-build Actions → Build other projects**).
- **Downstream job**: the job triggered after an upstream job (via **Build Triggers → Build after other projects are built**).
- Useful for separating build, test, and deployment stages across independent jobs.
