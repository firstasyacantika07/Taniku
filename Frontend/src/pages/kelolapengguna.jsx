import React, { useEffect, useState } from 'react';
import AdminSidebar from './adminsidebar';
import './css/admindashboard.css'; 
import './css/kelolapengguna.css';

const KelolaPengguna = () => {
    const [users, setUsers] = useState([]);
    const [searchTerm, setSearchTerm] = useState('');
    const [isModalOpen, setIsModalOpen] = useState(false);
    const [currentUser, setCurrentUser] = useState({ 
        id: null, username: "", email: "", password: "", telp: "", role: "Petani", status: "Active" 
    });

    // Sesuaikan IP ini jika berpindah jaringan
    //const API_BASE_URL = "http://192.168.0.102:5000/api/users";
    const API_BASE_URL = "http://10.38.228.102:5000/api/users";

    const fetchUsers = async () => {
        try {
            const res = await fetch(API_BASE_URL); 
            const result = await res.json();
            // Sesuaikan dengan struktur respons backend Anda
            if (result.success) {
                setUsers(result.data || []);
            } else if (Array.isArray(result)) {
                setUsers(result);
            }
        } catch (err) { console.error("Fetch error:", err); }
    };

    useEffect(() => { fetchUsers(); }, []);

    const filteredUsers = users.filter(u =>
        (u.username?.toLowerCase() || "").includes(searchTerm.toLowerCase()) ||
        (u.email?.toLowerCase() || "").includes(searchTerm.toLowerCase())
    );

    const openModal = (user = null) => {
        if (user) {
            setCurrentUser({ ...user, password: "" }); // Password dikosongkan saat edit
        } else {
            setCurrentUser({ id: null, username: "", email: "", password: "", telp: "", role: "Petani", status: "Active" });
        }
        setIsModalOpen(true);
    };

    const handleFormChange = (e) => {
        const { name, value } = e.target;
        setCurrentUser(prev => ({ ...prev, [name]: value }));
    };

    const handleSubmit = async (e) => {
        e.preventDefault();
        
        const isEdit = currentUser.id !== null;
        // Logic URL: jika edit ke /users/:id, jika baru ke /users/add
        const url = isEdit ? `${API_BASE_URL}/${currentUser.id}` : `${API_BASE_URL}/add`;
        
        try {
            const res = await fetch(url, {
                method: isEdit ? "PUT" : "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify(currentUser),
            });

            const result = await res.json();

            if (res.ok) { 
                setIsModalOpen(false); 
                fetchUsers(); 
                alert(isEdit ? "Data berhasil diperbarui" : "User berhasil ditambahkan");
            } else {
                alert("Gagal menyimpan: " + (result.message || "Terjadi kesalahan"));
            }
        } catch (err) { 
            console.error("Save error:", err);
            alert("Terjadi kesalahan koneksi ke server"); 
        }
    };

    const handleDelete = async (id, name) => {
        if (window.confirm(`Hapus akun "${name}"?`)) {
            try {
                const res = await fetch(`${API_BASE_URL}/${id}`, { method: "DELETE" });
                if (res.ok) fetchUsers();
            } catch (err) { console.error(err); }
        }
    };

    return (
        <div className="admin-layout">
            <AdminSidebar activePath="/kelolapengguna" />
            <main className="admin-content">
                <div className="premium-container">
                    <header className="page-header">
                        <div className="header-text">
                            <h1>Pengaturan Akun</h1>
                            <p>Kelola data akses dan otorisasi pengguna sistem.</p>
                        </div>
                        <button className="btn-primary-gradient" onClick={() => openModal()}>
                            <span>+</span> Tambah Akun
                        </button>
                    </header>

                    <div className="search-filter-card">
                        <div className="search-input-group">
                            <span className="icon">🔍</span>
                            <input 
                                type="text" 
                                placeholder="Cari berdasarkan nama atau email..." 
                                value={searchTerm}
                                onChange={(e) => setSearchTerm(e.target.value)}
                            />
                        </div>
                    </div>

                    <div className="table-wrapper">
                        <table className="clean-table">
                            <thead>
                                <tr>
                                    <th>Identitas</th>
                                    <th>Kontak</th>
                                    <th>Otoritas</th>
                                    <th>Kondisi</th>
                                    <th className="text-center">Tindakan</th>
                                </tr>
                            </thead>
                            <tbody>
                                {filteredUsers.length > 0 ? (
                                    filteredUsers.map((user) => (
                                        <tr key={user.id}>
                                            <td>
                                                <div className="user-profile">
                                                    <div className="avatar-circle">{user.username ? user.username.charAt(0).toUpperCase() : "?"}</div>
                                                    <div className="name-box">
                                                        <span className="full-name">{user.username}</span>
                                                        <span className="user-id">ID: #{user.id}</span>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>
                                                <div className="contact-box">
                                                    <span className="email-text">{user.email}</span>
                                                    <span className="phone-text">{user.telp || "—"}</span>
                                                </div>
                                            </td>
                                            <td>
                                                <span className={`role-pill ${user.role?.toLowerCase().replace(/\s/g, '')}`}>{user.role}</span>
                                            </td>
                                            <td>
                                                <span className={`status-dot-text ${user.status?.toLowerCase()}`}>
                                                    <span className="dot"></span> {user.status}
                                                </span>
                                            </td>
                                            <td className="text-center">
                                                <div className="action-flex">
                                                    <button className="action-btn edit" onClick={() => openModal(user)}>Edit</button>
                                                    <button className="action-btn delete" onClick={() => handleDelete(user.id, user.username)}>Hapus</button>
                                                </div>
                                            </td>
                                        </tr>
                                    ))
                                ) : (
                                    <tr><td colSpan="5" className="empty-row">Tidak ada data pengguna.</td></tr>
                                )}
                            </tbody>
                        </table>
                    </div>
                </div>

                {isModalOpen && (
                    <div className="modal-overlay-blur">
                        <div className="modal-premium-content">
                            <div className="modal-header">
                                <h3>{currentUser.id ? "Perbarui Profil" : "Registrasi Akun Baru"}</h3>
                                <button className="close-btn" onClick={() => setIsModalOpen(false)}>×</button>
                            </div>
                            <form onSubmit={handleSubmit}>
                                <div className="modal-body">
                                    <div className="form-grid">
                                        <div className="input-field">
                                            <label>Username</label>
                                            <input type="text" name="username" value={currentUser.username} onChange={handleFormChange} required />
                                        </div>
                                        <div className="input-field">
                                            <label>Alamat Email</label>
                                            <input type="email" name="email" value={currentUser.email} onChange={handleFormChange} required />
                                        </div>
                                        
                                        {/* Password hanya wajib diisi saat user BARU */}
                                        <div className="input-field full">
                                            <label>Kata Sandi {currentUser.id && "(Kosongkan jika tidak ingin diubah)"}</label>
                                            <input 
                                                type="password" 
                                                name="password" 
                                                value={currentUser.password} 
                                                onChange={handleFormChange} 
                                                required={!currentUser.id} 
                                            />
                                        </div>

                                        <div className="input-field">
                                            <label>No. WhatsApp</label>
                                            <input type="text" name="telp" value={currentUser.telp || ""} onChange={handleFormChange} />
                                        </div>
                                        <div className="input-field">
                                            <label>Role</label>
                                            <select name="role" value={currentUser.role} onChange={handleFormChange}>
                                                <option value="Admin">Admin</option>
                                                <option value="Petani">Petani</option>
                                                <option value="Ahli Tani">Ahli Tani</option>
                                            </select>
                                        </div>
                                        <div className="input-field full">
                                            <label>Status Akun</label>
                                            <div className="status-selector">
                                                <button type="button" 
                                                    className={currentUser.status === 'Active' ? 'active green' : ''} 
                                                    onClick={() => setCurrentUser({...currentUser, status: 'Active'})}>Aktif</button>
                                                <button type="button" 
                                                    className={currentUser.status === 'Diblokir' ? 'active red' : ''} 
                                                    onClick={() => setCurrentUser({...currentUser, status: 'Diblokir'})}>Blokir</button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div className="modal-footer-btns">
                                    <button type="button" className="btn-cancel" onClick={() => setIsModalOpen(false)}>Batalkan</button>
                                    <button type="submit" className="btn-save">Simpan Data</button>
                                </div>
                            </form>
                        </div>
                    </div>
                )}
            </main>
        </div>
    );
};

export default KelolaPengguna;