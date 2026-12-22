# garbage collection

> Area: javascript · Date: 2026-12-08

**In one line:** Garbage Collection is clearing the unused objects (unreferenced) to optimize the memory.

## How it works

- Through Mark and Sweep Algorithm, it marks the roots, and visits thier referenced children and marks them etc.. and it keeps doing that until all objects are checked. after that it removes all the unmarked objects which obviously unreferenced.

## Gotchas

- Mark and Sweep algorithm has several optimization such as:
  1- Generational collection , 2- Idle-time collection.

## Links

- https://javascript.info/garbage-collection
