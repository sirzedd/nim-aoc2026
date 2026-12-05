import common, algorithm

type
  Barcode = string

proc parse(sample: string): seq[Barcode] = 
  return sample.splitLines.mapIt(it.strip).filterIt(not it.isEmptyOrWhitespace())


proc checkUniqueGroups(list: seq[string]): bool = 
  for cidx in 0..<list[0].len:
    var foundLetterCheck = false
    var foundLetter: char
    for y in 0..<list.len:
      if list[y][cidx] != '?':
        if foundLetterCheck == true and foundLetter != list[y][cidx]:
          return false
        foundLetterCheck = true
        foundLetter = list[y][cidx]
  return true

proc repeatTest(b: Barcode, repeatSize: int): bool =
  var chars = b.toSeq
  var words: seq[string]
  for i in countup(0, chars.len() - 1, repeatSize):
    var pattern = ""
    for r in i..repeatSize + i - 1:
      if r < chars.len():
        pattern = pattern & $chars[r]
    if pattern.len < repeatSize:
      pattern = pattern & repeat("?", repeatSize - pattern.len)

    words.add(pattern)
  
  let found = checkUniqueGroups(words)
  return found


proc testBarcode(b: Barcode): int =
  var tmpQ = b.toSeq().filterIt(it == '?')
  var tmp = b.toSeq().filterIt(it != '?')
  var letters = tmp.deduplicate
  if letters.len == 0 or letters.len == 1:
    return 1

  # letters r, o, y, g, b, v

  #??bg?v??

  #o??v???y
  #o
  #?v??y
  #o?
  #?v
  #??
  #y
  #v??y
  #o??
  #v
  #??y
  #o??v
  #??y
  
  # patterns can't be longer than half
  for repeatSize in 1..b.len():
    var r = b.repeatTest(repeatSize)
    if r == true:
      return repeatSize

  return 0



proc part1(sample: seq[Barcode]): string =
  var total = 0
  for s in sample:
    total += testBarcode(s)


  return $total

proc part2(sample: Barcode): string =

  return $testBarcode(sample)

proc fileToString(file: string): string = 
  return file.readFile()

when isMainModule:
  import std/unittest

  var sample1 = """
    rgbrgbrgbr
    ?rv
    o??v???y
    ??bg?v??
    ??b?????
    ???"""

  var s1 = "rgbrgbrgbr"
  var s2 = "?rv"
  var s3 = "o??v???y"
  var s4 = "??bg?v??"
  var s5 = "??b?????"
  var s6 = "???"


#  test "repeat":
#    check $repeatTest(s3, 1) == "false"
#    check $repeatTest(s3, 2) == "false"
#    check $repeatTest(s3, 3) == "false"
#    check $repeatTest(s3, 4) == "false"
#    check $repeatTest(s3, 5) == "true"

  test "part 1":
    check $testBarcode(s1) == "3"
    check $testBarcode(s2) == "2"
    check $testBarcode(s3) == "5"
    check $testBarcode(s4) == "4"
    check $testBarcode(s5) == "1"
    check $testBarcode(s6) == "1"
    check $part1(parse(sample1)) == "16"
    echo $part1(parse(fileToString("resources/day04.txt")))


  sample1 = """
    rro??
    ?g
    ?g???
    ??r?????
    ??g?
    ??
    yy?v?o
    ???v
    b?g??
    ?y??v?or
    ????r?o
    ??
    ?????
    ?r??v?r"""
  test "part 2":
    check $part2(parse(sample1).join) == "16"
    echo $part2(parse(fileToString("resources/day04.txt")).join)
