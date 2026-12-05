import { createServer } from 'node:http';
const status = Number(process.argv[2] ?? 200);
const server = createServer((req, res) => {
  let body = '';
  req.on('data', (chunk) => { body += chunk; });
  req.on('end', () => {
    process.stdout.write(JSON.stringify({ method: req.method, url: req.url, contentType: req.headers['content-type'], body }) + '\n');
    res.writeHead(status).end();
  });
});
server.listen(0, '127.0.0.1', () => process.stdout.write(`listening ${server.address().port}\n`));
