FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    libexpat1 \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --upgrade pip && pip install -r requirements.txt

COPY app.py .
COPY Hasil_Klasifikasi_LULC_Kecil.tif .
COPY Update22.geojson .

EXPOSE 8060

HEALTHCHECK --interval=30s --timeout=10s --start-period=15s --retries=3 \
    CMD curl --fail http://localhost:8060/_stcore/health || exit 1

CMD ["streamlit", "run", "app.py", "--server.port=8060", "--server.address=0.0.0.0", "--server.headless=true", "--browser.gatherUsageStats=false"]
