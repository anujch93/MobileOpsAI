#  Architecture overview and initial design
---


MobileOps AI will follow Modular Clean Architecture with MVVM and Coordinator-based navigation.
# iOS Architecture
---
# Layers

### Presentation Layer: 
> Responsible for UI state, user interaction and presentation logic.

- SwiftUI Views
-  ViewModels
-  Navigation/Coordinators

### Domain Layer: 
> Responsible for feature business rules and contracts independent of UI and infrastructure.

- Business entities/Models
- Use cases
- Repository protocols
- Business rules

### Data Layer: 
> Responsible for retrieving, transforming and persisting feature data.

- Repository implementations
- Remote data sources
- Local data sources
- DTOs and data mappers

--
# Architecture Principles
---

- Separation of concerns.
- Dependency inversion.
- Protocol-oriented programming.
- Feature-based modularity.
- Dependency injection.
- Testability and extensibility.
- Minimal coupling between features.

# Planned Architectural Evolution
---

- Coordinator-based navigation.
- Dependency injection and application composition.
- Domain and Data layers for feature implementations.
- Networking and persistence infrastructure.
- LLM integration.
- MCP client and tools.
- Agent orchestration.

# Navigation Architecture 
---

The application uses a lightweight Coordinator pattern built on SwiftUI NavigationStack.

```
### AppCoordinator
- Owns selected tab state.
- Creates and provides tab-specific coordinators.

### TabCoordinator
- Maintains an independent NavigationPath per tab.
- Supports push and pop-to-root operations.

### AppRoute
- Defines strongly typed navigation destinations.

### Navigation Flow
MobileOpsAIApp → AppContainer → AppCoordinator → TabCoordinator → NavigationStack

## Dependency Injection
- AppContainer acts as the application composition root.

- It creates the AppCoordinator and exposes it through the SwiftUI
environment.

- Future networking clients, repositories and services will be
created and connected through this container.
```


# Networking Architecture
---

The application uses a protocol-based networking architecture built on URLSession and Swift Concurrency.

### Components

- **APIConfiguration**: Defines base URL and timeout configuration.
- **HTTPMethod**: Defines supported HTTP methods.
- **APIRequest**: Represents a typed API request.
- **HTTPClient**: Defines the HTTP transport abstraction.
- **URLSessionHTTPClient**: Executes HTTP requests and validates responses.
- **APIClient**: Constructs requests and decodes JSON responses.
- **APIError**: Provides centralized networking error handling.

### Dependency Flow

`Feature → APIClient → HTTPClient → URLSessionHTTPClient → Remote API`

### Dependency Injection

`AppContainer creates and provides the APIClient with its configuration and HTTPClient implementation.`


### Testing

`The HTTPClient protocol allows mock implementations to be injected during unit testing.`
`External network calls are not required for the APIClient decoding unit tests.`
