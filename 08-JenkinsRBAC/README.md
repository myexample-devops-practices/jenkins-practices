# Jenkins RBAC (Role-Based Access Control)

Controls fine-grained user and group permissions in Jenkins using the **Role-based Authorization Strategy** plugin.

## Key Concepts
- **Global Roles**: Control system-wide permissions (e.g., `admin`, `read-only` viewer).
- **Item Roles**: Restrict access to specific jobs/folders using regex patterns (e.g., `dev-.*`, `prod-.*`).
- **Agent Roles**: Control permissions on build agents/nodes.
- Assign roles to users or groups under **Manage Jenkins → Manage and Assign Roles**.
