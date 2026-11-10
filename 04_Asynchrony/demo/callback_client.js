import * as http from 'node:http';

http.get('http://localhost:8001', (A) => {
  A.once('data', (chunk) => {
    let a = parseInt(chunk)
    http.get('http://localhost:8002', (B) => {
      B.once('data', (chunk) => {
        let b = parseInt(chunk)
        console.log(a + b);
      });
    });
  });
});

// let a, b;
// let count = 0;

// http.get('http://localhost:8001', A => {
//   A.once('data', chunk => {
//     a = parseInt(chunk);
//     count++;
//     if (count === 2) console.log(a + b);
//   });
// });

// http.get('http://localhost:8002', B => {
//   B.once('data', chunk => {
//     b = parseInt(chunk);
//     count++;
//     if (count === 2) console.log(a + b);
//   });
// });

