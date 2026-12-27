const http = require('http');
const fs = require('fs');
const path = require('path');

const port = Number(process.env.PORT || process.env.npm_config_port || 3000);
const root = __dirname;

const server = http.createServer((req, res) => {
  const requested = req.url === '/' ? '/index.html' : req.url.split('?')[0];
  const filePath = path.resolve(root, '.' + requested);
  if (!filePath.startsWith(root)) {
    res.writeHead(403);
    res.end('Forbidden');
    return;
  }
  fs.readFile(filePath, (error, data) => {
    if (error) {
      res.writeHead(404);
      res.end('Not found');
      return;
    }
    const type = filePath.endsWith('.html') ? 'text/html; charset=utf-8' :
      filePath.endsWith('.js') ? 'text/javascript; charset=utf-8' :
      filePath.endsWith('.css') ? 'text/css; charset=utf-8' :
      filePath.endsWith('.svg') ? 'image/svg+xml' :
      filePath.endsWith('.png') ? 'image/png' :
      filePath.endsWith('.jpg') || filePath.endsWith('.jpeg') ? 'image/jpeg' : 'application/octet-stream';
    res.writeHead(200, { 'Content-Type': type, 'Cache-Control': 'no-store' });
    res.end(data);
  });
});

server.listen(port, '0.0.0.0', () => {
  console.log(`Cartoon Car Workshop running at http://0.0.0.0:${port}`);
});
