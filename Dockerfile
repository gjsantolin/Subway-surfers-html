FROM python:3.13-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl unzip \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN curl --fail --location --retry 4 --retry-delay 2 \
      "https://github.com/gjsantolin/Subway-surfers-html/releases/download/SubwaySurfers/multiSurferszip" \
      --output /tmp/subway-surfers.zip \
    && echo "2691a5c951520b5a498a6a685f83922bf341cebaef30c26b5bec437f2e4035e0  /tmp/subway-surfers.zip" | sha256sum --check - \
    && unzip -q /tmp/subway-surfers.zip -d /app \
    && rm /tmp/subway-surfers.zip

ENV PYTHONUNBUFFERED=1
EXPOSE 8000

CMD ["sh", "-c", "python server.py --host 0.0.0.0 --port ${PORT:-8000}"]
