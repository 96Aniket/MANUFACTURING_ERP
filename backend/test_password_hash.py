from pwdlib import PasswordHash

password_hash = PasswordHash.recommended()

password = "DemoAdmin@123"

hashed_password = password_hash.hash(password)

print("Generated Hash:")
print(hashed_password)

print("Password Verification:")
print(password_hash.verify(password, hashed_password))