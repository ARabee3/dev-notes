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
