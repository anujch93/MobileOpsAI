# When an iOS app sends a request to create an incident, the backend needs to validate the incoming JSON before saving it to SQLite.
"""
{
  "title": "Login API failure",
  "description": "Users are unable to log in to the application.",
  "severity": "high",
  "status": "open"
}
"""
from datetime import datetime
from typing import Literal

from pydantic import BaseModel, ConfigDict, Field, model_validator

"""
Schema for creating a new incident
"""
class IncidentCreate(BaseModel):
    title: str = Field(
        min_length=3,
        max_length=200,
        description="Short title describing the incident"
    )

    description: str = Field(
        min_length=5,
        description="Detailed description of the incident"
    )

    severity: Literal[
        "low",
        "medium",
        "high",
        "critical"
    ] = "medium"

    status: Literal[
        "open",
        "in_progress",
        "resolved",
        "closed"
    ] = "open"


"""
Schema for partially updating an existing incident.
All fields are optional.
"""
class IncidentUpdate(BaseModel):
    title: str | None = Field(
        default=None,
        min_length=3,
        max_length=200
    )

    description: str | None = Field(
        default=None,
        min_length=5
    )

    severity: Literal[
        "low",
        "medium",
        "high",
        "critical"
    ] | None = None

    status: Literal[
        "open",
        "in_progress",
        "resolved",
        "closed"
    ] | None = None

    @model_validator(mode="after")
    def validate_at_least_one_field(self):
        if not self.model_fields_set:
            raise ValueError(
                "At least one field must be provided for an update"
            )

        return self


from datetime import datetime

"""
Schema for returning incident data to API clients.
"""
class IncidentResponse(BaseModel):
    id: int
    title: str
    description: str
    severity: str
    status: str
    created_at: datetime
    updated_at: datetime

    model_config = ConfigDict(from_attributes=True)
