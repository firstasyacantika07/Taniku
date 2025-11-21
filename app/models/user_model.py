from app.config import get_db
import hashlib

class UserModel:

    @staticmethod
    def create_user(username, email, password, telp, role="User"):
        db = get_db()
        cursor = db.cursor()

        hashed = hashlib.sha256(password.encode()).hexdigest()

        sql = """
            INSERT INTO users (username, email, password_hash, telp, role)
            VALUES (%s, %s, %s, %s, %s)
        """
        cursor.execute(sql, (username, email, hashed, telp, role))
        db.commit()

        return cursor.lastrowid


    @staticmethod
    def find_by_email(email):
        db = get_db()
        cursor = db.cursor(dictionary=True)

        sql = "SELECT * FROM users WHERE email=%s"
        cursor.execute(sql, (email,))
        return cursor.fetchone()
