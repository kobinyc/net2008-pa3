FROM python:3.12-slim

WORKDIR /app

RUN groupadd --system app && \
    useradd --system --gid app app && \
    mkdir -p /out && \
    chown -R app:app /app /out

COPY --chown=app:app logsum.py .

USER app

ENTRYPOINT ["python", "logsum.py"]
