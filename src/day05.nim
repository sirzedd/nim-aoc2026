import common, algorithm
import math, tables, sets


type
  Command = string
  Commands = seq[Command]

proc doCommand(d: int, s: Command): int =
  # echo d, " apply ", s
  let display = d
  if s.contains("oct"):
    var d = display.toOct(3).parseInt
    return d
  elif s.contains("bksp"):
    var d = $display
    if d.len == 1 or display == 0:
      return 0
    var remove = d[0..^2]
    return remove.parseInt()
  elif s.contains("*"):
    return display * s.replace("*","").parseInt
  elif s.contains("/"):
    if display == 0:
      return 0
    return display.floorDiv(s.replace("/","").parseInt)
  elif s.contains("->"):
    let fromTo = s.split("->")
    let fr = fromTo[0]
    let to = fromTo[1]
    let d = $display
    return d.replace(fr, to).parseInt
  elif s.allIt(it.isDigit()): # all number
    if display == 0:
      return s.parseInt
    let d = $display & s
    return d.parseInt
  else:
    echo "PANIC ", s, " display ", d
    return 0

proc doCommandMany(d: BiggestInt, s: Command): BiggestInt =
  # echo d, " apply ", s
  let display = d
  var newDisplay: string
  if s.contains("oct"):
    newDisplay = $(display.toOct(3))
  elif s.contains("bksp"):
    var d = $display
    if d.len == 1 or display == 0:
      return 0
    var remove = d[0..^2]
    newDisplay = remove
  elif s.contains("*"):
    if ($display).len() == 4:
      newDisplay = $display
    else:
      newDisplay = $(display * s.replace("*","").parseBiggestInt)
  elif s.contains("/"):
    if display == 0:
      return 0
    newDisplay = $(display.floorDiv(s.replace("/","").parseBiggestInt))
  elif s.contains("->"):
    let fromTo = s.split("->")
    let fr = fromTo[0]
    let to = fromTo[1]
    let d = $display
    return d.replace(fr, to).parseBiggestInt
  elif s.allIt(it.isDigit()): # all number
    if display == 0:
      return s.parseBiggestInt
    let d = $display & s
    if d.len() > 4:
      return display
    return d.parseBiggestInt
  else:
    echo "PANIC ", s, " display ", d
    return 0
  if newDisplay.len() > 4:
    return display
  else:
    return newDisplay.parseBiggestInt

proc parse(sample: string): Commands =
  var samps = sample.split("] [").mapIt(it.replace("[", "").replace("]","").strip)
  return samps

var s: seq[int]
proc totalCommands(display: int, commands: seq[Command], count: int, numberPressed: bool): int = 
  if commands.len() > 0 and count <= 3:
    var total = 0
    for i, c in commands:
      if c.allIt(it.isDigit()) or c.contains("0->") or numberPressed:
        #Remove the command 
        # echo display, " ", c
        let newDisplay = display.doCommand(c)
        # echo "new ", newDisplay
        s.add(newDisplay)
        total += newDisplay.totalCommands(commands, count + 1, true)
      else:
        continue
    return total

  return display
    

var se = initHashSet[BiggestInt]()

proc totalCommands(display: BiggestInt, commands: seq[Command], numberPressed: bool): BiggestInt = 
  if commands.len() > 0:
    var total: BiggestInt = 0

    for i, c in commands:
      if c.allIt(it.isDigit()) or c.contains("0->") or numberPressed:
        #Remove the command 
        # echo display, " ", c
        let newDisplay = display.doCommandMany(c)
        if not se.contains(newDisplay):
          se.incl(newDisplay)
          total += newDisplay.totalCommands(commands, true)
      else:
        continue
    return total

  return display

var queued = initHashSet[string]()

proc applyCommand(display: string, s: Command): string =
  var newDisplay: string
  if s.contains("oct"):
    newDisplay = $(display.parseInt.toOct(99).parseInt)
  elif s.contains("bksp"):
    var d = $display
    if d.len == 1 or d.len == 0:
      newDisplay = "0"
    else:
      newDisplay = d[0..^2]
  elif s.contains("*"):
    newDisplay = $(display.parseInt * s.replace("*","").parseBiggestInt)
  elif s.contains("/"):
    if display.parseInt == 0:
      newDisplay = "0"
    else:
      newDisplay = $(display.parseInt.floorDiv(s.replace("/","").parseBiggestInt))
  elif s.contains("->"):
    let fromTo = s.split("->")
    let fr = fromTo[0]
    let to = fromTo[1]
    let d = $display
    newDisplay = d.replace(fr, to)
  elif s.allIt(it.isDigit()): # all number
    if display.parseInt == 0:
      newDisplay = s
    else:
      newDisplay = $display & s
  if newDisplay.len() >= 5:
    return display

  return newDisplay


proc figureOutDigits(display: string, commands: seq[Command]): string = 
  var queue = @[display]
  while queue.len > 0:
    let next = queue.pop()
    for i, c in commands:
      let newDisplay = next.applyCommand(c)
      if not queued.contains(newDisplay):
        queue.add(newDisplay)
        queued.incl(newDisplay)
      
  # var last = cmdMap.filterIt(not it.values.isEmpty)
  # var populated = toSeq(cmdMap.pairs)
#  var allValues = queued.mapIt(it.parseInt).sorted
#  echo "remaining ", allValues
  return $(queued.mapIt(it.parseInt).sum)


proc part1(sample: Commands): string =
  let total = $totalCommands(0, sample, 1, false)
  echo "s ", s.deduplicate
  return $(s.deduplicate.sum)

proc part2(sample: Commands): string =
  queued = initHashSet[string]()
  let total = $figureOutDigits("0", sample)
  return total

proc fileToString(file: string): string = 
  return file.readFile()

when isMainModule:
  import std/unittest

  var s1 = "[9] [*9] [/2] [1->9] [oct] [bksp]"

#  test "part 1":
#    check doCommand(0, "3") == 3
#    check doCommand(3, "3") == 33
#    check doCommand(0, "*11") == 0
#    check doCommand(123, "*11") == 1353
#    check doCommand(101, "1->8") == 808
#    check doCommand(0, "0->8") == 8
#    check doCommand(123, "oct") == 173
#    check doCommand(173, "oct") == 255
#    check doCommand(173, "oct") == 255
#    check doCommand(0, "bksp") == 0
#    check doCommand(10, "bksp") == 1
#    check doCommand(1, "bksp") == 0
#
#    check doCommand(118, "/7") == 16
#    check doCommand(17, "/7") == 2
#    check $part1(parse(s1)) == "4268"
#    echo "part1 ", $part1(parse(fileToString("resources/day05.txt")))

  test "part 2":
#    check applyCommand("0", "3") == "3"
#    check applyCommand("3", "3") == "33"
#    check applyCommand("0", "*11") == "0"
#    check applyCommand("123", "*11") == "1353"
#    check applyCommand("101", "1->8") == "808"
#    check applyCommand("0", "0->8") == "8"
#    check applyCommand("9", "0->8") == "9"
#    check applyCommand("889", "8->9") == "999"
    check applyCommand("1111", "1->9") == "9999"
    check applyCommand("9999", "9->1") == "1111"
    check applyCommand("0", "0->1") == "1"
    check applyCommand("1000", "*2") == "2000"
#    check applyCommand("9999", "oct") == "9999"
#    check applyCommand("173", "oct") == "255"
#    check applyCommand("0", "bksp") == "0"
#    check applyCommand("10", "bksp") == "1"
#    check applyCommand("1", "bksp") == "0"
#    check applyCommand("118", "/7") == "16"
#    check applyCommand("17", "/7") == "2"
    check applyCommand("19", "/2") == "9"
    check applyCommand("19", "*9") == "171"
#    check applyCommand("0", "/2") == "0"
#    check applyCommand("9999", "*7") == "9999"
#    check applyCommand("9999", "7") == "9999"
#    check applyCommand("9999", "/2") == "4999"
#
#    check applyCommand("5000", "*2") == "5000"
#    check applyCommand("4095", "oct") == "7777"
#    check applyCommand("4096", "oct") == "4096"
#    check applyCommand("0", "7") == "7"
#    check applyCommand("0", "1234") == "1234"
#    check applyCommand("1234", "1234") == "1234"
#    check $part2(parse("[9]")) == "11106"

    check $part2(parse("[1234]")) == "1234"
    check $part2(parse("[1] [2] [bksp]")) == "28065"
#    check $part2(parse("[1] [0->1] [bksp]")) == "1234" #?
#    check $part2(parse("[9] [bksp]")) == "11106" #?
#    check $part2(parse("[9] [oct]")) == "518259" #?
#    check $part2(parse("[9] [*9]")) == "68985" #?
#    check $part2(parse("[5]")) == "6170"
#    check $part2(parse("[0] [1] [2] [3] [4] [5] [6] [7] [8] [9]")) == "49995000"
#    check $part2(parse("[5] [5->4]")) == "25506"
#    check $part2(parse("[1] [*2]")) == "249923"
    check $part2(parse(s1)) == "35332647"
    var theSample = fileToString("resources/day05.txt")
    echo $part2(parse(theSample.join))

  # 35332647
  # 19407419
