from datetime import datetime, timezone

from sqlalchemy import func, or_
from sqlalchemy.orm import Session

from app.core.security import create_access_token, verify_password
from app.models import User, Role, UserRoleMapping
from app.schemas.auth import LoginRequest


def authenticate_user(db: Session, login_data: LoginRequest):

    identifier = login_data.identifier.strip()

    user = (
        db.query(User)
        .filter(
            or_(
                User.user_code == identifier,
                func.lower(User.email) == identifier.lower(),
            ),
            User.is_active == 1,
            User.delete_flag == 0,
        )
        .first()
    )

    if not user:
        return None

    if not verify_password(login_data.password, user.password_hash):
        return None

    roles = (
        db.query(Role.role_code)
        .join(
            UserRoleMapping,
            UserRoleMapping.role_id == Role.role_id,
        )
        .filter(
            UserRoleMapping.user_id == user.user_id,
            Role.is_active == 1,
            Role.delete_flag == 0,
        )
        .all()
    )

    role_codes = [role[0] for role in roles]

    user.last_login = datetime.now(timezone.utc)
    db.commit()

    access_token = create_access_token(user.user_id)

    return {
        "access_token": access_token,
        "token_type": "bearer",
        "user": {
            "user_id": user.user_id,
            "user_code": user.user_code,
            "user_name": user.user_name,
            "email": user.email,
            "roles": role_codes,
        },
    }
