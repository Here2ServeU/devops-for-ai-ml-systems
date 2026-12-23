#!/usr/bin/env python3
"""The order book: writes down every answer the model gives.
GET /health   GET /orders (how many so far?)   POST /orders (add one)"""
import http.server, json, os, signal, sys
from pathlib import Path

BOOK = Path(os.environ.get("BOOK", "/data/orders.jsonl"))
PORT = int(os.environ.get("PORT", "8080"))

def count():
    return len(BOOK.read_text().splitlines()) if BOOK.exists() else 0

class H(http.server.BaseHTTPRequestHandler):
    def log_message(self, fmt, *a):
        if self.path != "/health":
            print(f"{self.command} {self.path} -> {a[1] if len(a) > 1 else ''}", flush=True)
    def send(self, code, body):
        data = json.dumps(body).encode()
        self.send_response(code); self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(data))); self.end_headers(); self.wfile.write(data)
    def do_GET(self):
        if self.path == "/health":
            return self.send(200, {"status": "ok"})
        if self.path == "/orders":
            return self.send(200, {"orders": count()})
        self.send(404, {"error": "try /health or /orders"})
    def do_POST(self):
        if self.path != "/orders":
            return self.send(404, {"error": "try /orders"})
        try:
            order = json.loads(self.rfile.read(int(self.headers.get("Content-Length", 0))))
        except ValueError:
            return self.send(400, {"error": "send JSON"})
        with BOOK.open("a") as f:
            f.write(json.dumps(order) + "\n")
        self.send(201, {"order": count()})

if __name__ == "__main__":
    signal.signal(signal.SIGTERM, lambda *_: sys.exit(0))   # stop at once when Docker asks
    print(f"order book open on port {PORT}, {count()} orders so far", flush=True)
    http.server.HTTPServer(("0.0.0.0", PORT), H).serve_forever()
