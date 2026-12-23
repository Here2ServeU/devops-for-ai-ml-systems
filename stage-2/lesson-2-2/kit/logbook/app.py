#!/usr/bin/env python3
"""The logbook: a second, tiny service. It writes down every ticket the API sorts.

POST /add   save one ticket      GET /count   how many so far?      GET /health
"""
import http.server, json
from pathlib import Path

FILE = Path("/data/tickets.jsonl")     # one JSON record per line
PORT = 9000

class H(http.server.BaseHTTPRequestHandler):
    def log_message(self, fmt, *a):
        print(f"{self.command} {self.path}", flush=True)
    def send(self, code, body):
        data = json.dumps(body).encode()
        self.send_response(code); self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(data))); self.end_headers(); self.wfile.write(data)
    def count(self):
        return len(FILE.read_text().splitlines()) if FILE.exists() else 0
    def do_GET(self):
        if self.path == "/health":
            return self.send(200, {"status": "ok"})
        if self.path == "/count":
            return self.send(200, {"tickets": self.count()})
        self.send(404, {"error": "try /health or /count"})
    def do_POST(self):
        if self.path != "/add":
            return self.send(404, {"error": "try /add"})
        ticket = json.loads(self.rfile.read(int(self.headers["Content-Length"])))
        with open(FILE, "a") as f:
            f.write(json.dumps(ticket) + "\n")
        self.send(200, {"tickets": self.count()})

if __name__ == "__main__":
    print(f"logbook open on port {PORT}, writing to {FILE}", flush=True)
    http.server.HTTPServer(("0.0.0.0", PORT), H).serve_forever()
