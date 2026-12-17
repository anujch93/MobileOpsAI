# Purpose: 
# Establish the database engine, session factory, database dependency, and initialization logic.

from collections.abc import Generator

from sqlalchemy import create_engine
from sqlalchemy.orm import Session, sessionmaker

from app.core.config import settings
from app.db.base import Base

# SQLite database engine
"""
The engine manages the connection between Python and SQLite.
"""
engine = create_engine(
    settings.DATABASE_URL,
    connect_args={"check_same_thread": False}
)

# Database session factory
"""
We'll use it to:
- Insert incidents.
- Fetch incidents.
- Update incidents.
- Delete incidents.
"""
SessionLocal = sessionmaker(
    bind=engine,
    autocommit=False,
    autoflush=False
)

"""
This is a FastAPI dependency pattern.
When an API endpoint needs database access, FastAPI will provide a session and close it after the request finishes.
"""
def get_db() -> Generator[Session, None, None]:
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()

"""
Creates the registered database tables if they don't already exist.
It does not delete existing tables or data.
"""
def init_db() -> None:
    # Import models so SQLAlchemy registers their metadata.
    from app.models import incident  # noqa: F401
    Base.metadata.create_all(bind=engine)
