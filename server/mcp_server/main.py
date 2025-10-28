from http.server import HTTPServer, BaseHTTPRequestHandler

class Health(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/health":
            self.send_response(200); self.end_headers(); self.wfile.write(b"ok")
            return
        self.send_response(200); self.end_headers(); self.wfile.write(b"EA MCP Server (CPU-only)")

if __name__ == "__main__":
    port = 8000
    httpd = HTTPServer(("0.0.0.0", port), Health)
    print(f"EA MCP Server listening on :{port}")
    httpd.serve_forever()
