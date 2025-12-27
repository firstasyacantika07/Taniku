import React, { useEffect, useState } from "react";
import AdminSidebar from "./adminsidebar";
import './css/kelolawilayah.css';

function KelolaWilayah() {
    const [wilayah, setWilayah] = useState([]);
    const [modal, setModal] = useState(false);
    const [loading, setLoading] = useState(false);
    const [current, setCurrent] = useState({ id: null, nama: "", kota: "", latitude: "", longitude: "" });

    const fetchData = async () => {
        setLoading(true);
        try {
            const res = await fetch("http://localhost:5000/api/wilayah/");
            if (!res.ok) throw new Error("Failed to fetch");
            const data = await res.json();
            setWilayah(data.wilayah);
        } catch (err) {
            console.error("Error fetch wilayah:", err);
        } finally {
            setLoading(false);
        }
    };

    useEffect(() => { fetchData(); }, []);

    const saveData = async (e) => {
        e.preventDefault();
        const method = current.id ? "PUT" : "POST";
        const url = current.id
            ? `http://localhost:5000/api/wilayah/${current.id}`
            : `http://localhost:5000/api/wilayah/`;

        try {
            const res = await fetch(url, {
                method,
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify({
                    nama: current.nama,
                    kota: current.kota,
                    latitude: parseFloat(current.latitude) || null,
                    longitude: parseFloat(current.longitude) || null
                }),
            });
            if (!res.ok) throw new Error("Gagal menyimpan data");
            setModal(false);
            fetchData();
        } catch (err) {
            alert("Gagal menyimpan data.");
        }
    };

    const deleteData = async (id) => {
        if (!window.confirm("Hapus wilayah ini secara permanen?")) return;
        try {
            const res = await fetch(`http://localhost:5000/api/wilayah/${id}`, { method: "DELETE" });
            if (!res.ok) throw new Error("Gagal menghapus");
            fetchData();
        } catch (err) {
            alert("Gagal menghapus data.");
        }
    };

    return (
        <div className="admin-layout">
            <AdminSidebar activePath="/kelolawilayah" />

            <main className="admin-content page-wilayah">
                <div className="container-fluid">
                    <header className="page-header">
                        <div className="header-info">
                            <h1>📍 Kelola Wilayah</h1>
                            <p>Manajemen koordinat dan lokasi operasional TaniKu.</p>
                        </div>
                        <button className="btn-add" 
                            onClick={() => {
                                setCurrent({ id: null, nama: "", kota: "", latitude: "", longitude: "" });
                                setModal(true);
                            }}
                        >
                            <span>+</span> Tambah Wilayah
                        </button>
                    </header>

                    <div className="table-card">
                        <table className="modern-table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Nama Wilayah</th>
                                    <th>Kota / Kabupaten</th>
                                    <th>Koordinat (Lat, Long)</th>
                                    <th className="text-right">Aksi</th>
                                </tr>
                            </thead>
                            <tbody>
                                {loading ? (
                                    <tr><td colSpan="5" className="text-center">Memuat data...</td></tr>
                                ) : wilayah.length === 0 ? (
                                    <tr><td colSpan="5" className="text-center">Tidak ada data wilayah.</td></tr>
                                ) : (
                                    wilayah.map(w => (
                                        <tr key={w.id}>
                                            <td className="text-muted"># {w.id}</td>
                                            <td className="font-bold">{w.nama}</td>
                                            <td>{w.kota}</td>
                                            <td>
                                                <code className="geo-tag">
                                                    {w.latitude?.toFixed(4) ?? "-"}, {w.longitude?.toFixed(4) ?? "-"}
                                                </code>
                                            </td>
                                            <td className="text-right">
                                                <div className="action-btns">
                                                    <button className="btn-edit"
                                                        onClick={() => { setCurrent(w); setModal(true); }}>
                                                        Edit
                                                    </button>
                                                    <button className="btn-delete"
                                                        onClick={() => deleteData(w.id)}>
                                                        Hapus
                                                    </button>
                                                </div>
                                            </td>
                                        </tr>
                                    ))
                                )}
                            </tbody>
                        </table>
                    </div>
                </div>

                {/* MODAL CRUD */}
                {modal && (
                    <div className="modal-overlay">
                        <div className="modal-card">
                            <div className="modal-header">
                                <div className="header-text">
                                    <h2>{current.id ? "📝 Perbarui Wilayah" : "📍 Tambah Wilayah Baru"}</h2>
                                    <p>Lengkapi informasi lokasi koordinat wilayah operasional.</p>
                                </div>
                                <button className="btn-close" onClick={() => setModal(false)}>✕</button>
                            </div>

                            <form onSubmit={saveData} className="modal-body">
                                <div className="form-section">
                                    <div className="form-group full">
                                        <label>Nama Lokasi Wilayah</label>
                                        <input 
                                            type="text" 
                                            required 
                                            placeholder="Contoh: Perkebunan Ciwidey Blok A" 
                                            value={current.nama}
                                            onChange={(e) => setCurrent({ ...current, nama: e.target.value })} 
                                        />
                                    </div>

                                    <div className="form-group full">
                                        <label>Kota / Kabupaten</label>
                                        <input 
                                            type="text" 
                                            required 
                                            placeholder="Contoh: Bandung" 
                                            value={current.kota}
                                            onChange={(e) => setCurrent({ ...current, kota: e.target.value })} 
                                        />
                                    </div>

                                    <div className="form-grid">
                                        <div className="form-group">
                                            <label>Latitude</label>
                                            <input 
                                                type="number" 
                                                step="any" 
                                                required 
                                                placeholder="-6.1234" 
                                                value={current.latitude}
                                                onChange={(e) => setCurrent({ ...current, latitude: e.target.value })} 
                                            />
                                        </div>
                                        <div className="form-group">
                                            <label>Longitude</label>
                                            <input 
                                                type="number" 
                                                step="any" 
                                                required 
                                                placeholder="106.1234" 
                                                value={current.longitude}
                                                onChange={(e) => setCurrent({ ...current, longitude: e.target.value })} 
                                            />
                                        </div>
                                    </div>
                                </div>

                                <div className="modal-actions">
                                    <button type="button" className="btn-cancel" onClick={() => setModal(false)}>
                                        Batal
                                    </button>
                                    <button type="submit" className="btn-save-data">
                                        {current.id ? "Simpan Perubahan" : "Tambahkan Wilayah"}
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                )}
            </main>
        </div>
    );
}

export default KelolaWilayah;