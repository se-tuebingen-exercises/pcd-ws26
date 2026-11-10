
let A = await fetch('http://localhost:8001');
let a = parseInt(await A.text());

let B = await fetch('http://localhost:8002');
let b = parseInt(await B.text());

console.log(a + b);

