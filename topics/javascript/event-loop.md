# event-loop

> Area: javascript · Date: 2026-12-22

**In one line:** how javascript handles asynchronous tasks

## How it works

**Microtasks**
- Async Tasks need proper management so that there is an internal queue referred as “Microtask queue”.
- So when a promise is ready, its .then,catch,finally are put into the queue waiting for JavaScript engine to be free from the current code, it takes a task from the queue and executes it.
- 
**Event Loop**
- Very simple concept, endless loop where JavaScript engine waits for tasks, executes them then sleeps waiting for more tasks.
- It may happen that task comes while the engine is busy, then it is enqueued into a “macrotask queue”.
- Rendering never happens while the engine executes a task. It doesn’t matter if the task takes a long time. Changes to the DOM are painted only after the task is complete.
- An important use case at the reference link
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
- https://javascript.info/event-loop
