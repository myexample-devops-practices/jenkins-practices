# Jenkins Credentials — API Tokens

Covers generating and using Jenkins User API Tokens (and external service API tokens) for automated authentication.

## Key Details
- Create a Jenkins user API token under **User Profile → Configure → API Token**.
- Used instead of passwords in `curl` requests, remote job triggers, and CI/CD integrations.
- Tokens can be revoked individually without changing the user's password.
