from fastapi import FastAPI, HTTPException
from sqlalchemy import text
from sqlalchemy.exc import SQLAlchemyError

from app.core.config import settings
from app.db.database import engine
from app.routers.auth import router as auth_router
from app.routers.user import router as user_router


app = FastAPI(
    title=settings.APP_NAME,
    description="Backend API for Manufacturing and Company Management",
    version="1.0.0",
)


app.include_router(user_router)
app.include_router(auth_router)


@app.get("/")
def root():
    return {
        "status": "success",
        "message": "OPSNOVA Manufacturing ERP API is running",
    }


@app.get("/health")
def health_check():
    return {"status": "healthy"}


@app.get("/health/database")
def database_health_check():
    try:
        with engine.connect() as connection:
            connection.execute(text("SELECT 1"))

        return {
            "status": "success",
            "database": settings.DB_NAME,
            "message": "PostgreSQL connection successful",
        }

    except SQLAlchemyError:
        raise HTTPException(
            status_code=503,
            detail="Database connection failed. Check backend configuration.",
        )
