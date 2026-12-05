const realFetch = globalThis.fetch;
const target = process.env.LOCAL_HOOK;
globalThis.fetch = (url, init) => {
  process.stderr.write(`intercepted ${url} -> ${target}\n`);
  return realFetch(target, init);
};
