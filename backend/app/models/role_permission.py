from datetime import datetime

from sqlalchemy import BigInteger, DateTime, SmallInteger, String
from sqlalchemy.orm import Mapped, mapped_column

from app.db.database import Base


class RolePermission(Base):
    __tablename__ = "TBL_ROLE_PERMISSION"

    role_permission_id: Mapped[int] = mapped_column("N_ROLE_PERMISSION_ID", BigInteger, primary_key=True)
    role_id: Mapped[int] = mapped_column("N_ROLE_ID", BigInteger, nullable=False)
    permission_id: Mapped[int] = mapped_column("N_PERMISSION_ID", BigInteger, nullable=False)
    is_allowed: Mapped[int] = mapped_column("N_IS_ALLOWED", SmallInteger, nullable=False)
    created_date: Mapped[datetime] = mapped_column("D_CREATED_DATE", DateTime(timezone=True))
    created_by: Mapped[str] = mapped_column("S_CREATED_BY", String)
