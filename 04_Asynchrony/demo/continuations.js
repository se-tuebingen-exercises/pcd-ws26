
function add(a, b, k) {
  k(a + b);
}

function multiply(a, b, k) {
  k(a * b);
}

function multiply_add(x, k) {
  multiply(3, x, y => add(y, 5, k));
}

multiply_add(4, r => console.log(r));

