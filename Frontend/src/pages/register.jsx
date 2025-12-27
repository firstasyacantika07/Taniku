import React, { useState } from "react";
import { useNavigate } from "react-router-dom";
import "./css/register.css";

function Register() {
  const [username, setUsername] = useState("");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [telp, setTelp] = useState("");
  const navigate = useNavigate();

  const handleSubmit = async (e) => {
    e.preventDefault();

    const response = await fetch("http://localhost:5000/api/users/register", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ username, email, password, telp }),
    });

    const result = await response.json();
    alert(result.message);

    if (result.status === "success") {
      navigate("/login"); // redirect ke login
    }
  };

  return (
    <div className="register-container">
      <div className="register-box">
        <h1>Daftar Akun</h1>
        <p> </p>

        <form onSubmit={handleSubmit}>
          <div className="input-group">
            <label>Username</label>
            <input 
              value={username} 
              onChange={(e) => setUsername(e.target.value)} 
              required 
            />
          </div>
          <div className="input-group">
            <label>Email</label>
            <input 
              value={email} 
              onChange={(e) => setEmail(e.target.value)} 
              type="email" 
              required 
            />
          </div>
          <div className="input-group">
            <label>Kata Sandi</label>
            <input 
              value={password} 
              onChange={(e) => setPassword(e.target.value)} 
              type="password" 
              required 
            />
          </div>
          <div className="input-group">
            <label>No. Telp</label>
            <input 
              value={telp} 
              onChange={(e) => setTelp(e.target.value)} 
              required
            />
          </div>
          <button type="submit" className="register-button">Daftar</button>
        </form>

        <div className="footer-links">
          <label>Sudah punya akun?</label>
          <a href="/login">Klik disini</a>
        </div>
      </div>
    </div>
  );
}

export default Register;
