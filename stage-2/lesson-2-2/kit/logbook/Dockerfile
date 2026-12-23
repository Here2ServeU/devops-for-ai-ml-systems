# The logbook's box: one file, a normal user, and a folder that user may write to.
FROM python:3.12-slim
WORKDIR /app
COPY app.py .
RUN useradd --create-home appuser && mkdir /data && chown appuser /data
USER appuser
EXPOSE 9000
CMD ["python3", "app.py"]
