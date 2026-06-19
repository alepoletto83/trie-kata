import tables

type
    Node = ref object
        children: Table[char, Node]
        isEnd: bool

func createNode*():Node =
    Node(isEnd: false)


proc insert*(root:Node, word: string) = 
    var current = root
    for ch in word:
        if ch notin current.children:
            current.children[ch] = createNode()
        current = current.children[ch]
    current.isEnd = true


func findNode(root: Node, word: string): Node =
    var current = root
    for ch in word:
        if ch notin current.children:
            return nil
        current = current.children[ch]
    return current

func search*(root: Node, word: string): bool =
    let node = findNode(root, word)
    return node != nil and node.isEnd

func startsWith*(root: Node, prefix: string): bool =
    return findNode(root, prefix) != nil


func DFSearch(node:Node, prefix: string, results: var seq[string]) =
    if node.isEnd:
        results.add(prefix)
    for ch, childNode in node.children:
        DFSearch(childNode, prefix & ch, results)

func autocomplete*(root: Node, prefix: string): seq[string] =
    var current = findNode(root,prefix)
    if current == nil:
        return @[]
    var results: seq[string] = @[]
    DFSearch(current, prefix, results)
    return results

proc deleteChar(node: Node, word: string, i: int): bool =
    # fim da palavra
    if i == word.len:
        if not node.isEnd:
            return false
        node.isEnd = false
        # so deleta se nao tem mais filhos
        return node.children.len == 0

    let ch = word[i]
    if ch notin node.children:
        return false

    let shouldDelete = deleteChar(node.children[ch], word, i + 1)
    if shouldDelete:
        node.children.del(ch)
        # responde sobre si mesmo se agora que removeu o filho pode ser removido
        return not node.isEnd and node.children.len == 0

    return false

proc deleteWord*(root: Node, word: string): bool =
    if not search(root, word):
        return false
    discard deleteChar(root, word, 0)
    return true
