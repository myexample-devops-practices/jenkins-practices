# GitHub Hook Trigger for GITScm Polling

Automatically triggers a Jenkins build immediately when code is pushed to a GitHub repository.

## How It Works
- Configure a **Webhook** in your GitHub repository pointing to `http://<JENKINS_PUBLIC_URL>/github-webhook/` (content type `application/json`, `push` events).
- Enable **GitHub hook trigger for GITScm polling** in the Jenkins job configuration.
- Eliminates polling delay by having GitHub notify Jenkins on every push.
