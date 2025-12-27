import React, { useState } from "react";
import { useNavigate, Link } from "react-router-dom";
import "./css/adminsidebar.css";

const logoPath = "/assets/logotaniku.png";

function AdminSidebar({ activePath = "/" }) {
  const [collapsed, setCollapsed] = useState(false);
  const [openMobile, setOpenMobile] = useState(false); // Untuk kontrol buka-tutup di mobile
  const navigate = useNavigate();

  const handleLogout = () => {
    if (window.confirm("Apakah Anda yakin ingin logout?")) {
      localStorage.removeItem("admin_token");
      localStorage.removeItem("user");
      alert("Logout berhasil.");
      navigate("/login");
    }
  };

  const navItems = [
    { name: "Dashboard", path: "/", icon: "🏠" },
    { name: "Kelola Pengguna", path: "/kelolapengguna", icon: "👤" },
    { name: "Moderasi Forum", path: "/moderasiforum", icon: "💬" },
    { name: "Sensor IoT", path: "/iotmonitor", icon: "💧" },
    { name: "Hama & Penyakit", path: "/laporanhamadanpenyakit", icon: "⚠️" },
    { name: "Prediksi Panen", path: "/kelolaprediksi", icon: "📈" },
  ];

  return (
    <>
      {/* Tombol Floating untuk buka sidebar di mobile (Hanya muncul saat sidebar tutup di mobile) */}
      <button className="floating-mobile-btn" onClick={() => setOpenMobile(true)}>
        ☰
      </button>

      {/* Overlay: Klik di luar untuk tutup sidebar */}
      {openMobile && (
        <div className="sidebar-overlay" onClick={() => setOpenMobile(false)}></div>
      )}

      <aside className={`sidebar ${collapsed ? "collapsed" : ""} ${openMobile ? "open" : ""}`}>
        <div className="sidebar-header">
          <div className="logo-wrapper">
            <img src={logoPath} alt="Logo" className="sidebar-logo" />
            {!collapsed && <span className="sidebar-title">Admin TaniKu</span>}
          </div>
          {/* Tombol tutup di sidebar (untuk mobile dan desktop) */}
          <button 
            className="collapse-btn" 
            onClick={() => {
              if (window.innerWidth <= 768) {
                setOpenMobile(false);
              } else {
                setCollapsed(!collapsed);
              }
            }}
          >
            {collapsed ? "❯" : "❮"}
          </button>
        </div>

        <nav className="nav-list">
          {navItems.map((item) => (
            <Link
              key={item.path}
              to={item.path}
              className={`nav-link ${activePath === item.path ? "active" : ""}`}
              onClick={() => setOpenMobile(false)} // Tutup saat pindah halaman di mobile
            >
              <span className="icon">{item.icon}</span>
              {!collapsed && <span className="text">{item.name}</span>}
            </Link>
          ))}
        </nav>

        <div className="sidebar-footer">
          <button className="nav-link logout-btn" onClick={handleLogout}>
            <span className="icon">🚪</span>
            {!collapsed && <span className="text">Keluar</span>}
          </button>
        </div>
      </aside>
    </>
  );
}

export default AdminSidebar;