# Jenkins Parameters — Password Parameter

Accepts a sensitive string value masked (`****`) in the Jenkins UI and console build logs.

## Common Uses
- Passing temporary tokens, passwords, or secrets at build time without exposing them in plain text.
- Note: For reusable secrets, prefer Jenkins **Credentials** over Password Parameters.
