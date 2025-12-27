import React from "react";
import AdminSidebar from "./adminsidebar";
import "./css/admindashboard.css";
import "./css/report.css";

function Report() {
  const reports = [
    { id: 1, name: "Laporan Penyakit Tanaman", date: "5 Oktober 2025", status: "Selesai", type: "📄" },
    { id: 2, name: "Laporan Aktivitas IoT", date: "3 Oktober 2025", status: "Diproses", type: "💧" },
    { id: 3, name: "Laporan Forum", date: "1 Oktober 2025", status: "Selesai", type: "💬" },
  ];

  return (
    <div className="admin-dashboard">
      {/* Sidebar */}
      <AdminSidebar activePath="/report" />

      {/* Konten utama */}
      <div className="admin-content">
        <div className="report-header">
          <h1>Laporan & Analitik</h1>
          <p>Kelola dan unduh laporan aktivitas sistem serta hasil analisis</p>
        </div>

        <div className="report-table-container">
          <table className="report-table">
            <thead>
              <tr>
                <th>#</th>
                <th>Nama Laporan</th>
                <th>Tanggal</th>
                <th>Status</th>
                <th>Aksi</th>
              </tr>
            </thead>
            <tbody>
              {reports.map((r) => (
                <tr key={r.id}>
                  <td>{r.type}</td>
                  <td>{r.name}</td>
                  <td>{r.date}</td>
                  <td>
                    <span
                      className={`status-tag ${
                        r.status === "Selesai" ? "done" : "process"
                      }`}
                    >
                      {r.status}
                    </span>
                  </td>
                  <td>
                    <button className="btn-download">⬇️ Unduh</button>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </div>
    </div>
  );
}

export default Report;
