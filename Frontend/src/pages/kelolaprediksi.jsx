import React, { useEffect, useState } from "react";
import AdminSidebar from "./adminsidebar";
import "./css/kelolaprediksi.css";

//const BASE_URL = "http://192.168.0.102:5000/api";
const BASE_URL = "http://10.38.228.102:5000/api";

// --- KOMPONEN CHART (DISEMPURNAKAN) ---
const SimpleChart = ({ data }) => {
    if (!data || data.length === 0) return <p className="text-muted">Data grafik tidak tersedia.</p>;

    const yields = data.map(d => d.yield);
    const minYield = Math.min(...yields) - 0.5;
    const maxYield = Math.max(...yields) + 0.5;
    const range = maxYield - minYield;

    return (
        <div className="chart-wrapper">
            <h4 className="chart-title">Estimasi Hasil Panen (5 Bulan)</h4>
            <div className="chart-container">
                {data.map((d, index) => {
                    const barHeight = ((d.yield - minYield) / range) * 120; // Skala tinggi
                    const isCurrent = index === 2; 

                    return (
                        <div key={d.month} className="chart-bar-group">
                            <div 
                                className={`chart-bar ${isCurrent ? 'current' : ''}`}
                                style={{ height: `${barHeight}px` }}
                            >
                                <span className="bar-value">{d.yield}</span>
                            </div>
                            <span className={`bar-label ${isCurrent ? 'bold' : ''}`}>{d.month}</span>
                        </div>
                    );
                })}
            </div>
            <div className="chart-legend">
                <span className="legend-item"><span className="dot current"></span> Prediksi Bulan Ini</span>
                <span className="legend-item"><span className="dot"></span> Tren Historis/Masa Depan</span>
            </div>
        </div>
    );
};

// --- KOMPONEN UTAMA ---
function KelolaPrediksi() {
    const [data, setData] = useState([]); 
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState(null);
    const [expandedRow, setExpandedRow] = useState(null);

    useEffect(() => {
        fetchData();
    }, []);

    const fetchData = async () => {
        setLoading(true);
        setError(null);
        try {
            const res = await fetch(`${BASE_URL}/prediksi/`);
            if (!res.ok) throw new Error(`Server Error: ${res.status}`);
            const payload = await res.json(); 
            const processedData = payload.map((d) => ({
                ...d,
                yield_estimate: d.yield_estimate ?? 0,
                graphic_data: d.graphic_data ?? [],
            }));
            setData(processedData);
        } catch (err) {
            setError(err.message || "Gagal memuat data prediksi.");
        } finally {
            setLoading(false);
        }
    };

    const handleSavePrediction = async (item) => {
        try {
            const res = await fetch(`${BASE_URL}/prediksi/save`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    wilayah_id: item.wid,
                    hasil: item.prediksi,
                    keterangan: `Prediksi Yield: ${item.yield_estimate} ton/Ha. Cuaca: ${item.suhu}°C, Lembab: ${item.kelembaban}%.`
                }),
            });
            const result = await res.json();
            if (!res.ok || !result.success) throw new Error(result.message || "Gagal menyimpan");
            alert(`Sukses: ${result.message}`);
        } catch (err) {
            alert(`Error: ${err.message}`);
        }
    };

    const getStatusClass = (prediksi) => {
        if (!prediksi) return "status-cukup";
        if (prediksi.includes("Optimal")) return "status-optimal";
        if (prediksi.includes("Turun") || prediksi.includes("Risiko")) return "status-risiko";
        return "status-cukup";
    };

    return (
        <div className="admin-layout">
            <AdminSidebar activePath="/kelolaprediksi" />

            <main className="admin-content page-kelola-prediksi">
                <div className="prediksi-container">
                    <header className="page-header">
                        <div className="header-title">
                            <h1>📈 Prediksi Hasil Panen</h1>
                            <p>Manajemen data estimasi produksi per wilayah secara real-time.</p>
                        </div>
                        <button className="btn-refresh" onClick={fetchData} disabled={loading}>
                            {loading ? "Memproses..." : "🔄 Segarkan"}
                        </button>
                    </header>

                    {error && <div className="alert-banner error"><strong>⚠️ Perhatian:</strong> {error}</div>}

                    <div className="table-card">
                        <table className="modern-table">
                            <thead>
                                <tr>
                                    <th>Wilayah</th>
                                    <th>Status Analisis</th>
                                    <th>Estimasi (t/Ha)</th>
                                    <th>Kondisi Lingkungan</th>
                                    <th className="text-center">Aksi</th>
                                </tr>
                            </thead>
                            <tbody>
                                {loading ? (
                                    <tr>
                                        <td colSpan="5" className="text-center py-5">
                                            <div className="spinner-inline"></div>
                                            <p>Menganalisis data wilayah...</p>
                                        </td>
                                    </tr>
                                ) : (
                                    data.map((d, i) => (
                                        <React.Fragment key={i}>
                                            <tr className={expandedRow === i ? "row-active" : ""}>
                                                <td className="font-bold">{d.wilayah}</td>
                                                <td>
                                                    <span className={`badge-status ${getStatusClass(d.prediksi)}`}>
                                                        {d.prediksi}
                                                    </span>
                                                </td>
                                                <td className="text-primary font-bold">
                                                    {d.yield_estimate ? d.yield_estimate.toFixed(2) : '-'}
                                                </td>
                                                <td>
                                                    <div className="weather-chips">
                                                        <span>🌡️ {d.suhu?.toFixed(1)}°C</span>
                                                        <span>💧 {d.kelembaban}%</span>
                                                    </div>
                                                </td>
                                                <td className="text-center">
                                                    <div className="action-group">
                                                        <button 
                                                            className={`btn-icon ${expandedRow === i ? 'active' : ''}`} 
                                                            onClick={() => setExpandedRow(expandedRow === i ? null : i)}
                                                        >
                                                            📊
                                                        </button>
                                                        <button 
                                                            className="btn-save" 
                                                            onClick={() => handleSavePrediction(d)}
                                                            disabled={!d.wid || !d.prediksi || d.prediksi.includes("Error")}
                                                        >
                                                            Simpan
                                                        </button>
                                                    </div>
                                                </td>
                                            </tr>
                                            {expandedRow === i && (
                                                <tr className="expandable-row">
                                                    <td colSpan="5">
                                                        <div className="expand-content">
                                                            <SimpleChart data={d.graphic_data} />
                                                        </div>
                                                    </td>
                                                </tr>
                                            )}
                                        </React.Fragment>
                                    ))
                                )}
                            </tbody>
                        </table>
                    </div>
                </div>
            </main>
        </div>
    );
}

export default KelolaPrediksi;