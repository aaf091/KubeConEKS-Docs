FROM python:3.10-slim
WORKDIR /app
COPY app/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app/ .
ENV PYTHONUNBUFFERED=1
# The starter uses app.run in app.py; gunicorn also works and is nicer in K8s:
CMD ["gunicorn", "-b", "0.0.0.0:5000", "app:app"]