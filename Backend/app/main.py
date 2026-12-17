from fastapi import FastAPI

# Create the application
app = FastAPI(
    title="MobileOps AI Backend",
    description="Backend services for MobileOps AI",
    version="1.0.0"
)

# Define the root endpoint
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