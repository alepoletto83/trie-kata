interface TrieNode {
  children: Map<string, TrieNode>;
  isEnd: boolean;
}

const createNode = (): TrieNode => {
  return { children: new Map(), isEnd: false };
};

const insert = (root: TrieNode, word: string) => {
  let current = root;
  for (const char of word) {
    const node = current.children.get(char);
    if (!node) {
      const newNode = createNode();
      current.children.set(char, newNode);
      current = newNode;
    } else {
      current = node;
    }
  }
  current.isEnd = true;
};

const search = (root: TrieNode, word: string): boolean => {
  let current = root;
  for (const char of word) {
    const node = current.children.get(char);
    if (!node) {
      return false;
    } else {
      current = node;
    }
  }
  return current.isEnd;
};

const startsWithNode = (root: TrieNode, word: string): TrieNode | undefined => {
  let current = root;
  for (const char of word) {
    const node = current.children.get(char);
    if (!node) {
      return undefined;
    } else {
      current = node;
    }
  }
  return current;
};

const autocomplete = (root: TrieNode, prefix: string): string[] => {
  let current = startsWithNode(root, prefix);
  if (!current) {
    return [];
  }
  return DFSSearch(current, prefix, []);
};

const DFSSearch = (node: TrieNode, prefix: string, results: string[]) => {
  if (node.isEnd) {
    results.push(prefix);
  }
  node.children.forEach((childNode, char) => {
    DFSSearch(childNode, prefix + char, results);
  });
  return results;
};

const deleteChar = (node: TrieNode, word: string, i: number): boolean => {
  if (i === word.length) {
    if (!node.isEnd) return false;
    node.isEnd = false;
    return node.children.size === 0;
  }

  const char = word[i];
  const child = node.children.get(char);
  if (!child) return false;

  const shouldDelete = deleteChar(child, word, i + 1);
  if (shouldDelete) {
    node.children.delete(char);
    return !node.isEnd && node.children.size === 0;
  }

  return false;
};

const deleteWord = (root: TrieNode, word: string): boolean => {
  return deleteChar(root, word, 0);
};

const root = createNode();
insert(root, 'cat');
insert(root, 'car');
insert(root, 'cars');
insert(root, 'dog');

console.log(search(root, 'cat')); // true
console.log(search(root, 'ca')); // false
console.log(startsWithNode(root, 'ca')); // TrieNode
console.log(autocomplete(root, 'ca')); // ["cat", "car", "cars"]
console.log(autocomplete(root, 'do')); // ["dog"]
console.log(autocomplete(root, 'z')); // []
