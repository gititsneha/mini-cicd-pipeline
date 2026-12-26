
from app.app import app

def test_home_page():
    client = app.test_client()

    response = client.get("/")

    assert response.status_code == 200
    assert response.json["status"] == "success"
    assert response.json["message"] == "Hello! My CI/CD pipeline is working!"
