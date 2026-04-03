# Trie Kata

A Trie (prefix tree) implementation in Nim, built as a learning kata.

## What is a Trie?

A Trie is a tree data structure where each node represents a character. The path from the root to any node forms a prefix, and nodes marked as `isEnd` indicate complete words.

```
        root
       / | \
      b   m   a
      |   |   |
      a   a   p
      |  / \  |
      n m   p  p
     /|  |     |
    d a  g     l
    | |  o     |
    i n        i,y
    t a        c
               a
               t
               i
               o
               n
```

### Key properties

- **Space efficient** for shared prefixes: "banana", "band", "bandit" share the "ban" path
- **O(k) lookup** where k is the word length, regardless of how many words are stored
- **Prefix search** is natural: navigate to the prefix node, then collect all words below it

### Operations

| Operation              | Description                                                      | Time Complexity |
| ---------------------- | ---------------------------------------------------------------- | --------------- |
| `insert(word)`         | Walk/create nodes char by char, mark last as `isEnd`             | O(k)            |
| `search(word)`         | Walk nodes, return `isEnd` of last node                          | O(k)            |
| `startsWith(prefix)`   | Walk nodes, return true if prefix path exists                    | O(k)            |
| `autocomplete(prefix)` | Find prefix node, DFS to collect all words below                 | O(k + n)        |
| `delete(word)`         | Recursive: unmark `isEnd`, clean up orphan nodes on the way back | O(k)            |

_k = word/prefix length, n = number of results_

### Delete explained

Delete is the trickiest operation. It uses recursion to:

1. Walk down to the end of the word
2. Unmark `isEnd = false`
3. On the way back up, remove nodes that have no children and aren't end-of-word for another word

This prevents breaking shared prefixes. Deleting "bandit" keeps "band" intact because the "d" node is still `isEnd`.

## Pros and Cons

### Pros

- **Fast lookups** — O(k) where k is word length, not affected by the number of stored words. A hash map is also O(k) on average but has worst-case collisions; a Trie never collides.
- **Prefix search is free** — finding all words starting with "ban" is just a tree traversal. Hash maps can't do this without scanning all keys.
- **Ordered iteration** — words come out in lexicographic order naturally.
- **Shared prefixes save space** — if you store 1000 words starting with "inter", the "inter" path exists only once.
- **No hash function needed** — avoids hash collision edge cases entirely.

### Cons

- **Memory overhead per node** — each node holds a map/table of children + metadata. For short, diverse words with few shared prefixes, a Trie uses more memory than a flat hash map or sorted array.
- **Cache unfriendly** — nodes are scattered in memory (pointer-heavy structure), so CPU cache misses are frequent compared to contiguous arrays.
- **Slower than hash maps for exact lookup** — if you only need `search(word)` and never prefix queries, a hash map is simpler and often faster in practice.
- **Implementation complexity** — delete with orphan cleanup is non-trivial. A hash map delete is one line.

### When to use

- Autocomplete / typeahead search
- Spell checkers
- IP routing tables (bitwise tries)
- Phone dictionaries (T9 input)
- Any problem where **prefix matching** is a core requirement

### When NOT to use

- You only need exact key lookup — use a hash map
- Your keys are long and share few prefixes — memory waste
- You need a simple key-value store — overkill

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

### TypeScript

Requires Node.js.

```sh
npx tsx src/trie.ts
```

### Nim

Requires [Nim](https://nim-lang.org/install.html).

```sh
# Compile and run the tests
nim c -r tests/tests.nim

# Compile and run trie directly
nim c -r src/trie.nim
```
