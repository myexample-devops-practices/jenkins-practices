# Multibranch Pipeline

Automatically creates and manages a Jenkins Pipeline job for each branch or pull request in a Git repository that contains a `Jenkinsfile`.

## Key Features
- Scans a repository (GitHub/GitLab/Bitbucket) and creates sub-jobs per branch.
- Automatically runs builds when new branches are created or updated, and cleans up deleted branches.
- Enables branch-specific CI/CD logic (e.g., deploy `main` to prod, `dev` to staging).
