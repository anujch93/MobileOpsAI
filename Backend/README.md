# MobileOps AI – Backend

The backend services for **MobileOps AI**, an intelligent incident management and API debugging application.

Built using Python and FastAPI, this backend provides REST APIs and will serve as the foundation for database persistence, LLM integration, MCP tools, and agentic AI capabilities.

## Tech Stack

- **Language:** Python 3.11+
- **API Framework:** FastAPI
- **ASGI Server:** Uvicorn
- **Database:** SQLite (planned)
- **ORM:** SQLAlchemy (planned)
- **Testing:** Pytest (planned)

## Project Setup

### 1. Prerequisites

Install Python 3.11 or newer.

Verify the installation:

```bash
python3 --version
```

### 2. Navigate to the Backend directory

```bash
cd Backend
```

### 3. Create a virtual environment

```bash
python3 -m venv .venv
```

### 4. Activate the virtual environment

For macOS:

```bash
source .venv/bin/activate
```

To deactivate:

```bash
deactivate
```

### 5. Install dependencies

```bash
pip install -r requirements.txt
```

## Running the Application

From the `Backend` directory, execute:

```bash
uvicorn app.main:app --reload
```

### Understanding the command

| Command | Description |
|---|---|
| `uvicorn` | Starts the ASGI server |
| `app.main` | Python module path (`app/main.py`) |
| `:app` | FastAPI application instance |
| `--reload` | Automatically reloads the server when source files change |

The backend runs locally at:

```text
http://127.0.0.1:8000
```

## API Endpoints

### Root Endpoint

- **Method:** GET
- **URL:** `http://127.0.0.1:8000/`

Returns a welcome message and application status.

### Health Check

- **Method:** GET
- **URL:** `http://127.0.0.1:8000/health`

Returns the backend service health status.

## API Documentation

FastAPI automatically generates interactive API documentation.

**Swagger UI:**

```text
http://127.0.0.1:8000/docs
```

**ReDoc:**

```text
http://127.0.0.1:8000/redoc
```

Use Swagger UI to explore endpoints and execute API requests directly from the browser.

## Development Guidelines

- Keep dependencies isolated using `.venv`.
- Add new Python dependencies to `requirements.txt`.
- Separate API endpoints, business logic, database access, and schemas.
- Write automated tests using Pytest.
- Never commit virtual environments, local databases, or secret credentials.

## Current Implementation Status

- [x] FastAPI application setup
- [x] Root endpoint
- [x] Health-check endpoint
- [x] Swagger API documentation
- [x] SQLite database integration
- [ ] Incident management APIs
- [ ] Automated backend tests
- [ ] LLM integration
- [ ] MCP integration
- [ ] Agentic AI workflows

## Future Enhancements

The backend will progressively support incident management, AI-powered API analysis, MCP-based tool integrations, and agentic incident investigation.
