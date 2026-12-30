# Jenkins Credentials — Username with Password

Stores a username and password pair securely in Jenkins' Credentials Store.

## Common Uses
- Authenticating to Git repositories, Docker registries, Nexus/Artifactory, or deployment targets.
- Referenced in Freestyle jobs or Pipelines via `withCredentials([usernamePassword(...)])` or `credentials('id')`.
