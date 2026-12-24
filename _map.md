# Map: what interviews ask

Tick an item when I can explain it out loud in under 2 minutes, without notes.
Quiz first; anything I miss goes in the shaky list below.

## Shaky list (re-test every morning, remove when solid)

| Added | Area | Item | One-line note |
| --- | --- | --- | --- |
|  |  |  |  |

---

## JavaScript
- [x] Event loop: call stack, microtask vs macrotask queues, predicting output order
- [x] Promises: chaining, `all` / `allSettled` / `race` / `any`, async error handling
- [ ] Closures: practical uses, the loop + `var` bug, memory leaks
- [ ] `this`: the four binding rules, arrow functions, `bind` / `call` / `apply`
- [ ] Prototype chain, `class` as syntax over prototypes, inheritance
- [ ] `==` vs `===`, hoisting and TDZ, shallow vs deep copy, `map` / `filter` / `reduce`
- [ ] Garbage collection (mark and sweep, generational) — see `topics/javascript/garbage-collection.md`

## TypeScript
- [ ] Generics with constraints, narrowing and type guards, discriminated unions
- [ ] `Partial`, `Pick`, `Omit`, `Record`, `ReturnType`, `keyof` / `typeof`
- [ ] `interface` vs `type`, `unknown` vs `any` vs `never`

## HTML, CSS and the browser
- [ ] Semantic HTML, accessibility basics (labels, alt text, ARIA only when needed)
- [ ] Box model, specificity, positioning, stacking context, flexbox vs grid, responsive units
- [ ] Event bubbling and delegation, critical rendering path, reflow vs repaint
- [ ] Cookies vs localStorage vs sessionStorage, CORS, XSS and CSRF

## Node and backend
- [ ] How Node handles 10k connections, libuv thread pool, streams and backpressure
- [ ] Middleware flow, JWT vs sessions, refresh tokens, password hashing
- [ ] REST design, status codes, idempotency, pagination, validation, central error handling
- [ ] NestJS request lifecycle: middleware → guards → interceptors → pipes → handler

## SQL and databases
- [ ] Normalization to 3NF, join types, `GROUP BY` / `HAVING`, window functions
- [ ] Indexes (B-tree, composite, when they aren't used), reading `EXPLAIN`
- [ ] ACID, isolation levels, locking, N+1, SQL vs NoSQL

## OS
- [ ] Process vs thread, context switching
- [ ] Race condition, mutex vs semaphore, the four deadlock conditions
- [ ] Stack vs heap, virtual memory and paging
- [ ] Scheduling, system calls, blocking vs non-blocking I/O

## Networking
- [ ] TCP handshake, TCP vs UDP, DNS lookup, TLS handshake
- [ ] HTTP/1.1 vs 2, HTTP caching headers, WebSockets
- [ ] The full "what happens when you type a URL" story

## React and Next.js
- [ ] Virtual DOM and reconciliation, keys, re-render triggers, `useEffect` deps and cleanup
- [ ] `useMemo` / `useCallback` / `React.memo`, lifting state vs context vs a store
- [ ] Server vs client components, SSR / SSG / ISR and when to use each

## System design
- [ ] Vertical vs horizontal scaling, load balancers, caching layers
- [ ] Replication, sharding, read replicas, message queues
- [ ] Designs done out loud: URL shortener · rate limiter · notifications · job board · chat

## .NET
- [ ] async/await and `Task`, LINQ, generics
- [ ] DI lifetimes: singleton, scoped, transient
- [ ] Middleware pipeline, controllers vs minimal APIs, EF Core tracking and migrations

## Angular
- [ ] Change detection and signals, DI, observables vs promises, lazy-loaded routes

## Laravel
- [ ] Request lifecycle, Eloquent relationships and eager loading, Sanctum auth

## AWS and Docker
- [ ] IAM roles vs users, EC2 vs Lambda vs ECS, S3, RDS, VPC public and private subnets
- [ ] Image vs container, layers, multi-stage builds, compose

## DSA patterns (tick when I solve 2 mediums without hints)
- [ ] Arrays and hashing
- [ ] Two pointers
- [ ] Sliding window
- [ ] Stack
- [ ] Binary search
- [ ] Linked lists
- [ ] Trees: BFS/DFS
- [ ] Trees: BST/recursion
- [ ] Heaps
- [ ] Graphs
- [ ] Backtracking
- [ ] 1-D DP
