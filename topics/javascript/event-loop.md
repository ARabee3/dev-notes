# event-loop

> Area: javascript · Date: 2026-12-22

**In one line:** how javascript handles asynchronous tasks

## How it works

**Microtasks**
- Async Tasks need proper management so that there is an internal queue referred as “Microtask queue”.
- So when a promise is ready, its .then,catch,finally are put into the queue waiting for JavaScript engine to be free from the current code, it takes a task from the queue and executes it.
- 
**Mental model**

**Macrotasks**

**Node.js**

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
- https://javascript.info/microtask-queue
