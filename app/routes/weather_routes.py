from flask import Blueprint, request, jsonify
import requests
from app.models.location_model import get_location
from app.config import OPENWEATHER_API_KEY

weather_bp = Blueprint("weather", __name__)

def get_weather(lat, lon):
    url = f"https://api.openweathermap.org/data/3.0/onecall?lat={lat}&lon={lon}&exclude=current,minutely,hourly,alerts&units=metric&appid={OPENWEATHER_API_KEY}"
    response = requests.get(url)
    return response.json()

def predict_harvest(forecast):
    padi_score = 0
    sayur_score = 0
    for day in forecast:
        temp = day["temp"]["day"]
        rain = day.get("rain", 0)
        if 25 <= temp <= 32 and rain >= 5:
            padi_score += 1
        if temp < 30 and rain >= 2:
            sayur_score += 1
    return {
        "padi": "baik" if padi_score >= 4 else "sedang",
        "sayuran": "baik" if sayur_score >= 4 else "sedang"
    }

@weather_bp.route("/weather", methods=["GET"])
def weather():
    provinsi = request.args.get("provinsi")
    kota = request.args.get("kota")
    desa = request.args.get("desa")

    loc = get_location(provinsi, kota, desa)
    if not loc:
        return jsonify({"status": "error", "message": "Lokasi tidak ditemukan"}), 404

    weather_data = get_weather(loc["lat"], loc["lon"])
    forecast_7days = weather_data.get("daily", [])[:7]

    harvest_prediction = predict_harvest(forecast_7days)

    return jsonify({
        "status": "success",
        "location": loc,
        "forecast": forecast_7days,
        "harvest_prediction": harvest_prediction
    })
