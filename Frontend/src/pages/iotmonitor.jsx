import React, { useState, useEffect } from "react";
import AdminSidebar from "./adminsidebar";
import "./css/admindashboard.css"; // Pastikan CSS utama diimpor
import "./css/iotmonitor.css";

function IotMonitor() {
  const [fields, setFields] = useState([
    { id: 1, owner: "Ahmad Budi", location: "Sawah Utara", temperature: 29.2, humidity: 78, ph: 7.1, pumpStatus: false },
    { id: 2, owner: "Siti Jaya", location: "Blok C Selatan", temperature: 30.1, humidity: 82, ph: 6.8, pumpStatus: true },
    { id: 3, owner: "Bambang Santoso", location: "Sawah Timur", temperature: 27.8, humidity: 69, ph: 5.9, pumpStatus: false },
  ]);

  // Logic simulasi (Tetap sama)
  useEffect(() => {
    const interval = setInterval(() => {
      setFields((prev) =>
        prev.map((f) => ({
          ...f,
          temperature: (27 + Math.random() * 4).toFixed(1),
          humidity: (68 + Math.random() * 12).toFixed(1),
          ph: (5.8 + Math.random() * 1.8).toFixed(2),
        }))
      );
    }, 10000);
    return () => clearInterval(interval);
  }, []);

  const togglePump = (id) => {
    setFields((prev) =>
      prev.map((field) =>
        field.id === id ? { ...field, pumpStatus: !field.pumpStatus } : field
      )
    );
  };

  const getPhStatus = (ph) => {
    if (ph < 6) return "asam";
    if (ph > 7.5) return "basa";
    return "optimal";
  };

  return (
    <div className="admin-layout"> {/* Wrapper utama */}
      <AdminSidebar activePath="/iotmonitor" />

      <main className="admin-content"> {/* Area konten yang disinkronkan */}
        <div className="premium-container">
          <header className="page-header">
            <div className="header-text">
              <h1>📡 Telemetri IoT Real-time</h1>
              <p>Monitoring kondisi tanah dan kontrol sistem irigasi otomatis.</p>
            </div>
            <div className="live-indicator">
              <span className="blink-dot"></span> LIVE DATA
            </div>
          </header>

          <div className="iot-grid">
            {fields.map((field) => (
              <div className="iot-card-premium" key={field.id}>
                {/* Konten Card Sama Seperti Sebelumnya */}
                <div className="iot-card-header">
                  <div className="owner-info">
                    <span className="field-id">NODE-{field.id}</span>
                    <h3>{field.owner}</h3>
                    <p className="location-text">📍 {field.location}</p>
                  </div>
                  <div className={`pump-badge ${field.pumpStatus ? "on" : "off"}`}>
                    {field.pumpStatus ? "PUMP ACTIVE" : "PUMP IDLE"}
                  </div>
                </div>

                <div className="sensor-stats-container">
                  <div className="sensor-box">
                    <span className="s-label">Suhu Tanah</span>
                    <div className="s-value-group">
                      <span className="s-icon">🌡️</span>
                      <span className="s-value">{field.temperature}°C</span>
                    </div>
                  </div>
                  <div className="sensor-box">
                    <span className="s-label">Kelembaban</span>
                    <div className="s-value-group">
                      <span className="s-icon">💧</span>
                      <span className="s-value">{field.humidity}%</span>
                    </div>
                  </div>
                  <div className={`sensor-box ph-box ${getPhStatus(field.ph)}`}>
                    <span className="s-label">Kadar pH</span>
                    <div className="s-value-group">
                      <span className="s-icon">🧪</span>
                      <span className="s-value">{field.ph}</span>
                    </div>
                    <span className="ph-badge-label">{getPhStatus(field.ph)}</span>
                  </div>
                </div>

                <div className="iot-card-footer">
                  <button 
                    className={`btn-pump-control ${field.pumpStatus ? "stop" : "start"}`}
                    onClick={() => togglePump(field.id)}
                  >
                    {field.pumpStatus ? "🔴 Matikan Aliran" : "🔵 Aktifkan Irigasi"}
                  </button>
                </div>
              </div>
            ))}
          </div>
        </div>
      </main>
    </div>
  );
}

export default IotMonitor;