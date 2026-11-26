from datetime import datetime

from sqlalchemy import BigInteger, DateTime, SmallInteger, String, Text
from sqlalchemy.orm import Mapped, mapped_column

from app.db.database import Base


class Permission(Base):
    __tablename__ = "TBL_PERMISSION_MASTER"

    permission_id: Mapped[int] = mapped_column("N_PERMISSION_ID", BigInteger, primary_key=True)
    permission_code: Mapped[str] = mapped_column("S_PERMISSION_CODE", String)
    module_code: Mapped[str] = mapped_column("S_MODULE_CODE", String)
    permission_name: Mapped[str] = mapped_column("S_PERMISSION_NAME", String)
    action_code: Mapped[str] = mapped_column("S_ACTION_CODE", String)
    description: Mapped[str | None] = mapped_column("S_DESCRIPTION", Text)
    is_active: Mapped[int] = mapped_column("N_IS_ACTIVE", SmallInteger)
    delete_flag: Mapped[int] = mapped_column("N_DELETE_FLAG", SmallInteger)
    created_date: Mapped[datetime] = mapped_column("D_CREATED_DATE", DateTime(timezone=True))
    created_by: Mapped[str] = mapped_column("S_CREATED_BY", String)
