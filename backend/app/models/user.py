from datetime import datetime

from sqlalchemy import BigInteger, DateTime, SmallInteger, String, Text
from sqlalchemy.orm import Mapped, mapped_column

from app.db.database import Base


class User(Base):
    __tablename__ = "TBL_USER_MASTER"

    user_id: Mapped[int] = mapped_column(
        "N_USER_ID", BigInteger, primary_key=True
    )

    user_code: Mapped[str] = mapped_column(
        "S_USER_CODE", String, nullable=False
    )

    user_name: Mapped[str] = mapped_column(
        "S_USER_NAME", String, nullable=False
    )

    email: Mapped[str] = mapped_column(
        "S_EMAIL", String, nullable=False
    )

    mobile: Mapped[str | None] = mapped_column(
        "S_MOBILE", String, nullable=True
    )

    password_hash: Mapped[str] = mapped_column(
        "S_PASSWORD_HASH", Text, nullable=False
    )

    department_id: Mapped[int | None] = mapped_column(
        "N_DEPARTMENT_ID", BigInteger, nullable=True
    )

    designation_id: Mapped[int | None] = mapped_column(
        "N_DESIGNATION_ID", BigInteger, nullable=True
    )

    is_active: Mapped[int] = mapped_column(
        "N_IS_ACTIVE", SmallInteger, nullable=False
    )

    last_login: Mapped[datetime | None] = mapped_column(
        "D_LAST_LOGIN", DateTime(timezone=True), nullable=True
    )

    delete_flag: Mapped[int] = mapped_column(
        "N_DELETE_FLAG", SmallInteger, nullable=False
    )
