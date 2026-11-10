
setTimeout(() => console.log('A done'), 1000);
setTimeout(() => console.log('B done'), 2000);


setTimeout(() => {
  console.log('A done');
  setTimeout(() => {
    console.log('B done');
  }, 2000);
}, 1000);

