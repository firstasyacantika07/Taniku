from flask import Flask
from app import create_app
from app.routes.weather_routes import weather_bp

# Buat instance Flask lewat factory function
app = create_app()

# Daftarkan blueprint
app.register_blueprint(weather_bp, url_prefix="/api")

if __name__ == "__main__":
    app.run(debug=True)
