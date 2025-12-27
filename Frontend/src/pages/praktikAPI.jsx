import React, { useState, useEffect, useCallback } from "react";
import axios from "axios";
import "bootstrap/dist/css/bootstrap.min.css";

// Komponen utama untuk mempraktikkan penggunaan API wilayah Indonesia
function PraktikAPI() {
  const API_KEY = process.env.REACT_APP_API_KEY;

  // State untuk menyimpan data wilayah
  const [provinsi, setProvinsi] = useState([]);
  const [kabupaten, setKabupaten] = useState([]);
  const [kecamatan, setKecamatan] = useState([]);

  // State untuk menyimpan ID wilayah yang dipilih
  const [selectedProv, setSelectedProv] = useState("");
  const [selectedKab, setSelectedKab] = useState("");
  const [selectedKec, setSelectedKec] = useState("");

  // State untuk UI/feedback
  const [loading, setLoading] = useState(false);
  const [respon, setRespon] = useState("");

  // Mengambil daftar provinsi saat komponen dimuat
  useEffect(() => {
    // Memastikan API_KEY tersedia sebelum fetch
    if (!API_KEY) {
      console.error("API_KEY tidak ditemukan. Pastikan .env dikonfigurasi dengan benar.");
      return;
    }

    const fetchProvinsi = async () => {
      setLoading(true);
      try {
        const res = await axios.get(
          `https://api.binderbyte.com/wilayah/provinsi?api_key=${API_KEY}`
        );
        setProvinsi(res.data.value);
      } catch (err) {
        console.error("Gagal mengambil data provinsi:", err);
      } finally {
        setLoading(false);
      }
    };

    fetchProvinsi();
  }, [API_KEY]); // Dependency array memastikan ini hanya berjalan saat API_KEY berubah (atau sekali saat mount)

  // Mengambil daftar kabupaten berdasarkan provinsi yang dipilih
  const handleProvChange = async (e) => {
    const idProv = e.target.value;
    setSelectedProv(idProv);
    
    // Reset state wilayah yang lebih rendah
    setSelectedKab("");
    setSelectedKec("");
    setKabupaten([]);
    setKecamatan([]);
    setRespon("");

    if (!idProv) return;

    try {
      const res = await axios.get(
        `https://api.binderbyte.com/wilayah/kabupaten?api_key=${API_KEY}&id_provinsi=${idProv}`
      );
      setKabupaten(res.data.value);
    } catch (err) {
      console.error("Gagal mengambil data kabupaten:", err);
    }
  };

  // Mengambil daftar kecamatan berdasarkan kabupaten yang dipilih
  const handleKabChange = async (e) => {
    const idKab = e.target.value;
    setSelectedKab(idKab);
    
    // Reset state wilayah yang lebih rendah
    setSelectedKec("");
    setKecamatan([]);
    setRespon("");

    if (!idKab) return;

    try {
      const res = await axios.get(
        `https://api.binderbyte.com/wilayah/kecamatan?api_key=${API_KEY}&id_kabupaten=${idKab}`
      );
      setKecamatan(res.data.value);
    } catch (err) {
      console.error("Gagal mengambil data kecamatan:", err);
    }
  };

  // Menangani perubahan pilihan kecamatan
  const handleKecChange = (e) => {
    setSelectedKec(e.target.value);
    setRespon(""); // Hapus respons sebelumnya saat pilihan diubah
  };

  // Menangani tombol konfirmasi untuk menampilkan lokasi yang dipilih
  const handleConfirm = () => {
    // Mencari nama dari ID yang dipilih
    const prov = provinsi.find((p) => p.id === selectedProv)?.name || "Provinsi Tidak Diketahui";
    const kab = kabupaten.find((k) => k.id === selectedKab)?.name || "Kabupaten Tidak Diketahui";
    const kec = kecamatan.find((k) => k.id === selectedKec)?.name || "Kecamatan Tidak Diketahui";

    setRespon(`Anda telah memilih lokasi: ${prov} / ${kab} / ${kec}`);
  };

  return (
    <div className="container py-5">
      <h2 className="text-center mb-4 text-primary">Pemilihan Wilayah (API Binderbyte)</h2>
      
      {loading && <p className="text-center text-muted">Memuat data provinsi...</p>}
      
      <div className="card shadow-sm p-4">
        {/* Pilih Provinsi */}
        <div className="mb-3">
          <label className="form-label fw-semibold">Pilih Provinsi:</label>
          <select
            className="form-select"
            value={selectedProv}
            onChange={handleProvChange}
            disabled={loading} // Disable saat memuat data provinsi
          >
            <option value="">-- Pilih Provinsi --</option>
            {provinsi.map((p) => (
              <option key={p.id} value={p.id}>
                {p.name}
              </option>
            ))}
          </select>
        </div>

        {/* Pilih Kabupaten/Kota */}
        <div className="mb-3">
          <label className="form-label fw-semibold">Pilih Kabupaten/Kota:</label>
          <select
            className="form-select"
            value={selectedKab}
            onChange={handleKabChange}
            disabled={!selectedProv} // Disable jika provinsi belum dipilih
          >
            <option value="">-- Pilih Kabupaten/Kota --</option>
            {kabupaten.map((k) => (
              <option key={k.id} value={k.id}>
                {k.name}
              </option>
            ))}
          </select>
        </div>

        {/* Pilih Kecamatan */}
        <div className="mb-3">
          <label className="form-label fw-semibold">Pilih Kecamatan:</label>
          <select
            className="form-select"
            value={selectedKec}
            onChange={handleKecChange}
            disabled={!selectedKab} // Disable jika kabupaten belum dipilih
          >
            <option value="">-- Pilih Kecamatan --</option>
            {kecamatan.map((kec) => (
              <option key={kec.id} value={kec.id}>
                {kec.name}
              </option>
            ))}
          </select>
        </div>

        {/* Tombol Konfirmasi */}
        <button
          className="btn btn-primary w-100 mt-2"
          onClick={handleConfirm}
          // Disable jika salah satu pilihan belum lengkap
          disabled={!selectedProv || !selectedKab || !selectedKec} 
        >
          Konfirmasi Lokasi
        </button>

        {/* Tampilkan Respon/Hasil Pilihan */}
        {respon && (
          <div className="alert alert-success mt-3" role="alert">
            {respon}
          </div>
        )}
      </div>
    </div>
  );
}

export default PraktikAPI;