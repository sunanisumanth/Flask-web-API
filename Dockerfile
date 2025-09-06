FROM python:3.11-slim

RUN useradd -m appuser
WORKDIR /app

COPY app/requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

COPY app /app

USER appuser
EXPOSE 5000
ENV APP_VERSION=0.1.0

CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]
