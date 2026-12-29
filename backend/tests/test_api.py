from fastapi.testclient import TestClient

from app.main import app

client = TestClient(app)


def test_health():
    assert client.get("/health").json() == {"status": "ok"}


def test_rejects_empty_and_oversized_text():
    for text in ("", "a" * 5001):
        assert client.post("/analyse/message", json={"text": text}).status_code == 422
