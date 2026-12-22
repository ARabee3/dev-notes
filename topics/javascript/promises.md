# promises

> Area: javascript · Date: 2026-12-22

**In one line:** A promise is an object that stands for a result that isn't ready yet, and `.then` lets me say what to do when it arrives.

## How it works

**Basics**

- 3 states: `pending` → `fulfilled` (has a value) or `rejected` (has an error). It settles once and never changes after that.
- The function I pass to `new Promise(...)` is the executor. It runs immediately, and I call `resolve(value)` or `reject(error)` inside it.
- `.then(fn)` handles success, `.catch(fn)` handles failure, `.finally(fn)` is cleanup that runs either way.

```js
const wait = (ms, value) =>
  new Promise((resolve) => setTimeout(() => resolve(value), ms));

wait(100, "token")
  .then((t) => console.log("got", t)) // got token
  .catch((err) => console.log("failed", err.message))
  .finally(() => console.log("hide spinner")); // hide spinner
```

**Chaining**

- Every `.then` returns a **new** promise. That is the whole reason chaining works.
- What I return from a `.then` decides what the next one gets:

| I return... | The next `.then`... |
| --- | --- |
| a normal value | gets it right away |
| a promise | waits for it, then gets its result |
| nothing | gets `undefined` and doesn't wait |

- An error anywhere skips the remaining `.then`s and goes to the nearest `.catch` below it.

```js
const createToken = (user) => wait(50, `${user}-token`);
const saveToken = (token) => wait(50, { id: 1, token });

createToken("ahmed")
  .then((token) => saveToken(token)) // returns a promise → chain waits
  .then((row) => row.id) // returns a value → passed on
  .then((id) => console.log("saved row", id)) // saved row 1
  .catch((err) => console.log(err.message)); // catches any step above
```
**Error Handling**
- We can use .catch() and it is doesn’t have to be immediate it can appear after .then
- the most common place to put it is the latest in the chain
- it works with the same methodology of the normal error handling (multiple try/single catch to handle errors in all of them)
- Errors can re-thrown if we just won’t handle them ex:
- ```js
	new Promise((resolve, reject) => {
  		throw new Error("Whoops!");
	}).catch(function(error) { // (*)

  	if (error instanceof URIError) {
    	// handle it
  	} else {
    	alert("Can't handle such error");
    	throw error; // throwing this or another 							error jumps to the next catch
  	}

	}).then(function() {
  	/* doesn't run here */
	}).catch(error => { // (**)
  	alert(`The unknown error has occurred: ${error}`);
  // don't return anything => execution goes the normal way
	});```

**Promise API**
- 6 Static Methods in Promise class.
- **Promise.all** → takes an iterable and returns a new promise	resolves when all listed promises are resolved, ex: fetching several URLs together, a detailed example in Playground.
- **Promise.allSettled** → just waits for all promises to settle, regardless of the result. The resulting array has:
  - {status:"fulfilled", value:result} for successful responses,
  - {status:"rejected", reason:error} for errors.
- **Promise.race** → similar to Promise.all, but waits only for the first settled promise and gets its result(or error) and any other promise is ignored.
- **Promise.any** → similar to Promis.race, but waits only for the first fulfilled promise and gets its result
- **Promise.reolve/reject** → creates a resolved or rejected promise.. rarely used in modern code
## Gotchas

- **Forgetting `return` inside `{ }`.** The next `.then` gets `undefined` and runs too early. `x => save(x)` returns by itself, `x => { save(x) }` doesn't.
- **Many `.then`s on the same promise is not a chain.** They all get the same original value:

```js
const p = Promise.resolve(1);

p.then((n) => n + 1);
p.then((n) => console.log("branch:", n)); // branch: 1

p.then((n) => n + 1).then((n) => console.log("chain:", n)); // chain: 2
```

- The executor is synchronous, but `.then` callbacks always run later, even if the promise is already resolved:

```js
console.log("A");
new Promise((resolve) => {
  console.log("B");
  resolve();
}).then(() => console.log("D"));
console.log("C");
// A B C D
```

- Only the first `resolve`/`reject` counts, later calls are ignored.
- `.finally` receives no value. It passes the result (or error) through to the next step.
- Nesting `.then` inside `.then` works, but it brings back callback hell. Return the promise and keep the chain flat.

- if one promise rejects Promise.all immediately rejects, the other promises results are ignored, but they will keep executing.
- What if all promises are rejected in Promise.any()? the returned promise is rejected with AggregateError – a special error object that stores all promise errors in its errors property.
## Interview questions

<details><summary>Q1: Why can we chain <code>.then</code> calls?</summary>

A: Because each `.then` returns a new promise, which settles with whatever its callback returns. If the callback returns a promise, the chain waits for that one first.

</details>

<details><summary>Q2: What happens if I forget to return a promise inside a <code>.then</code>?</summary>

A: The async work still starts, but the chain doesn't wait for it. The next `.then` runs with `undefined`, and if that work fails, the chain's `.catch` won't see the error.

</details>

<details><summary>Q3: What's the difference between <code>p.then(a).then(b)</code> and <code>p.then(a); p.then(b)</code>?</summary>

A: In the first, `b` runs after `a` and gets `a`'s result. In the second, `a` and `b` are independent and both get `p`'s result.

</details>

<details><summary>Q4: What does this print? <code>Promise.resolve(1).then(n => { n + 1 }).then(console.log)</code></summary>

A: `undefined`, because the arrow function has `{ }` and no `return`.

</details>

## Links

- https://javascript.info/promise-basics
- https://javascript.info/promise-chaining
- https://javascript.info/promise-error-handling