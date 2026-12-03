import std/strutils

let input = readFile("input.txt").strip()

iterator getIdx(s: string): (int, int) =
  for curr in 0 ..< s.len:
    for next in 0 ..< s.len:
      yield (curr, next)

proc getDst(curr, next: int, s: string): int =
  var dst = 1
  # we get the remainder so that we dont try to access out of bounds
  while s[(curr + dst) mod s.len] != s[next]:
    dst += 1
  return dst

# precalculate the distances between all possible stages in a 2D array?
# array[curr][next] == distance
let pattern: string = "roygbv"
var dst: array[char, array[char, int]]

for (currIdx, nextIdx) in getIdx(pattern):
  dst[pattern[currIdx]][pattern[nextIdx]] = getDst(currIdx, nextIdx, pattern)

# have 2 variables 'currStage' and 'nextStage' and an 'totalDst' that is the accumulated result
var totalDst: int = 0

iterator getChar(s: string): (char, char) =
  yield ('r', s[0])
  for i in 1 ..< s.len:
    yield (s[i - 1], s[i])

for (currStage, nextStage) in getChar(input):
  totalDst += dst[currStage][nextStage]

echo "Total Distance: ", totalDst
