import React, { useState } from 'react';
import AdminSidebar from './adminsidebar'; 
import './css/admindashboard.css'; 
import './css/laporanhamadanpenyakit.css'; 

function LaporanHamaPenyakit() {
    const [reports, setReports] = useState([
        { id: 101, reporter: "Ahmad Budi", date: "2025-10-12", title: "Tanaman Padi Menguning", type: "Penyakit", status: "Baru", priority: "Tinggi", desc: "Ditemukan pada petak sawah sebelah selatan, meluas dalam 2 hari secara cepat." },
        { id: 105, reporter: "Nur Hidayah", date: "2025-10-10", title: "Serangan Tikus Lahan B", type: "Hama", status: "Ditangani", priority: "Sedang", desc: "Tikus menyerang batang padi yang baru berumur 3 minggu." },
        { id: 108, reporter: "Slamet Riyadi", date: "2025-10-09", title: "Wereng Coklat Blok C", type: "Hama", status: "Selesai", priority: "Tinggi", desc: "Populasi wereng meningkat tajam di area lembab." },
    ]);

    const [searchTerm, setSearchTerm] = useState('');
    const [selectedReport, setSelectedReport] = useState(null);
    const [filterStatus, setFilterStatus] = useState('Semua');

    const filteredReports = reports.filter(r => {
        const matchesSearch = r.title.toLowerCase().includes(searchTerm.toLowerCase()) || 
                             r.reporter.toLowerCase().includes(searchTerm.toLowerCase());
        const matchesFilter = filterStatus === 'Semua' || r.status === filterStatus;
        return matchesSearch && matchesFilter;
    });

    const updateStatus = (id, newStatus) => {
        setReports(reports.map(r => r.id === id ? { ...r, status: newStatus } : r));
        setSelectedReport(null);
    };

    return (
        <div className="admin-layout">
            <AdminSidebar activePath="/laporanhamadanpenyakit" /> 
            
            <main className="admin-content animate-fade-in">
                <div className="content-container">
                    <header className="premium-header">
                        <div className="header-info">
                            <h1>📋 Manajemen Laporan</h1>
                            <p>Pantau dan validasi laporan gangguan tanaman dari petani.</p>
                        </div>
                    </header>

                    {/* Dashboard Stats */}
                    <div className="stats-grid">
                        <div className="stat-card new">
                            <div className="stat-label">Laporan Baru</div>
                            <div className="stat-value">{reports.filter(r => r.status === 'Baru').length}</div>
                        </div>
                        <div className="stat-card process">
                            <div className="stat-label">Dalam Proses</div>
                            <div className="stat-value">{reports.filter(r => r.status === 'Ditangani').length}</div>
                        </div>
                        <div className="stat-card done">
                            <div className="stat-label">Selesai</div>
                            <div className="stat-value">{reports.filter(r => r.status === 'Selesai').length}</div>
                        </div>
                    </div>

                    {/* Modern Search & Filter */}
                    <div className="search-wrapper">
                        <div className="search-bar-container">
                            <span className="search-icon">🔍</span>
                            <input 
                                type="text" 
                                className="premium-search-input"
                                placeholder="Cari laporan atau nama petani..." 
                                value={searchTerm}
                                onChange={(e) => setSearchTerm(e.target.value)}
                            />
                            {searchTerm && <button className="clear-btn" onClick={() => setSearchTerm('')}>✕</button>}
                        </div>
                        <div className="filter-chips">
                            {['Semua', 'Baru', 'Ditangani', 'Selesai'].map(status => (
                                <button 
                                    key={status}
                                    className={`chip ${filterStatus === status ? 'active' : ''}`}
                                    onClick={() => setFilterStatus(status)}
                                >
                                    {status}
                                </button>
                            ))}
                        </div>
                    </div>

                    {/* Premium Table */}
                    <div className="table-surface">
                        <table className="premium-table">
                            <thead>
                                <tr>
                                    <th>Info Laporan</th>
                                    <th>Tipe</th>
                                    <th>Prioritas</th>
                                    <th>Status</th>
                                    <th>Aksi</th>
                                </tr>
                            </thead>
                            <tbody>
                                {filteredReports.length > 0 ? (
                                    filteredReports.map((r) => (
                                        <tr key={r.id}>
                                            <td data-label="Laporan">
                                                <div className="report-cell">
                                                    <span className="main-text">{r.title}</span>
                                                    <span className="sub-text">#{r.id} • {r.reporter} • {r.date}</span>
                                                </div>
                                            </td>
                                            <td data-label="Tipe">
                                                <span className={`tag tag-type ${r.type.toLowerCase()}`}>{r.type}</span>
                                            </td>
                                            <td data-label="Prioritas">
                                                <span className={`tag tag-priority ${r.priority.toLowerCase()}`}>{r.priority}</span>
                                            </td>
                                            <td data-label="Status">
                                                <span className={`tag tag-status ${r.status.toLowerCase()}`}>{r.status}</span>
                                            </td>
                                            <td data-label="Aksi">
                                                <button className="btn-tinjau" onClick={() => setSelectedReport(r)}>Tinjau</button>
                                            </td>
                                        </tr>
                                    ))
                                ) : (
                                    <tr>
                                        <td colSpan="5" className="empty-state">Tidak ada laporan ditemukan.</td>
                                    </tr>
                                )}
                            </tbody>
                        </table>
                    </div>
                </div>

                {/* Detail Modal */}
                {selectedReport && (
                    <div className="premium-modal-overlay" onClick={() => setSelectedReport(null)}>
                        <div className="premium-modal" onClick={e => e.stopPropagation()}>
                            <div className="modal-head">
                                <h2>Detail Laporan</h2>
                                <button className="close-x" onClick={() => setSelectedReport(null)}>&times;</button>
                            </div>
                            <div className="modal-body">
                                <div className="info-row">
                                    <div className="info-block">
                                        <label>Judul</label>
                                        <p>{selectedReport.title}</p>
                                    </div>
                                    <div className="info-block">
                                        <label>Status</label>
                                        <span className={`tag tag-status ${selectedReport.status.toLowerCase()}`}>{selectedReport.status}</span>
                                    </div>
                                </div>
                                <div className="info-block">
                                    <label>Pelapor</label>
                                    <p>{selectedReport.reporter} <span className="date-tag">{selectedReport.date}</span></p>
                                </div>
                                <div className="info-block">
                                    <label>Deskripsi Masalah</label>
                                    <div className="desc-text">{selectedReport.desc}</div>
                                </div>
                            </div>
                            <div className="modal-foot">
                                {selectedReport.status === 'Baru' && (
                                    <button className="btn-prime" onClick={() => updateStatus(selectedReport.id, 'Ditangani')}>Tangani Sekarang</button>
                                )}
                                {selectedReport.status === 'Ditangani' && (
                                    <button className="btn-prime success" onClick={() => updateStatus(selectedReport.id, 'Selesai')}>Tandai Selesai</button>
                                )}
                                <button className="btn-ghost" onClick={() => setSelectedReport(null)}>Tutup</button>
                            </div>
                        </div>
                    </div>
                )}
            </main>
        </div>
    );
}

export default LaporanHamaPenyakit;