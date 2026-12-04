import common, algorithm
import tables, os, sequtils, sugar, strutils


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



proc checkRotatedSquare(sample: Grid, ridx, cidx: int): int = 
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


proc part1(sample: Grid): string =
  var total = 0
  for ridx, row in sample:
    for cidx, c in row:
      if c == '#':
        total += sample.checkSquare(ridx, cidx)


  return $total

proc part2(sample: Grid): string =
  return part1(sample)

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

#  test "part 2":
#    check $part2("rybryb") == "32"
#    check $part2("vrvbvg") == "33"
#    check $part2("roygbvroygbvroygbv") == "103"
#    echo $part2(fileToString("resources/day02.txt"))
