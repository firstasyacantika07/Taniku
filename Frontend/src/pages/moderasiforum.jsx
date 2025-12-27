import React, { useState } from 'react';
import AdminSidebar from './adminsidebar'; 
import './css/admindashboard.css'; 
import './css/moderasiforum.css'; 

function ModerasiForum() {
    const [reports, setReports] = useState([
        { id: 201, author: "Joko Susilo", content: "Pupuk X itu sampah! Jangan pernah pakai, hanya menghabiskan uang.", reports: 5, status: "Aktif", time: "10 menit yang lalu" },
        { id: 202, author: "Petani Sejahtera", content: "Cara mengobati jamur pada padi sangat mudah, cukup...", reports: 2, status: "Aktif", time: "2 jam yang lalu" },
        { id: 203, author: "User 1234", content: "Link undian berhadiah iPhone! Klik di sini: [link spam]", reports: 15, status: "Aktif", time: "Baru saja" },
        { id: 204, author: "Budi Jaya", content: "Kapan musim hujan tiba di Jawa Barat?", reports: 1, status: "Diabaikan", time: "1 hari yang lalu" },
    ]);

    const activeReports = reports.filter(r => r.status === 'Aktif');

    const handleAction = (id, action) => {
        if (action === 'Abaikan') {
            setReports(reports.map(report => 
                report.id === id ? { ...report, status: 'Diabaikan' } : report
            ));
        } else {
            setReports(reports.filter(report => report.id !== id));
        }
        // Notifikasi simpel bisa diganti dengan Toast UI nantinya
    };

    return (
        <div className="admin-layout">
            <AdminSidebar activePath="/moderasiforum" /> 

            <main className="admin-content animate-fade-in">
                <div className="premium-container">
                    <header className="page-header">
                        <div className="header-text">
                            <h1>🛡️ Moderasi Konten</h1>
                            <p>Tinjau laporan komunitas untuk menjaga kualitas diskusi di Forum TaniKu.</p>
                        </div>
                        <div className="report-badge-count">
                            {activeReports.length} Laporan Perlu Tindakan
                        </div>
                    </header>

                    <div className="moderation-grid">
                        {activeReports.length > 0 ? (
                            activeReports.map((report) => (
                                <div className="forum-card-premium" key={report.id}>
                                    <div className="card-top">
                                        <div className="user-info">
                                            <div className="user-avatar-small">{report.author.charAt(0)}</div>
                                            <div>
                                                <span className="author-name">{report.author}</span>
                                                <span className="post-time">{report.time}</span>
                                            </div>
                                        </div>
                                        <div className={`report-severity ${report.reports > 10 ? 'high' : 'normal'}`}>
                                            🚩 {report.reports} Laporan
                                        </div>
                                    </div>

                                    <div className="card-middle">
                                        <div className="content-quote">
                                            <p>{report.content}</p>
                                        </div>
                                    </div>

                                    <div className="card-bottom-actions">
                                        <button className="mod-btn ignore" onClick={() => handleAction(report.id, 'Abaikan')}>
                                            Abaikan
                                        </button>
                                        <div className="danger-actions">
                                            <button className="mod-btn block" onClick={() => handleAction(report.id, 'Blokir')}>
                                                Blokir User
                                            </button>
                                            <button className="mod-btn delete" onClick={() => handleAction(report.id, 'Hapus')}>
                                                Hapus Konten
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            ))
                        ) : (
                            <div className="empty-state-modern">
                                <div className="empty-icon">🎉</div>
                                <h3>Semua Bersih!</h3>
                                <p>Tidak ada laporan konten yang tertunda saat ini.</p>
                            </div>
                        )}
                    </div>
                </div>
            </main>
        </div>
    );
}

export default ModerasiForum;