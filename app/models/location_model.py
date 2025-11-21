import json
import os

# folder location_model.py -> app/models/
# mundur 2 level ke folder Backend
BASE_DIR = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DATA_FILE = os.path.join(BASE_DIR, "data", "locations.json")

with open(DATA_FILE, "r", encoding="utf-8") as f:
    locations = json.load(f)

def get_location(provinsi, kota, desa):
    loc = next(
        (l for l in locations if l["provinsi"]==provinsi and l["kota"]==kota and l["desa"]==desa),
        None
    )
    return loc
