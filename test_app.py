import os
import tempfile

os.environ["DATA_DIR"] = tempfile.mkdtemp()

from app import app


def test_home_page():
    response = app.test_client().get("/")
    assert response.status_code == 200
    assert "Visits: 1" in response.get_data(as_text=True)

