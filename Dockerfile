# ClassTracker's Docker image. Built by .github/workflows/deploy.yml, never on the server.
# No secret is needed or kept here: DATABASE_URL and SECRET_KEY come from the server's
# classtracker.env when the container starts.

FROM python:3.12-slim
# SECURE_COOKIES: the login cookie is sent over HTTPS only (Vercel used to switch this on).
ENV PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1 SECURE_COOKIES=1
WORKDIR /app
COPY requirements.txt requirements-server.txt ./
RUN pip install --no-cache-dir -r requirements-server.txt
COPY app.py ./
COPY classtracker ./classtracker
RUN useradd --system --no-create-home app
USER app
EXPOSE 8000
# One process with 8 threads: enough for a class, and light on memory. --forwarded-allow-ips: the
# container is reachable only through our own Caddy, which says whether the visitor used HTTPS.
# --timeout: the start checks the tables, which is slow when the database is far away.
CMD ["gunicorn", "app:app", "--bind", "0.0.0.0:8000", "--worker-class", "gthread", "--workers", "1", "--threads", "8", "--timeout", "90", "--forwarded-allow-ips", "*", "--worker-tmp-dir", "/dev/shm"]
