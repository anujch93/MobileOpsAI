#  Module Structure
---

# App

Application entry point and root tab container.
# Navigation 

Defines application tab identifiers and navigation-related configuration.

# Features

1. **Dashboard**: Application overview.
2. **Assistant**: AI-powered investigation interface.
3. **APIDebugger**: REST API debugging.
4. **Incidents**: Incident management.


# M1 implementation

The initial application uses a single Xcode application target, grouped by feature. Independent Swift Packages will be introduced as architectural boundaries are established.

Each tab currently owns its own NavigationStack.
