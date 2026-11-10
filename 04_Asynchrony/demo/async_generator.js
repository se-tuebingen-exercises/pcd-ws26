
async function sleep(duration) {
  return new Promise(resolve => setTimeout(resolve, duration));
}

async function* asyncCounter() {
  for (let i = 0; i < 4; i++) {
    await sleep(1000);
    yield i;
  }
}

let generator = asyncCounter()

console.log(await generator.next())
console.log(await generator.next())
console.log(await generator.next())
console.log(await generator.next())
console.log(await generator.next())
console.log(await generator.next())

for await (let value of asyncCounter()) {
  console.log(value);
}

