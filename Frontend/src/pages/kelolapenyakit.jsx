import React, { useState } from 'react';
import AdminSidebar from './adminsidebar'; 
import './css/admindashboard.css'; 
import './css/kelolapenyakit.css'; 

function KelolaPenyakit() {
    const [diseases, setDiseases] = useState([
        { id: 1, name: "Blast Padi", type: "Jamur", target: "Padi", solution: "Penggunaan fungisida sistemik (contoh: Azoxystrobin). Jaga jarak tanam untuk sirkulasi udara.", lastUpdated: "2024-10-01" },
        { id: 2, name: "Kerdil Rumput", type: "Virus", target: "Padi", solution: "Cabut dan musnahkan tanaman terinfeksi. Kontrol vektor (Wereng Hijau) menggunakan insektisida.", lastUpdated: "2024-09-15" },
        { id: 3, name: "Hawar Daun", type: "Bakteri", target: "Padi", solution: "Drainase yang baik, kurangi dosis pupuk Nitrogen. Gunakan varietas tahan penyakit.", lastUpdated: "2024-10-10" },
    ]);
    
    const [searchTerm, setSearchTerm] = useState('');
    const [isModalOpen, setIsModalOpen] = useState(false);
    const [currentDisease, setCurrentDisease] = useState(null); 


    const filteredDiseases = diseases.filter(d =>
        d.name.toLowerCase().includes(searchTerm.toLowerCase()) ||
        d.target.toLowerCase().includes(searchTerm.toLowerCase())
    );

    const openModal = (disease = null) => {
        setCurrentDisease(disease || { id: null, name: '', type: '', target: '', solution: '' });
        setIsModalOpen(true);
    };

    const handleSubmit = (e) => {
        e.preventDefault();
        
        if (currentDisease.id) {
            //Edit
            setDiseases(diseases.map(d => 
                d.id === currentDisease.id ? { ...currentDisease, lastUpdated: new Date().toISOString().slice(0, 10) } : d
            ));
            alert(`Data penyakit "${currentDisease.name}" berhasil diperbarui.`);
        } else {
            //Tambah 
            const newId = diseases.length > 0 ? Math.max(...diseases.map(d => d.id)) + 1 : 1;
            const newDisease = { ...currentDisease, id: newId, lastUpdated: new Date().toISOString().slice(0, 10) };
            setDiseases([...diseases, newDisease]);
            alert(`Penyakit baru "${currentDisease.name}" berhasil ditambahkan.`);
        }
        setIsModalOpen(false);
    };

    //Hapus 
    const handleDelete = (id, name) => {
        if (window.confirm(`Anda yakin ingin menghapus data penyakit "${name}"? Tindakan ini tidak dapat dibatalkan.`)) {
            setDiseases(diseases.filter(d => d.id !== id));
            alert(`Penyakit "${name}" berhasil dihapus.`);
        }
    };

    return (
        <div className="admin-layout">
            
            <AdminSidebar activePath="/admin/ai-data" /> 

            <main className="admin-content">
                <header className="content-header">
                    <h1>Kelola Data Penyakit & Solusi</h1>
                    <p>Basis data utama penyakit tanaman TaniKu, yang menjadi acuan untuk AI Plant Doctor.</p>
                </header>
                
                {/* Kontrol */}
                <div className="disease-controls">
                    <input 
                        type="text" 
                        placeholder="Cari Nama Penyakit atau Target Tanaman..." 
                        className="search-input"
                        value={searchTerm}
                        onChange={(e) => setSearchTerm(e.target.value)}
                    />
                    <button className="btn btn-primary" onClick={() => openModal()}>
                        + Tambah Penyakit Baru
                    </button>
                </div>

                {/* Tambah */}
                <div className="table-container">
                    <table className="disease-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Tipe</th>
                                <th>Nama Penyakit</th>
                                <th>Target Tanaman</th>
                                <th>Solusi Penanganan</th>
                                <th>Terakhir Update</th>
                                <th>Aksi</th>
                            </tr>
                        </thead>
                        <tbody>
                            {filteredDiseases.length > 0 ? (
                                filteredDiseases.map((disease) => (
                                    <tr key={disease.id}>
                                        <td>{disease.id}</td>
                                        <td><span className={`type-tag ${disease.type.toLowerCase()}`}>{disease.type}</span></td>
                                                                                <td><strong>{disease.name}</strong></td>
                                        <td>{disease.target}</td>
                                        <td className="solution-cell">{disease.solution}</td>
                                        <td>{disease.lastUpdated}</td>
                                        <td className="action-buttons">
                                            <button className="btn btn-secondary" onClick={() => openModal(disease)}>Edit</button>
                                            <button className="btn btn-danger" onClick={() => handleDelete(disease.id, disease.name)}>Hapus</button>
                                        </td>
                                    </tr>
                                ))
                            ) : (
                                <tr>
                                    <td colSpan="7" className="no-data">Data penyakit tidak ditemukan.</td>
                                </tr>
                            )}
                        </tbody>
                    </table>
                </div>

                {/* Tambah */}
                {isModalOpen && (
                    <div className="modal-backdrop">
                        <div className="modal-content">
                            <h2>{currentDisease.id ? 'Edit Data Penyakit' : 'Tambah Penyakit Baru'}</h2>
                            <form onSubmit={handleSubmit}>
                                <label>Nama Penyakit</label>
                                <input 
                                    type="text" 
                                    required
                                    value={currentDisease.name} 
                                    onChange={(e) => setCurrentDisease({...currentDisease, name: e.target.value})}
                                />
                                
                                <label>Tipe (Jamur/Virus/Bakteri/Hama)</label>
                                <input 
                                    type="text" 
                                    required
                                    value={currentDisease.type} 
                                    onChange={(e) => setCurrentDisease({...currentDisease, type: e.target.value})}
                                />
                                
                                <label>Target Tanaman</label>
                                <input 
                                    type="text" 
                                    required
                                    value={currentDisease.target} 
                                    onChange={(e) => setCurrentDisease({...currentDisease, target: e.target.value})}
                                />
                                
                                <label>Solusi Penanganan</label>
                                <textarea 
                                    required
                                    value={currentDisease.solution} 
                                    onChange={(e) => setCurrentDisease({...currentDisease, solution: e.target.value})}
                                ></textarea>
                                
                                <div className="modal-actions">
                                    <button type="button" className="btn btn-secondary" onClick={() => setIsModalOpen(false)}>Batal</button>
                                    <button type="submit" className="btn btn-primary">Simpan Data</button>
                                </div>
                            </form>
                        </div>
                    </div>
                )}
            </main>
        </div>
    );
}

export default KelolaPenyakit;