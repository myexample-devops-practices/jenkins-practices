# Jenkins Slaves (Agents / Nodes)

Connects external worker machines (agents/nodes) to the Jenkins controller to distribute and scale build workloads.

## Key Concepts
- The **Controller** schedules jobs and serves the UI; **Agents (formerly Slaves)** execute the actual build steps.
- Common connection methods: **SSH** (Linux agents) and **Inbound / WebSocket (JNLP)** (Windows/Linux agents).
- Use **Labels** on agents to route jobs to specific OS, hardware, or tool environments.
