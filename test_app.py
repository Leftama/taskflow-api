import pytest
from app import app

@pytest.fixture
def client():
    app.config["TESTING"] = True
    with app.test_client() as client:
        yield client

def test_root_not_found(client):
    """Verifica que una ruta inexistente devuelva 404"""
    response = client.get("/ruta-que-no-existe")
    assert response.status_code == 404

def test_health_endpoint_structure(client):
    """Verifica que /health responda con JSON (200 si hay DB, 500 si no)"""
    response = client.get("/health")
    assert response.status_code in [200, 500]
    data = response.get_json()
    assert "status" in data
