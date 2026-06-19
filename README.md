# Trie Kata

A Trie (prefix tree) implementation in Nim, built as a learning kata.

## What is a Trie?

A Trie is a tree where each node represents a character. The path from the root
to a node spells a prefix, and nodes marked `isEnd` mark complete words. Words
sharing a prefix share the same path, so the prefix is stored only once.

```
        root
        /  \
       b    c
       |    |
       e*   a
       |   / \
       e* n*  t*

words: be, bee, can, cat   (* = isEnd)
```

## Operations

| Operation              | Description                                                      | Time   |
| ---------------------- | ---------------------------------------------------------------- | ------ |
| `insert(word)`         | Walk/create nodes char by char, mark last as `isEnd`             | O(k)   |
| `search(word)`         | Walk nodes, return `isEnd` of last node                          | O(k)   |
| `startsWith(prefix)`   | Walk nodes, return true if the prefix path exists                | O(k)   |
| `autocomplete(prefix)` | Find the prefix node, DFS to collect all words below             | O(k+n) |
| `deleteWord(word)`     | Unmark `isEnd`, then prune orphan nodes on the way back up       | O(k)   |

_k = word/prefix length, n = number of results_

### Delete, explained

Delete is the subtle one. It recurses to the end of the word, unmarks `isEnd`,
and on the way back up removes nodes only if they have no children and aren't the
end of another word. Deleting `bandit` keeps `band` intact because `band`'s last
node is still `isEnd`.

## Pros and Cons

**Pros**

- **O(k) lookup** regardless of how many words are stored — and no hash collisions.
- **Prefix search is free** — `autocomplete("ban")` is just a subtree traversal; a hash map can't do this without scanning every key.
- **Shared prefixes save space** — 1000 words starting with `inter` store that path once.

**Cons**

- **Memory heavy** — every node carries a children table; for short, diverse keys this costs more than a hash set.
- **Cache unfriendly** — pointer-linked nodes scattered in memory mean frequent cache misses.
- **Slower for exact lookup** — if you never do prefix queries, a hash map is simpler and usually faster.
- **Trickier delete** — orphan cleanup is non-trivial, versus a one-line hash-map delete.

**Rule of thumb:** reach for a Trie when prefix matching is part of the problem
(autocomplete, spell check, T9, IP routing). For plain "does this key exist?",
use a hash map.

## Project structure

```
trie-kata/
  src/
    trie.ts       # TypeScript implementation
    trie.nim      # Nim implementation
  tests/
    tests.nim     # Nim tests
```

## Running

**TypeScript** (requires Node.js):

```sh
npx tsx src/trie.ts
```

**Nim** (requires [Nim](https://nim-lang.org/install.html)):

```sh
nim c -r tests/tests.nim   # run the tests
nim c -r src/trie.nim      # run the trie directly
```
