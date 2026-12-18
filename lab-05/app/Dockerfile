FROM python:3.12-slim AS builder
WORKDIR /build
COPY requirements.txt .
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

FROM python:3.12-slim
WORKDIR /app

RUN useradd -u 1001 appuser

COPY --from=builder /install /usr/local
COPY app.py .

ARG GIT_SHA=unknown
ENV GIT_SHA=${GIT_SHA} \
    PYTHONUNBUFFERED=1

USER appuser
EXPOSE 8080
CMD ["python", "app.py"]
