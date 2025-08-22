FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

# A안은 MySQL을 쓰지 않으므로 빌드용 패키지 최소화
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential pkg-config && \
    rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 아직 app이 비어 있어도 괜찮습니다. 이후 생성합니다.
COPY ./app /app

EXPOSE 8000

# 개발서버(runserver) 기준
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]

