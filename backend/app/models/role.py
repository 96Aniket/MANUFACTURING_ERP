from datetime import datetime

from sqlalchemy import BigInteger, DateTime, SmallInteger, String, Text
from sqlalchemy.orm import Mapped, mapped_column

from app.db.database import Base


class Role(Base):
    __tablename__ = "TBL_ROLE_MASTER"

    role_id: Mapped[int] = mapped_column("N_ROLE_ID", BigInteger, primary_key=True)
    role_code: Mapped[str] = mapped_column("S_ROLE_CODE", String, nullable=False)
    role_name: Mapped[str] = mapped_column("S_ROLE_NAME", String, nullable=False)
    description: Mapped[str | None] = mapped_column("S_DESCRIPTION", Text)
    is_system_role: Mapped[int] = mapped_column("N_IS_SYSTEM_ROLE", SmallInteger)
    is_active: Mapped[int] = mapped_column("N_IS_ACTIVE", SmallInteger)
    delete_flag: Mapped[int] = mapped_column("N_DELETE_FLAG", SmallInteger)
    created_date: Mapped[datetime] = mapped_column("D_CREATED_DATE", DateTime(timezone=True))
    created_by: Mapped[str] = mapped_column("S_CREATED_BY", String)
    updated_date: Mapped[datetime | None] = mapped_column("D_UPDATED_DATE", DateTime(timezone=True))
    updated_by: Mapped[str | None] = mapped_column("S_UPDATED_BY", String)
