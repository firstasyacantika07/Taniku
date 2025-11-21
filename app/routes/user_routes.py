from flask import Blueprint, request, jsonify
from app.models.user_model import UserModel
import hashlib

user_bp = Blueprint('user_bp', __name__)


# ------------------------------
# REGISTER
# ------------------------------
@user_bp.route('/register', methods=['POST'])
def register():
    data = request.get_json()

    username = data.get("username")
    email    = data.get("email")
    password = data.get("password")
    telp     = data.get("telp")
    
    if not username or not email or not password or not telp:
        return jsonify({"status": "error", "message": "Semua field wajib diisi"})

    # cek apakah email sudah dipakai
    existing = UserModel.find_by_email(email)
    if existing:
        return jsonify({"message": "Email sudah terdaftar"}), 409

    # buat user
    user_id = UserModel.create_user(username, email, password, telp)

    return jsonify({
        "message": "Register berhasil",
        "user_id": user_id
    }), 201



# ------------------------------
# LOGIN
# ------------------------------
@user_bp.route('/login', methods=['POST'])
def login():
    data = request.get_json()

    email = data.get("email")
    password = data.get("password")

    if not email or not password:
        return jsonify({"message": "Email dan Password wajib diisi"}), 400

    user = UserModel.find_by_email(email)
    if not user:
        return jsonify({"message": "Email tidak ditemukan"}), 404

    hashed = hashlib.sha256(password.encode()).hexdigest()
    if hashed != user["password_hash"]:
        return jsonify({"message": "Password salah"}), 401

    return jsonify({
        "message": "Login berhasil",
        "user": {
            "id": user["id"],
            "username": user["username"],
            "email": user["email"],
            "telp": user["telp"],
            "role": user["role"]
        }
    }), 200