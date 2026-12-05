const url = process.argv[2];
try {
  await fetch(url);
} catch (error) {
  console.log('message', error.message, 'cause', error.cause?.code);
}
