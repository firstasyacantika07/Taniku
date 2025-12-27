import logo from './logo.svg';
import { BrowserRouter as Router, Route, Routes } from 'react-router-dom';
import AdminDashboard from './pages/admindashboard.jsx';
import Login from './pages/login.jsx';
import Register from './pages/register.jsx';
import AdminSidebar from './pages/adminsidebar.jsx';
import KelolaPengguna from './pages/kelolapengguna.jsx';
import KelolaPenyakit from './pages/kelolapenyakit.jsx';
import ModerasiForum from './pages/moderasiforum.jsx';
import LaporanHamadanPenyakit from './pages/laporanhamadanpenyakit.jsx';
import IotMonitor from './pages/iotmonitor.jsx';
import KelolaCuaca from './pages/kelolacuaca.jsx';
import KelolaWilayah from './pages/kelolawilayah.jsx';
import KelolaPrediksi from './pages/kelolaprediksi.jsx';
import Report from './pages/report.jsx';


function App() {
  return (
    <Router>
      <div>
        <Routes>
          <Route path='/' element={<AdminDashboard />} />
          <Route path='login' element={<Login />} />
          <Route path='register' element={<Register />} />
          <Route path='sidebaradmin' element={<AdminSidebar />} />
          <Route path='kelolapengguna' element={<KelolaPengguna />} />
          <Route path='kelolapenyakit' element={<KelolaPenyakit />} />
          <Route path='moderasiforum' element={<ModerasiForum />} />
          <Route path='laporanhamadanpenyakit' element={<LaporanHamadanPenyakit />} />
          <Route path='iotmonitor' element={<IotMonitor />} />
          <Route path='kelolacuaca' element={<KelolaCuaca />} />
          <Route path='kelolawilayah' element={<KelolaWilayah />} />
          <Route path='kelolaprediksi' element={<KelolaPrediksi/>}/>
          <Route path='report' element={<Report />} />
        </Routes>
    </div>
    </Router>
    
  );
}

export default App;
