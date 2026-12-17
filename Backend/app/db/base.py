# Define the common SQLAlchemy base class used by all database models.

from sqlalchemy.orm import DeclarativeBase

# SQLAlchemy uses this base class to maintain metadata about database tables and their columns.
class Base(DeclarativeBase):
    pass