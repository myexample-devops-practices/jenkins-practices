# Jenkins Executors

Explains **Executors** — the worker slots on a Jenkins controller or agent node that run builds.

## Key Concepts
- The **Number of executors** determines how many builds a node can run simultaneously.
- Configured under **Manage Jenkins → Nodes → Configure**.
- Best practice: set executors to `0` on the built-in controller node in production and run builds on dedicated agent nodes.
