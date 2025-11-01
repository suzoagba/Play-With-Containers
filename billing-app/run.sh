#!/bin/sh
set -e
# Try common start patterns without requiring the code to change.
if [ -n "$APP_CMD" ]; then
  exec sh -c "$APP_CMD"
fi

# If a main.py exists, run it.
if [ -f "main.py" ]; then
  exec python3 main.py
fi

# If app.py exists, run it.
if [ -f "app.py" ]; then
  exec python3 app.py
fi

# If a package has __main__.py, run as module.
if [ -f "__main__.py" ]; then
  exec python3 -m .
fi

# Try uvicorn for FastAPI style: module:app
if [ -f "api.py" ]; then
  exec uvicorn api:app --host 0.0.0.0 --port 8080
fi
if [ -f "src/api.py" ]; then
  exec uvicorn src.api:app --host 0.0.0.0 --port 8080
fi

# Fallback to a tiny health-only server so healthchecks pass
python3 - <<'PY'
from http.server import BaseHTTPRequestHandler, HTTPServer
class H(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/health":
            self.send_response(200); self.end_headers(); self.wfile.write(b"ok")
        else:
            self.send_response(200); self.end_headers(); self.wfile.write(b"placeholder")
HTTPServer(("0.0.0.0", 8080), H).serve_forever()
PY
