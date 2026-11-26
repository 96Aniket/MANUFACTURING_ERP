from fastapi import APIRouter, Depends

from app.core.dependencies import get_current_user
from app.models import User


router = APIRouter(
    prefix="/api/v1/users",
    tags=["Users"],
)


@router.get("/me")
def get_my_profile(
    current_user: User = Depends(get_current_user),
):
    return {
        "user_id": current_user.user_id,
        "user_code": current_user.user_code,
        "user_name": current_user.user_name,
        "email": current_user.email,
    }
