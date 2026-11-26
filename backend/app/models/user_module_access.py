from datetime import datetime

from sqlalchemy import BigInteger, DateTime, SmallInteger, String
from sqlalchemy.orm import Mapped, mapped_column

from app.db.database import Base


class UserModuleAccess(Base):
    __tablename__ = "TBL_USER_MODULE_ACCESS"

    user_module_id: Mapped[int] = mapped_column("N_USER_MODULE_ID", BigInteger, primary_key=True)
    user_id: Mapped[int] = mapped_column("N_USER_ID", BigInteger, nullable=False)
    module_code: Mapped[str] = mapped_column("S_MODULE_CODE", String, nullable=False)
    is_allowed: Mapped[int] = mapped_column("N_IS_ALLOWED", SmallInteger, nullable=False)
    created_date: Mapped[datetime] = mapped_column("D_CREATED_DATE", DateTime(timezone=True))
    created_by: Mapped[str] = mapped_column("S_CREATED_BY", String)
