# Build After Other Projects Are Built (Dependent Job)

Triggers a job automatically when an upstream job finishes.

## How It Works
- Enable **Build after other projects are built** in the downstream job's Build Triggers.
- Specify the upstream project name(s) and choose when to trigger:
  - Only if build is stable
  - Even if the build is unstable
  - Even if the build fails
