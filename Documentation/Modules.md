#  Module Structure
---

# App
---

Application entry point and root tab container.
# Navigation 
---

Contains application navigation-related types and configuration.
# Core
---
Contains shared technical infrastructure and cross-cutting capabilities.

1. Networking: HTTP communication infrastructure.
2. Persistence: Data persistence infrastructure.
3. ErrorHandling: Shared error-handling abstractions.
4. Utilities: Technical utilities.
5. Extensions: Shared extensions.

# Shared
---

Contains reusable components and types shared across features.

1. Models: Shared models where appropriate.
2. UI: Reusable SwiftUI UI primitives.
3. Components: Reusable UI components.

# Features
---

1. **Dashboard**: Application overview.
2. **Assistant**: AI-powered investigation interface.
3. **APIDebugger**: REST API debugging.
4. **Incidents**: Incident management.


# M1 implementation
---

The initial application uses a single Xcode application target, grouped by feature. Independent Swift Packages will be introduced as architectural boundaries are established.

Each tab currently owns its own NavigationStack.

# M2 Implementation
---
1. Organized feature presentation files.
2. Introduced Core and Shared folder boundaries.
3. Created a reusable FeaturePlaceholderView.
4. Retained the existing four-tab application shell.
5. Each feature maintains its own NavigationStack.

# M4 Implementation
---

Objective: Build a reusable, testable HTTP networking layer using Swift 6 and Swift Concurrency.

Expected outcome: A configurable API client, request abstraction, HTTP error handling, dependency injection and unit tests.

# M5 Implementation
---

| **File** |  **Responsibility** |
| --- | --- |
| APIDebuggerRequest.swift |  Builds dynamic HTTP requests|
| APIDebuggerViewModel.swift |  Manages request execution and UI state|
| APIDebuggerView.swift |  Main debugger screen|
| RequestEditorView.swift | Request configuration UI |
|  ResponseViewerView.swift|  Response inspection UI|
| HTTPResponse.swift |  Structured HTTP response|

# M6 : Python FastAPI backend
--
We'll build the backend foundation that our iOS app will eventually use for incident management, LLM integration, MCP tools, and agent orchestration.

Step	-> Scope	-> What we'll implement
M6.1	-> Environment setup	-> Python, virtual environment, dependencies, FastAPI
M6.2	-> Database	-> SQLite, SQLAlchemy, Incident model
M6.3	-> Data layer	-> Pydantic schemas, Repository pattern
M6.4	-> Business/API layer	-> Incident service and CRUD endpoints
M6.5	-> Testing	-> Error handling, pytest, API tests
M6.6	-> Integration	-> Connect iOS, documentation, Git
