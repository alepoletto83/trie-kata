import ../src/trie
import std/algorithm

let root = createNode()
insert(root, "banana")
insert(root, "band")
insert(root, "bandit")
insert(root, "mango")
insert(root, "manga")
insert(root, "map")

# search
assert search(root, "banana") == true
assert search(root, "band") == true
assert search(root, "bandit") == true
assert search(root, "ban") == false
assert search(root, "mangos") == false
assert search(root, "ma") == false
echo "search: OK"

# startsWith
assert startsWith(root, "ban") == true
assert startsWith(root, "man") == true
assert startsWith(root, "map") == true
assert startsWith(root, "xyz") == false
echo "startsWith: OK"

# autocomplete
assert autocomplete(root, "ban").sorted() == @["banana", "band", "bandit"]
assert autocomplete(root, "man").sorted() == @["manga", "mango"]
assert autocomplete(root, "map") == @["map"]
assert autocomplete(root, "xyz") == @[]
echo "autocomplete: OK"

# delete
assert deleteWord(root, "bandit") == true
assert search(root, "bandit") == false
assert search(root, "band") == true
assert search(root, "banana") == true
echo "delete bandit: OK"

assert deleteWord(root, "mango") == true
assert search(root, "mango") == false
assert search(root, "manga") == true
echo "delete mango: OK"

assert deleteWord(root, "nope") == false
echo "delete non-existent: OK"

echo "All tests passed!"
