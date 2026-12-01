import common, algorithm
import tables, os, sequtils, sugar



proc parse(sample: string): CountTable[float] = 
  let lines = sample
        .splitLines
        .filterIt(it.len() > 0)
  var table: CountTable[float]
  for l in lines: 
    table.inc(l.parseFloat, 1)
  table.sort()
  return table



proc part1(table: CountTable[float]): string =
  let total = table
    .pairs
    .toSeq
    .sortedByIt(it[1])
    .reversed()
    .mapIt(it[0])[0..2]
    .prod()
    .toInt 

  return $total

proc part2(table: CountTable[float]): string =
  let total = table
    .pairs
    .toSeq
    .sortedByIt(it[1])
    .mapIt(it[0])[0..2]
    .prod()
    .toInt 

  return $total

proc fileToString(file: string): string = 
  return file.readFile()

when isMainModule:
  import std/unittest

  const sample1 = """
57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76
"""

  test "part 1":
    check $part1(parse(sample1)) == "186276"
    echo $part1(parse(fileToString("resources/day01.txt")))

  test "part 2":
    check $part2(parse(sample1)) == "193050"
    echo $part2(parse(fileToString("resources/day01.txt")))
