# Verify that all five repository methods work with the actual SQLite database.

from app.db.session import SessionLocal
from app.repositories.incident_repository import IncidentRepository
from app.schemas.incident import IncidentCreate, IncidentUpdate


db = SessionLocal()

try:
    # 1. CREATE
    incident = IncidentRepository.create(
        db,
        IncidentCreate(
            title="Repository CRUD Test",
            description="Testing incident repository operations",
            severity="high"
        )
    )

    print("\n1. CREATE:", incident.id, incident.title)

    incident_id = incident.id

    # 2. GET BY ID
    fetched = IncidentRepository.get_by_id(db, incident_id)

    print("\n2. GET BY ID:", fetched.title if fetched else None)

    # 3. GET ALL
    incidents = IncidentRepository.get_all(db)

    print("\n3. GET ALL:", len(incidents), "incidents found")

    # 4. UPDATE
    updated = IncidentRepository.update(
        db,
        incident,
        IncidentUpdate(
            status="in_progress",
            severity="critical"
        )
    )

    print(
        "\n4. UPDATE:",
        updated.status,
        updated.severity
    )

    # 5. DELETE
    IncidentRepository.delete(db, updated)

    deleted = IncidentRepository.get_by_id(db, incident_id)

    print("\n5. DELETE:", deleted is None)

finally:
    db.close()
