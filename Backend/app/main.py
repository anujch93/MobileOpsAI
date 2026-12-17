from contextlib import asynccontextmanager

from fastapi import FastAPI

from app.core.config import settings
from app.db.session import init_db

"""
FastAPI's lifespan mechanism manages application startup and shutdown.
"""
@asynccontextmanager
async def lifespan(app: FastAPI):
    # Applicaton startup
    init_db()
    yield

    # Application shutdown
    # Add resource cleanup here when needed.


# Create the application
app = FastAPI(
    title=settings.APP_NAME,
    description="Backend services for MobileOps AI",
    version=settings.APP_VERSION,
    lifespan=lifespan
)

# Define the root endpoint
# @app.get() defines an HTTP GET endpoint.
# / is the endpoint path.
@app.get("/")
async def root():
    return {
        "message": "Welcome to MobileOps AI Backend",
        "status": "running"
    }

# This endpoint helps us verify whether the backend service is running.
@app.get("/health")
async def health_check():
    return {
        "status": "healthy",
        "service": "mobileops-ai-backend"
    }