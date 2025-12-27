function PraktikBootstrap() {
// Event klik tombol card
const handleCardClick = (title) => {
alert(`Kamu menekan tombol "Lihat Detail" di card: ${title}`);
};
return (
<>
{/* Navbar */}
<nav className="navbar navbar-expand-lg navbar-dark bg-primary">
<div className="container">
<a className="navbar-brand fw-bold" href="/">
Praktik Bootstrap
</a>
</div>
</nav>
{/* Card Section */}
<div className="container my-5">
<h4 className="text-center mb-4">Contoh Desain Card</h4>
<div className="row justify-content-center">
<div className="col-md-4 mb-4">
<div className="card shadow-sm">
<img
src="https://picsum.photos/300/200?random=1"
className="card-img-top"
alt="Minimalis"
/>
<div className="card-body">
<h5 className="card-title">Minimalis</h5>
<p className="card-text">
Desain sederhana dengan fokus pada keterbacaan.
</p>
<button
className="btn btn-primary"
onClick={() => handleCardClick("Minimalis")}
>
Lihat Detail
</button>
</div>
</div>
</div>
<div className="col-md-4 mb-4">
<div className="card shadow-sm">
<img
src="https://picsum.photos/300/200?random=2"
className="card-img-top"
alt="Modern"
/>
<div className="card-body">
<h5 className="card-title">Modern</h5>
<p className="card-text">
Gunakan desain komponen modern sesuai gaya React.
</p>
<button
className="btn btn-primary"
onClick={() => handleCardClick("Modern")}
>
Lihat Detail
</button>
</div>
</div>
</div>
<div className="col-md-4 mb-4">
<div className="card shadow-sm">
<img
src="https://picsum.photos/300/200?random=3"
className="card-img-top"
alt="Elegan"
/>
<div className="card-body">
<h5 className="card-title">Elegan</h5>
<p className="card-text">
Tampilan bersih dan profesional untuk aplikasi modern.
</p>
<button
className="btn btn-primary"
onClick={() => handleCardClick("Elegan")}
>
Lihat Detail
</button>
</div>
</div>
</div>
</div>
</div>
</>
);
}
export default PraktikBootstrap;