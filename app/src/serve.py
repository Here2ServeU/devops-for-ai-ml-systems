#!/usr/bin/env python3
"""Serve the model over HTTP.  GET /health   GET /ready   GET /predict?text=server+is+down
Lesson 2.2 sets ORDERS_URL, so every answer is also written in the order book."""
import http.server, json, math, os, signal, sys, urllib.parse, urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MODEL = json.loads((ROOT / "model" / "model.json").read_text())
CARD = json.loads((ROOT / "model" / "card.json").read_text())
PORT = int(os.environ.get("PORT", "8080"))
ORDERS_URL = os.environ.get("ORDERS_URL", "")

def ask_orders(path, body=None):
    """Call the order book. It must answer within 2 seconds."""
    data = None if body is None else json.dumps(body).encode()
    with urllib.request.urlopen(ORDERS_URL + path, data=data, timeout=2) as reply:
        return json.loads(reply.read())

def score(text):
    z = MODEL["bias"] + sum(MODEL["weights"].get(t, 0.0) for t in set(text.lower().split()))
    return 1 / (1 + math.exp(-max(min(z, 30), -30)))

class H(http.server.BaseHTTPRequestHandler):
    def log_message(self, fmt, *a):
        print(f"{self.command} {self.path} -> {a[1] if len(a) > 1 else ''}", flush=True)
    def send(self, code, body):
        data = json.dumps(body).encode()
        self.send_response(code); self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(data))); self.end_headers(); self.wfile.write(data)
    def do_GET(self):
        u = urllib.parse.urlparse(self.path)
        if u.path == "/health":
            return self.send(200, {"status": "ok", "model": CARD["model_sha256"], "commit": CARD["git_commit"]})
        if u.path == "/ready":
            try:
                if ORDERS_URL: ask_orders("/orders")
            except (OSError, ValueError):
                return self.send(503, {"status": "not ready", "error": f"can't reach the order book at {ORDERS_URL}"})
            return self.send(200, {"status": "ready"})
        if u.path == "/predict":
            text = urllib.parse.parse_qs(u.query).get("text", [""])[0]
            p = score(text)
            answer = {"text": text, "label": "urgent" if p >= 0.5 else "normal", "confidence": round(max(p, 1 - p), 3)}
            try:
                if ORDERS_URL: answer.update(ask_orders("/orders", answer))
            except (OSError, ValueError):
                return self.send(503, {"error": f"can't reach the order book at {ORDERS_URL}"})
            return self.send(200, answer)
        self.send(404, {"error": "try /health, /ready or /predict?text=..."})

if __name__ == "__main__":
    signal.signal(signal.SIGTERM, lambda *_: sys.exit(0))   # stop at once when Docker asks
    print(f"serving model {CARD['model_sha256']} (commit {CARD['git_commit']}) on port {PORT}", flush=True)
    http.server.HTTPServer(("0.0.0.0", PORT), H).serve_forever()
