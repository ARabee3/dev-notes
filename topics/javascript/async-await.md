# async-await

> Area: javascript · Date: 2026-12-22

**In one line:** special syntax of Promises

## How it works

**async keyword**
- Async keyword tells that this function returns a promise: 
```js
async function f() {
  return 1;
} 
```
- This means that this function f() returns a resolved promise with result 1
- To summarize async ensures that the function returns a promise.

**await keyword**
- Await works only inside async functions
- It makes JavaScript wait until that promise settles and returns its result.
- Let’s emphasize: await literally suspends the function execution until the promise settles, and then resumes it with the promise result. That doesn’t cost any CPU resources, because the JavaScript engine can do other jobs in the meantime: execute other scripts, handle events, etc.
- It’s just a more elegant syntax of getting the promise result than promise.then. And, it’s easier to read and write.
---
- We use try/catch blocks not .catch most of the time
- We can use it with Promise.all()

