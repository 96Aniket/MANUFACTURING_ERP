from datetime import datetime

from sqlalchemy import BigInteger, DateTime, String
from sqlalchemy.orm import Mapped, mapped_column

from app.db.database import Base


class UserRoleMapping(Base):
    __tablename__ = "TBL_USER_ROLE_MAPPING"

    user_role_id: Mapped[int] = mapped_column("N_USER_ROLE_ID", BigInteger, primary_key=True)
    user_id: Mapped[int] = mapped_column("N_USER_ID", BigInteger, nullable=False)
    role_id: Mapped[int] = mapped_column("N_ROLE_ID", BigInteger, nullable=False)
    created_date: Mapped[datetime] = mapped_column("D_CREATED_DATE", DateTime(timezone=True))
    created_by: Mapped[str] = mapped_column("S_CREATED_BY", String)
