import { useEffect, useState } from 'react'
import './App.css'

const API_URL = import.meta.env.VITE_API_URL ?? 'http://localhost:8080'

function App() {
  const [message, setMessage] = useState('Chargement...')

  useEffect(() => {
    fetch(`${API_URL}/api/hello`)
      .then((res) => res.json())
      .then((data) => setMessage(data.message))
      .catch(() => setMessage('Backend injoignable'))
  }, [])

  return (
    <div className="card">
      <h1>Infra Terraform + Ansible</h1>
      <p>{message}</p>
    </div>
  )
}

export default App
