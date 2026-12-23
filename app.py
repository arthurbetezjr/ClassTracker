# Entry point. The web server (gunicorn, see Dockerfile) and `flask run` both look for `app` here.
from classtracker import create_app

app = create_app()
