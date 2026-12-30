# Jenkins Workspace

Explains how Jenkins allocates and manages working directories on the controller or agent where source code is checked out and builds execute.

## Key Concepts
- Each job gets a dedicated workspace directory during execution.
- Build artifacts, cloned repositories, and temporary files live in the workspace.
- Workspaces can use the default location or a custom directory path, and can be cleaned before/after builds.
