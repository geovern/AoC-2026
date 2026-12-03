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

# precalculate the distances between all possible stages in a 2D array
# array[curr][next] == distance
let pattern: string = "roygbv"
var dst: array[char, array[char, int]]

for (currIdx, nextIdx) in getIdx(pattern):
  dst[pattern[currIdx]][pattern[nextIdx]] = getDst(currIdx, nextIdx, pattern)

# have 2 variables 'currStage' and 'nextStage' and an 'totalDst' that is the accumulated result
var totalDst: int = 0
var waypointCnt: array[char, int]

waypointCnt['r'] += 1

iterator getChar(s: string): (char, char) =
  yield ('r', s[0])
  for i in 1 ..< s.len:
    yield (s[i - 1], s[i])

for (currStage, nextStage) in getChar(input):
  totalDst += dst[currStage][nextStage]
  waypointCnt[nextStage] += 1

echo "Total Distance: ", totalDst

proc nextStage(curr: char, a: array[char, int]): char =
  echo "nextStage: curr = ", curr
  case curr:
  of 'r':
    if a['v'] > 0: 
      return 'v'
    else:
      return nextStage('v', a)
  of 'o':
    return '\0'
  of 'y':
    if a['o'] > 0:
      return 'o'
    else:
      return nextStage('o', a)
  of 'g':
    if a['y'] > 0:
      return 'y'
    else:
      return nextStage('y', a)
  of 'b':
    if a['g'] > 0:
      return 'g'
    else:
      return nextStage('g', a)
  of 'v':
    if a['b'] > 0:
      return 'b'
    else:
      return nextStage('b', a)
  else:
    discard



proc calcMaxDst(a: array[char, int]): int =
  var maxDst = 0
  var currStage = 'r'
  var a = a
  var nextStage: char = 'r'

  while nextStage != '\0':
    if a[currStage] == 0:
      nextStage = nextStage(currStage, a)
      if nextStage == '\0':
        break
      maxDst += dst[currStage][nextStage]
      echo "curr: ", currStage, " next: ", nextStage, " dst: ", maxDst
      currStage = nextStage
      if a[currStage] == 0:
        echo "why is ts 0: ", currStage
        return
    elif a[currStage] > 0:
      maxDst += 6
    else:
      echo "calcMaxDst: GGs ", a[currStage], "curr: ", currStage
    a[currStage] -= 1
    
  # 6 is the starting r waypoint (that i counted for convenience)
  return maxDst - 6

echo "Max rearranged Distance: ", calcMaxDst(waypointCnt)
