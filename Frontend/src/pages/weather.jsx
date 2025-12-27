import React, { useState, useEffect } from "react";
import AdminSidebar from "./adminsidebar";
import "./css/admindashboard.css";
import "./css/weather.css";

function Weather() {
  const [provList, setProvList] = useState([]);
  const [kabList, setKabList] = useState([]);
  const [desaList, setDesaList] = useState([]);

  const [selectedProv, setSelectedProv] = useState("");
  const [selectedKab, setSelectedKab] = useState("");
  const [selectedDesa, setSelectedDesa] = useState("");

  const [forecast, setForecast] = useState([]);
  const [location, setLocation] = useState({});
  const [harvest, setHarvest] = useState({});
  const [locationsData, setLocationsData] = useState({});

  useEffect(() => {
    fetch("http://127.0.0.1:5000/api/locations")
      .then(res => res.json())
      .then(data => {
        setLocationsData(data);
        setProvList(Object.keys(data));
      });
  }, []);

  useEffect(() => {
    if (!selectedProv) return;
    setKabList(Object.keys(locationsData[selectedProv] || {}));
    setSelectedKab("");
    setDesaList([]);
    setSelectedDesa("");
  }, [selectedProv, locationsData]);

  useEffect(() => {
    if (!selectedKab) return;
    setDesaList(Object.keys(locationsData[selectedProv][selectedKab] || {}));
    setSelectedDesa("");
  }, [selectedKab, selectedProv, locationsData]);

  useEffect(() => {
    if (!selectedDesa) return;
    fetch(`http://127.0.0.1:5000/api/weather?provinsi=${encodeURIComponent(selectedProv)}
    &kota=${encodeURIComponent(selectedKab)}&desa=${encodeURIComponent(selectedDesa)}`)
      .then(res => res.json())
      .then(data => {
        if (data.status === "success") {
          setLocation(data.location);
          setForecast(data.forecast);
          setHarvest(data.harvest_prediction);
        } else {
          setForecast([]);
        }
      });
  }, [selectedProv, selectedKab, selectedDesa]);

  // Fungsi pembantu untuk ikon cuaca sederhana
  const getWeatherIcon = (main) => {
    const condition = main.toLowerCase();
    if (condition.includes('rain')) return '🌧️';
    if (condition.includes('cloud')) return '☁️';
    if (condition.includes('clear')) return '☀️';
    return '⛅';
  };

  return (
    <div className="admin-layout">
      <AdminSidebar activePath="/weather" />

      <main className="admin-content animate-fade-in">
        <div className="premium-container">
          <header className="page-header">
            <div className="header-text">
              <h1>🌤️ Cuaca & Prediksi Panen</h1>
              <p>Analisis meteorologi untuk optimalisasi hasil pertanian desa.</p>
            </div>
          </header>

          {/* Filter Area Modern */}
          <section className="weather-filter-card">
            <div className="filter-group">
              <label>Wilayah Kerja</label>
              <div className="select-wrapper-grid">
                <select value={selectedProv} onChange={e => setSelectedProv(e.target.value)}>
                  <option value="">Provinsi</option>
                  {provList.map(p => <option key={p} value={p}>{p}</option>)}
                </select>

                <select value={selectedKab} onChange={e => setSelectedKab(e.target.value)} disabled={!selectedProv}>
                  <option value="">Kabupaten</option>
                  {kabList.map(k => <option key={k} value={k}>{k}</option>)}
                </select>

                <select value={selectedDesa} onChange={e => setSelectedDesa(e.target.value)} disabled={!selectedKab}>
                  <option value="">Desa</option>
                  {desaList.map(d => <option key={d} value={d}>{d}</option>)}
                </select>
              </div>
            </div>
          </section>

          {forecast.length > 0 ? (
            <div className="weather-main-grid">
              {/* Kolom Kiri: Prakiraan */}
              <div className="forecast-section">
                <div className="section-title">
                  <h2>Prakiraan 7 Hari Ke depan</h2>
                  <div className="status-indicators">
                    <span className="dot aman">Aman</span>
                    <span className="dot waspada">Waspada</span>
                  </div>
                </div>
                
                <div className="weather-scroll-container">
                  {forecast.map((f, index) => (
                    <div key={index} className="weather-glass-card">
                      <span className="day-label">Hari {index + 1}</span>
                      <div className="weather-icon-big">{getWeatherIcon(f.weather[0].main)}</div>
                      <div className="temp-info">
                        <span className="temp-value">{Math.round(f.temp.day)}°C</span>
                        <span className="weather-desc">{f.weather[0].description}</span>
                      </div>
                    </div>
                  ))}
                </div>
              </div>

              {/* Kolom Kanan: Prediksi Panen */}
              <div className="harvest-section">
                <div className="harvest-card-premium">
                  <div className="harvest-header">
                    <h3>🌾 Estimasi Produksi</h3>
                    <span className="location-tag">{selectedDesa}</span>
                  </div>
                  <div className="harvest-stats">
                    <div className="stat-item">
                      <span className="stat-label">Padi</span>
                      <span className="stat-value">{harvest.padi}</span>
                    </div>
                    <div className="stat-item">
                      <span className="stat-label">Sayuran</span>
                      <span className="stat-value">{harvest.sayuran}</span>
                    </div>
                  </div>
                  <div className="harvest-footer">
                    <p>Berdasarkan data cuaca dan kelembaban tanah saat ini.</p>
                  </div>
                </div>
              </div>
            </div>
          ) : (
            <div className="empty-state-weather">
              <div className="empty-img">🌍</div>
              <h3>Pilih Lokasi</h3>
              <p>Silakan pilih provinsi, kabupaten, dan desa untuk melihat data cuaca.</p>
            </div>
          )}
        </div>
      </main>
    </div>
  );
}

export default Weather;