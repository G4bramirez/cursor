import { useNavigate } from 'react-router-dom';
import { useAuth } from '../contexts/AuthContext';
import './Dashboard.css';

const Dashboard = () => {
  const { user, logout } = useAuth();
  const navigate = useNavigate();

  const handleLogout = () => {
    logout();
    navigate('/login');
  };

  return (
    <div className="dashboard-container">
      <div className="dashboard-card">
        <h1>Bem-vindo, {user?.nome}!</h1>
        <div className="user-info">
          <p><strong>ID:</strong> {user?.id}</p>
          <p><strong>Nome:</strong> {user?.nome}</p>
          <p><strong>E-mail:</strong> {user?.email}</p>
        </div>
        <button onClick={handleLogout} className="btn-secondary">
          Sair
        </button>
      </div>
    </div>
  );
};

export default Dashboard;




