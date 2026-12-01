#   High-Level Design 
---

iOS application will communicate with python backend, which wil manage the AI orchestration, LLM integration and MCP tools.

This visual covers:
- HLD: iOS application, Python backend, LLM providers, MCP servers and data sources.
- iOS LLD: Presentation, Domain, Data and feature/shared modules.
- Agentic AI: Orchestrator, Incident Agent, API Agent, Knowledge Agent and result aggregation.
- MCP: MCP client, MCP servers and tool execution.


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
