# Centralize backend configuration, including the SQLite database location.
from pathlib import Path
from pydantic_settings import BaseSettings, SettingsConfigDict

# Backend directory
BACKEND_DIR = Path(__file__).resolve().parents[2]

class Settings(BaseSettings):
    APP_NAME: str = "MobileOps AI Backend"
    APP_VERSION: str = "1.0.0"

    # Store the SQLite database indise Backend/
    DATABASE_URL: str = f"sqlite:///{BACKEND_DIR / 'mobileops.db'}"

    model_config = SettingsConfigDict(
        env_file='.env',
        env_file_encoding='utf-8',
        extra='ignore'
    )

settings = Settings()