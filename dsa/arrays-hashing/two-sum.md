# two sum

> easy · Pattern: arrays-hashing · 2026-12-24 · Link:https://leetcode.com/problems/two-sum/
> Time: 15 min · Without hints: yes

## Approach (in words, before coding)

Hashing with map

## Complexity

- Time: O(n)
- Space: O(n)

## Solution (TypeScript)

```ts
function twoSum(nums: number[], target: number): number[] {
  let mp = new Map<number, number>();
  let res: number[] = [];
  for (let i = 0; i < nums.length; i++) {
    mp.set(nums[i], i);
  }
  for (let i = 0; i < nums.length; i++) {
    const j = mp.get(target - nums[i]);
    if (j !== undefined && j !== i) return [i, j];
  }
  return [];
}
```

## What I missed

- Read the constraints well, it took me more time beause i forgot it has only one possible solution
