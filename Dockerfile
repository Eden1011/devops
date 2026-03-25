FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --upgrade "jaraco.context==6.1.0" "wheel==0.46.2" && \
    pip install -r requirements.txt
COPY . .
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
