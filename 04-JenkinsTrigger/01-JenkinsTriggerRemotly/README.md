# Trigger Builds Remotely

Triggers a Jenkins job from an external script, URL, or API call using an authentication token.

## How It Works
- Enable **Trigger builds remotely** in the job configuration and set an authentication token.
- Call the Jenkins job endpoint:
  `http://<JENKINS_URL>/job/<JOB_NAME>/build?token=<TOKEN>`
- Useful for integrating Jenkins with external scripts, deployment tools, or custom webhooks.
