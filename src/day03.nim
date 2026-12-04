import common, algorithm
import tables, os, sequtils, sugar, strutils, math


type
  Grid = seq[seq[char]]


proc parse(sample: string): Grid = 
  return sample.splitLines
    .mapIt(it.strip().toSeq)
    
  

proc checkSquare(sample: Grid, ridx, cidx: int): int = 
  var total = 0
  var size = 1
  while size < sample.len and size < sample[0].len:
    if ridx + size < sample.len and cidx + size < sample[0].len and
      sample[ridx + size][cidx] == '#' and
      sample[ridx][cidx + size] == '#' and 
      sample[ridx + size][cidx + size] == '#':
        total += 1
    size += 1

  return total


# 0:0 0:4 4:4 4:0
# 0:1 1:4 4:1 2:4
# 0:4 4:6 6:2 2:0

#x:y1 = 0:4 
#x:y2 = 4:6
#
#
#x2 + max(y2,y1) - min(y2,y1): y2 - max(x2, x1) - min(x2-x1)
#
#4 + (6-4): 6 - (4 - 0)
#
#x:y1 = 4:6
#x:y2 = 6:2
#
#
#x2 - max(y2, y1) - min(y2,y1): y2 - max(x2, x1) - min(x2-x1)
#
#6 - (6 - 2): 2 - (6 - 4)
#
#2:0
#
#0,0
#0,4
#
#x2 + max(y2,y1) - min(y2,y1): y2 - max(x2, x1) - min(x2-x1)
#
#0 + (4 - 0) : 4
#
#0,4
#4:4
#
#x2 - max(y2, y1) - min(y2,y1): y2 - max(x2, x1) - min(x2-x1)
#
#0 - (4 - 4): 4 - (4 - 0)
#
#0:4
#

# 2 formulas
# x2 + max(y2,y1) - min(y2,y1): y2 - max(x2, x1) - min(x2-x1)
# x2 - max(y2, y1) - min(y2,y1): y2 - max(x2, x1) - min(x2-x1)

type
  Vector = object
    x: int
    y: int


proc checkRotatedSquare(sample: Grid, ridx, cidx: int): int = 
  var total = 0
  for y in ridx..<sample.len:
    for x in cidx+1..<sample[0].len:
      if sample[y][x] == '#':
        var v1 = Vector(x: cidx, y: ridx)
        var v2 = Vector(x: x, y: y)
        var v3 = Vector(x: v2.x + (max(v2.y, v1.y) - min(v2.y, v1.y)), y: v2.y - (max(v2.x, v1.x) - min(v2.x, v1.x)))
        # echo "guess v3 ", $v3
        if v3.y < sample.len and v3.y >= 0 and v3.x < sample[0].len and v3.x >= 0 and sample[v3.y][v3.x] == '#':
          #echo "v3 ", $v3
          var v4 = Vector(x: v3.x - (max(v3.y, v2.y) - min(v3.y, v2.y)), y: v3.y - (max(v3.x, v2.x) - min(v3.x, v2.x)))
          # echo "guess v4 ", $v4
          if v4.y < sample.len and v4.y >= 0 and v4.x < sample[0].len and v4.x >= 0 and sample[v4.y][v4.x] == '#':
            total += 1
          else: 
            continue
        else:
          continue

  return total

proc part1(sample: Grid): string =
  var total = 0
  for ridx, row in sample:
    for cidx, c in row:
      if c == '#':
        total += sample.checkSquare(ridx, cidx)


  return $total

proc part2(sample: Grid): string =
  var total = 0
  for ridx, row in sample:
    for cidx, c in row:
      if c == '#':
        total += sample.checkRotatedSquare(ridx, cidx)


  return $total

proc fileToString(file: string): string = 
  return file.readFile()

when isMainModule:
  import std/unittest

  var sample1 = """
    #...#
    .....
    .....
    .....
    #...#"""

  var sample2 = """
    #.###
    .##.#
    ##.##
    .#.#.
    .##.#"""

  var sample3 = """
    #####
    #####
    #####
    #####
    #####"""
  test "part 1":
    check $part1(parse(sample1)) == "1"
    check $part1(parse(sample2)) == "1"
    check $part1(parse(sample3)) == "30"
    echo $part1(parse(fileToString("resources/day03.txt")))

  sample1 = """
  ....#..
  .......
  #......
  .......
  ......#
  .......
  ..#...."""
  sample2 = """
  #.###
  .##.#
  ##.##
  .#.#.
  .##.#"""
  sample3 = """
  #######
  #######
  #######
  #######
  #######
  #######
  #######"""
  test "part 2":
    check $part2(parse(sample1)) == "1"
    check $part2(parse(sample2)) == "5"
    check $part2(parse(sample3)) == "196"
    echo $part2(parse(fileToString("resources/day03.txt")))
