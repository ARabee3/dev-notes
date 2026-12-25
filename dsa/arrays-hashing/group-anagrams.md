# group anagrams

> medium · Pattern: arrays-hashing · 2026-12-25 · Link:
> Time: 20 min · Without hints: yes

## Approach (in words, before coding)

- Map for saving what appeared and sorting the word before and making it a key.
  Hashing, String

## Complexity

- Time: O(N _ (k _ log k))
- Space: O(n \* k)

## Solution (TypeScript)

```ts
function groupAnagrams(strs: string[]): string[][] {
  let mp = new Map<string, string[]>();
  function addValue(key: string, value: string) {
    const existing = mp.get(key) ?? [];
    existing.push(value);
    mp.set(key, existing);
  }
  for (let i = 0; i < strs.length; i++) {
    let str: string = strs[i].split("").sort().join("");
    addValue(str, strs[i]);
  }
  return Array.from(mp.values());
}

function topKFrequent(nums: number[], k: number): number[] {
  const freq = new Map<number, number>();
  for (let i = 0; i < nums.length; i++) {
    const old = freq.get(nums[i]) ?? 0;
    freq.set(nums[i], old + 1);
  }

  const buckets: number[][] = Array.from({ length: nums.length + 1 }, () => []);
  for (const [num, count] of freq) {
    buckets[count].push(num);
  }

  const res: number[] = [];
  for (let i = ___; i >= 1; i--) {
    for (const num of ___) {
      // add num to res
      // if res has k numbers, return it
    }
  }

  return res;
}
```

## What I missed

- Nothing but we can get rid of the sorting an make the time complexity O(N \* K) by using a frequency array
