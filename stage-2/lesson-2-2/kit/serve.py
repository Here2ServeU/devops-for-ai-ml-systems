#!/usr/bin/env python3
"""Serve the model over HTTP.  GET /health   GET /predict?text=server+is+down   GET /count"""
import http.server, json, math, os, urllib.parse, urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MODEL = json.loads((ROOT / "model" / "model.json").read_text())
CARD = json.loads((ROOT / "model" / "card.json").read_text())
PORT = int(os.environ.get("PORT", "8080"))
LOGBOOK = os.environ.get("LOGBOOK_URL", "")     # where the second service lives. Empty: work alone

def score(text):
    z = MODEL["bias"] + sum(MODEL["weights"].get(t, 0.0) for t in set(text.lower().split()))
    return 1 / (1 + math.exp(-max(min(z, 30), -30)))

def ask_logbook(path, body=None):
    """Call the logbook service. Returns its answer, or None if it can't be reached."""
    try:
        data = json.dumps(body).encode() if body else None
        with urllib.request.urlopen(urllib.request.Request(LOGBOOK + path, data), timeout=3) as reply:
            return json.load(reply)
    except OSError as problem:
        print(f"can't reach the logbook at {LOGBOOK}: {problem}", flush=True)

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
        if u.path == "/predict":
            text = urllib.parse.parse_qs(u.query).get("text", [""])[0]
            p = score(text)
            answer = {"text": text, "label": "urgent" if p >= 0.5 else "normal", "confidence": round(max(p, 1 - p), 3)}
            if LOGBOOK:
                answer["saved"] = ask_logbook("/add", answer) is not None
            return self.send(200, answer)
        if u.path == "/count":
            found = ask_logbook("/count") if LOGBOOK else None
            return self.send(200 if found else 503, found or {"error": "no logbook"})
        self.send(404, {"error": "try /health, /predict?text=... or /count"})

if __name__ == "__main__":
    print(f"serving model {CARD['model_sha256']} (commit {CARD['git_commit']}) on port {PORT}", flush=True)
    http.server.HTTPServer(("0.0.0.0", PORT), H).serve_forever()
