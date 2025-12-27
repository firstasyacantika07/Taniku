import React, { useEffect, useState } from "react";
import AdminSidebar from "./adminsidebar";
import "./css/admindashboard.css";

function AdminDashboard() {
  //const API_URL = "http://192.168.0.102:5000/api/dashboard";
  const API_URL = "http://10.38.228.102:5000/api/dashboard";

  const [stats, setStats] = useState([
    { title: "Data Hasil Panen", value: 0, icon: "🌾", path: "/kelolaprediksi", action: "Lihat Data", color: "green" },
    { title: "Data Cuaca", value: 0, icon: "⛅", path: "/kelolacuaca", action: "Lihat Cuaca", color: "blue" },
    { title: "Data Wilayah", value: 0, icon: "🗺️", path: "/kelolawilayah", action: "Lihat Wilayah", color: "orange" },
  ]);

  useEffect(() => {
    fetch(API_URL)
      .then((res) => {
        if (!res.ok) throw new Error(`HTTP error! status: ${res.status}`);
        return res.json();
      })
      .then((data) => {
        setStats((prev) => [
          { ...prev[0], value: data.newUsers || 0 },
          { ...prev[1], value: data.cuacaCount || 0 },
          { ...prev[2], value: data.wilayahCount || 0 },
        ]);
      })
      .catch((err) => console.error("ERROR FETCH DASHBOARD:", err));
  }, []);

  return (
    <div className="admin-layout">
      <AdminSidebar activePath="/" />

      <main className="admin-content animate-fade-in">
        <div className="premium-container">
          <header className="page-header header-divider">
            <div className="header-text">
              <h1>Ringkasan Dashboard</h1>
              <p className="subtitle">
                Selamat datang kembali, Admin. Berikut ringkasan performa TaniKu hari ini.
              </p>
            </div>
            <div className="current-date-badge">
              📅 {new Date().toLocaleDateString('id-ID', { day: 'numeric', month: 'long', year: 'numeric' })}
            </div>
          </header>

          <div className="stats-grid">
            {stats.map((stat, index) => (
              <div className={`stat-card-premium ${stat.color}`} key={index}>
                <div className="card-body">
                  <div className="stat-icon-wrapper">{stat.icon}</div>
                  <div className="stat-info">
                    <p className="stat-label">{stat.title}</p>
                    <h2 className="stat-number">{stat.value.toLocaleString()}</h2>
                  </div>
                </div>
                <div className="card-footer">
                  <a href={stat.path} className="action-link">
                    {stat.action} <span>→</span>
                  </a>
                </div>
              </div>
            ))}
          </div>

          <div className="dashboard-sections">
            <section className="recent-activity-card">
              <div className="section-header">
                <h2>⚡ Aktivitas Terbaru</h2>
                <button className="btn-view-all">Lihat Semua</button>
              </div>
              <div className="activity-container">
                <div className="activity-item-premium">
                  <div className="activity-dot info"></div>
                  <div className="activity-content">
                    <p className="activity-text">Sistem berhasil menyinkronkan data <strong>Dashboard</strong> dari server utama.</p>
                    <span className="activity-time">Baru saja</span>
                  </div>
                </div>
                <div className="activity-item-premium">
                  <div className="activity-dot success"></div>
                  <div className="activity-content">
                    <p className="activity-text">Database <strong>Hasil Panen</strong> diperbarui oleh sistem otomatis.</p>
                    <span className="activity-time">5 menit yang lalu</span>
                  </div>
                </div>
              </div>
            </section>

            <section className="quick-guide-card">
                <h2>🚀 Panduan Cepat</h2>
                <p>Gunakan menu sidebar untuk mengelola akun petani, memantau laporan hama, atau memperbarui solusi penyakit tanaman.</p>
                <div className="guide-links">
                    <div className="guide-item"><span>💡</span> Tips Optimalisasi Lahan</div>
                    <div className="guide-item"><span>🛠️</span> Konfigurasi Sistem</div>
                </div>
            </section>
          </div>
        </div>
      </main>
    </div>
  );
}

export default AdminDashboard;