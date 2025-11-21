from flask import Flask
from flask_cors import CORS
from app.routes.user_routes import user_bp

def create_app():
    app = Flask(__name__)
    CORS(app)

    # register routes
    app.register_blueprint(user_bp, url_prefix="/api/users")

    return app
