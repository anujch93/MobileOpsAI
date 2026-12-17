# The repository will provide five database operations:
"""
Method -> Responsibility
create() ->	Insert a new incident
get_by_id() ->	Fetch one incident
get_all() -> Fetch incidents with pagination
update() -> Update supplied fields
delete() -> Delete an incident
"""
from sqlalchemy import select
from sqlalchemy.orm import Session

from app.models.incident import Incident
from app.schemas.incident import IncidentCreate, IncidentUpdate


"""
Handles database operations for incidents.
"""
class IncidentRepository:
    @staticmethod
    def create(
        db: Session,
        incident_data: IncidentCreate
    ) -> Incident:
        """
        Creates and returns a new incident.
        """

        incident = Incident(
            **incident_data.model_dump()
        )

        db.add(incident)
        db.commit()
        db.refresh(incident)

        return incident

    @staticmethod
    def get_by_id(
        db: Session,
        incident_id: int
    ) -> Incident | None:
        """
        Retrieves an incident using its ID.
        """

        return db.get(Incident, incident_id)

    @staticmethod
    def get_all(
        db: Session,
        skip: int = 0,
        limit: int = 100
    ) -> list[Incident]:
        """
        Retrieves incidents with pagination.
        """

        statement = (
            select(Incident)
            .order_by(Incident.created_at.desc())
            .offset(skip)
            .limit(limit)
        )

        return list(db.scalars(statement).all())

    @staticmethod
    def update(
        db: Session,
        incident: Incident,
        update_data: IncidentUpdate
    ) -> Incident:
        """
        Updates only the fields supplied by the client.
        """

        updated_fields = update_data.model_dump(
            exclude_unset=True,
            exclude_none=True
        )

        for field, value in updated_fields.items():
            setattr(incident, field, value)

        db.commit()
        db.refresh(incident)

        return incident

    @staticmethod
    def delete(
        db: Session,
        incident: Incident
    ) -> None:
        """
        Deletes an existing incident.
        """

        db.delete(incident)
        db.commit()
