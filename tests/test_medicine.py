from fastapi.testclient import TestClient

from app.main import app


def test_medicine():
    response = TestClient(app).get("/medicine")
    assert response.status_code == 200