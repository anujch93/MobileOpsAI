#   High-Level System Architecture
---

iOS Application
                       |
                 SwiftUI Views
                       |
                    MVVM
                       |
                  Coordinators
                       |
                  Use Cases
                       |
                  Repositories
                       |
                       |
                 FastAPI Backend
                       |
             AI Orchestration Layer
                       |
          +------------+------------+
          |            |            |
      LLM Provider  MCP Client   Agent Manager
          |            |            |
       Ollama       MCP Servers   AI Agents
                       |            |
                +------+-----+------+
                |            |      |
             Incident      API   Knowledge
              Tools       Tools    Tools
                |            |      |
                +------------+------+
                             |
                    Investigation Results
                             |
                       iOS Application
