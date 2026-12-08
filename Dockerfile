
FROM python:3.12-slim

WORKDIR /app

# Update installed Debian packages
RUN apt-get update \
    && apt-get upgrade -y \
    && rm -rf /var/lib/apt/lists/*

# Create non-root user
RUN useradd --create-home appuser

COPY app.py .

USER appuser

CMD ["python", "app.py"]

