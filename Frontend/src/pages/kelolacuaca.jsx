import React, { useEffect, useState } from "react";
import AdminSidebar from "./adminsidebar";
import "./css/admindashboard.css"; 
import "./css/kelolacuaca.css"; 

function KelolaCuaca() {
  const [weatherData, setWeatherData] = useState({});
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  const fetchForecast = async () => {
    setLoading(true);
    setError(null);
    try {
      const res = await fetch("http://localhost:5000/api/weather/weather-auto");
      if (!res.ok) throw new Error(`Error ${res.status}`);
      const data = await res.json();
      setWeatherData(data);
    } catch (err) {
      setError(err.message);
    }
    setLoading(false);
  };

  useEffect(() => {
    fetchForecast();
  }, []);

  return (
    <div className="admin-layout">
      <AdminSidebar activePath="/kelolacuaca" />

      <main className="admin-content">
        <div className="kelola-cuaca-container">
          <header className="kelola-cuaca-header">
            <div className="title-section">
              <h1>Monitoring Cuaca Wilayah</h1>
              <p>Data otomatis 5 hari ke depan berdasarkan API satelit.</p>
            </div>
            <button 
              className={`btn-sync ${loading ? 'syncing' : ''}`} 
              onClick={fetchForecast} 
              disabled={loading}
            >
              {loading ? "Sinkronisasi..." : "🔄 Refresh Data"}
            </button>
          </header>

          {error && <div className="error-banner">Gagal memuat data: {error}</div>}

          <div className="table-responsive-wrapper">
            <table className="weather-table-premium">
              <thead>
                <tr>
                  <th>Wilayah</th>
                  <th>Status</th>
                  <th>Prakiraan 5 Hari (Suhu & Kondisi)</th>
                </tr>
              </thead>
              <tbody>
                {Object.entries(weatherData).map(([wilayah, item]) => (
                  <tr key={wilayah}>
                    <td className="col-wilayah">
                      <strong>{wilayah}</strong>
                    </td>
                    <td>
                      <span className={`status-badge ${item.success ? 'on' : 'off'}`}>
                        {item.success ? 'Aktif' : 'Gagal'}
                      </span>
                    </td>
                    <td className="col-forecast">
                      {item.success ? (
                        <div className="forecast-mini-list">
                          {item.forecast.map((f, i) => (
                            <div className="forecast-mini-item" key={i}>
                              <span className="mini-date">{f.date.split(',')[0]}</span>
                              <img 
                                src={`https://openweathermap.org/img/wn/${f.icon}.png`} 
                                alt="icon" 
                              />
                              <span className="mini-temp">{f.temp}°</span>
                            </div>
                          ))}
                        </div>
                      ) : (
                        <span className="text-muted">Data tidak tersedia</span>
                      )}
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </div>
      </main>
    </div>
  );
}

export default KelolaCuaca;