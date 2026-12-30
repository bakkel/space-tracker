FROM python:3.12-slim

WORKDIR /app

# server.py fetches all external data with curl, which the slim image lacks
RUN apt-get update \
    && apt-get install -y --no-install-recommends curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir sgp4

COPY server.py .
COPY static/ static/

ENV PYTHONUNBUFFERED=1

EXPOSE 8082

CMD ["python3", "server.py"]
