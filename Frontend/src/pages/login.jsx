import React, { useState } from "react";
import { useNavigate } from "react-router-dom";
import "./css/login.css";

function Login() {
  const [username, setUsername] = useState("");
  const [password, setPassword] = useState("");
  const navigate = useNavigate();

  // Sesuaikan IP dengan server Flask Anda
  //const API_BASE_URL = "http://192.168.0.102:5000";
  const API_BASE_URL = "http://10.38.228.102:5000";

  const handleSubmit = async (e) => {
    e.preventDefault();

    try {
      const response = await fetch(`${API_BASE_URL}/api/users/login`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ username, password }),
      });

      const result = await response.json();

      if (response.ok && result.success) {
        // 1. Validasi Role: Pastikan hanya Admin yang bisa masuk ke Web
        if (result.user_info.role !== "Admin") {
          alert("Akses Ditolak! Akun Anda tidak memiliki otoritas Administrator.");
          return; // Berhenti di sini, tidak lanjut simpan token
        }

        // 2. Simpan data ke localStorage jika validasi Admin lolos
        localStorage.setItem("admin_token", "SESSION_ADMIN_ACTIVE");
        localStorage.setItem("user", JSON.stringify(result.user_info));

        alert("Selamat Datang, Admin!");
        navigate("/"); // Redirect ke Dashboard
      } else {
        // Pesan error dari server (misal: "Password salah")
        alert(result.message || "Login gagal");
      }
    } catch (error) {
      console.error("Login Error:", error);
      alert("Gagal terhubung ke server. Pastikan Flask berjalan.");
    }
  };

  return (
    <div className="login-container">
      <div className="login-box">
        <div className="logo-header">
          <h1>TaniKu Admin</h1>
        </div>
        <p className="subtitle">Otoritas Administrator</p>

        <form className="login-form" onSubmit={handleSubmit}>
          <div className="input-group">
            <label>Username Admin</label>
            <input
              type="text"
              placeholder="Masukkan username"
              required
              value={username}
              onChange={(e) => setUsername(e.target.value)}
            />
          </div>

          <div className="input-group">
            <label>Kata Sandi</label>
            <input
              type="password"
              placeholder="Masukkan kata sandi"
              required
              value={password}
              onChange={(e) => setPassword(e.target.value)}
            />
          </div>

          <button type="submit" className="login-button">
            Login Sistem
          </button>
        </form>
      </div>
    </div>
  );
}

export default Login;