from http.server import BaseHTTPRequestHandler, HTTPServer
from pathlib import Path
class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        path = Path("/data/visits")
        path.parent.mkdir(parents=True, exist_ok=True)
        count = int(path.read_text()) + 1 if path.exists() else 1
        path.write_text(str(count))
        self.send_response(200)
        self.end_headers()
        self.wfile.write(f"Development service visits: {count}\n".encode())
HTTPServer(("0.0.0.0", 8000), Handler).serve_forever()
