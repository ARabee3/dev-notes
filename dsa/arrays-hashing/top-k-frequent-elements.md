# top k frequent elements

> medium · Pattern: arrays-hashing · 2026-12-25 · Link:
> Time: 20 min · Without hints: no

## Approach (in words, before coding)

Hashing (Map) => for counting
Bucket Sort

## Complexity

- Time: O(N)
- Space: O()

## Solution (TypeScript)

```ts
function topKFrequent(nums: number[], k: number): number[] {
  const freq = new Map<number, number>();
  for (const num of nums) {
    freq.set(num, (freq.get(num) ?? 0) + 1);
  }

  const buckets: number[][] = Array.from({ length: nums.length + 1 }, () => []);
  for (const [num, count] of freq) {
    buckets[count].push(num);
  }

  const res: number[] = [];
  for (let i = buckets.length - 1; i >= 1; i--) {
    for (const num of buckets[i]) {
      res.push(num);
      if (res.length === k) return res;
    }
  }
  return res;
}
```

## What I missed

- Bucket sort: use the count as the array index, read from the end
- O(n) because each number is in exactly one bucket
