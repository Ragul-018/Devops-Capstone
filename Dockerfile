FROM python:3.12-slim
WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .

RUN useradd -u 1000 appuser && mkdir /data && chown appuser /data
USER appuser

EXPOSE 5000
CMD ["python", "app.py"]
