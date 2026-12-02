import common, algorithm
import tables, os, sequtils, sugar, strutils



proc parse(sample: string): string = 
  return sample

proc sortSample(sample: string): string = 
  echo "Before ", sample
  proc colorSortCmp(a, b: char): int = 
    let priority = proc(c: char): int = 
      case c
      of 'r': 0
      of 'v': 1
      of 'b': 2
      of 'g': 3
      of 'y': 4
      of 'o': 5
      else: 99

    
    return priority(a) - priority(b)

  var sampleSort = sample.toSeq()  
  sampleSort.sort(colorSortCmp)
  echo "After ", sampleSort
  return sampleSort.join("")


proc part1(sample: string): string =
  let ptn = "roygbv"
  var pattern = ptn.repeat(10)

  var idx = 0
  var moves = 0

  for c in sample:
    var nextIdx = pattern.find(c, start = idx + 1)
    if nextIdx == -1:
      pattern = pattern & ptn.repeat(5)
      nextIdx = pattern.find(c, start = idx + 1)
      if nextIdx == -1:
        echo "Failure to find still"
        break
    # 0 - 1 = 1
    # 3 - 4 = 1
    moves += nextIdx - idx 
    idx = nextIdx

  return $moves

proc part2(sample: string): string =
  return part1(sortSample(sample))

proc fileToString(file: string): string = 
  return file.readFile()

when isMainModule:
  import std/unittest



  const sample1 = """
roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv
"""

  test "part 1":
    check $part1(parse("obbvb")) == "16"
    check $part1(parse("roygbv")) == "11"
    check $part1(parse("vbgyor")) == "30"
    check $part1(parse("vvvvvv")) == "35"
    echo $part1(parse(fileToString("resources/day02.txt")))

  test "part 2":
    check $part2("rybryb") == "32"
    check $part2("vrvbvg") == "33"
    check $part2("roygbvroygbvroygbv") == "103"
    echo $part2(fileToString("resources/day02.txt"))
