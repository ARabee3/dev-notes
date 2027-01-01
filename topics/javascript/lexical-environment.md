# lexical environment

> Area: javascript · Date: 2026-12-25

**In one line:** the place where all the variables of a scope are stored

## How it works

**Hoisting**
- This is how hoisting actually works under the hood: when the lexical env is created, it is populated with all the declared variables before any code runs.
- With let/const they start as `<uninitialized>`. When execution reaches the declaration they get their value, or `undefined` if there is no value (`let a;`).

**What's inside it**
- **Environment record** → an object that stores all the local variables as its properties.
- **Outer reference** → a reference to the outer lexical environment.

## Closures

**In one line:** a closure is a function + the lexical environment it was created in.

- Every function stores a hidden link (`[[Environment]]`) to the environment where it was **created**, not where it's called. So every JS function is a closure.
- **Why variables survive:** the outer function finishes, but the inner function still links to its environment, so it isn't garbage collected.
- **New call = new environment:** each call of the outer function creates its own separate variables.
- It keeps the **variable itself**, not a copy of its value.

```js
function makeCounter() {
  let count = 0;
  return () => ++count;
}

const a = makeCounter(); // a → its own { count }
const b = makeCounter(); // b → a different { count }

a(); // 1
a(); // 2
b(); // 1
```

## Gotchas
-

## Interview questions
<details><summary>Q1:</summary>

A:
</details>

<details><summary>Q2:</summary>

A:
</details>

## Links
-
