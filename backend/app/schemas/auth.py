from pydantic import BaseModel, Field, ConfigDict


class LoginRequest(BaseModel):
    identifier: str = Field(min_length=1, max_length=255)
    password: str = Field(min_length=1, max_length=128)


class UserLoginResponse(BaseModel):
    user_id: int
    user_code: str
    user_name: str
    email: str
    roles: list[str]


class LoginResponse(BaseModel):
    access_token: str
    token_type: str = "bearer"
    user: UserLoginResponse
