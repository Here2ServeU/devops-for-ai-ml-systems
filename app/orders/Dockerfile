# The order book's box: one file of code, and one folder it may write to.
FROM python:3.12-slim
WORKDIR /app
COPY orders.py .
RUN useradd --create-home appuser && mkdir /data && chown appuser /data
USER appuser
HEALTHCHECK --interval=5s --timeout=3s CMD python3 -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8080/health')"
CMD ["python3", "orders.py"]
