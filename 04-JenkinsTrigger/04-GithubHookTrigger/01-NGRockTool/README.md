# ngrok Tool for Local Jenkins Webhooks

Exposes a locally running Jenkins instance to the public internet so GitHub webhooks can reach it.

## Setup
- Sign in / get your authtoken from: https://dashboard.ngrok.com/
- Start a tunnel to Jenkins' local port (`8080`):
  ```bash
  ngrok http 8080
  ```
- Copy the generated public `https://...` forwarding URL and set the GitHub webhook Payload URL to `<NGROK_URL>/github-webhook/`.
