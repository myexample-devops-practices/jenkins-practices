# Jenkins Credentials — Secret Text

Stores a single sensitive string (such as an API key, webhook secret, Slack token, or cloud access token) encrypted in Jenkins.

## Common Uses
- Masks secret values automatically in console build logs.
- Bound to an environment variable in Pipelines via `withCredentials([string(credentialsId: '...', variable: 'MY_TOKEN')])`.
