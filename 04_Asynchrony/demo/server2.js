import * as http from 'node:http';

const server = http.createServer((req, res) => {
  res.end('7\n');
});

server.listen(8002);
