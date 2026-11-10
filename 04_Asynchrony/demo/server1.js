import * as http from 'node:http';

const server = http.createServer((req, res) => {
  res.end('5\n');
});

server.listen(8001);
