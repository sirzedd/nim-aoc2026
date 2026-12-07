import common, algorithm
import math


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
    # var queue: seq[tuple[display: string, total: BiggestInt]]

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
    


proc part1(sample: Commands): string =
  let total = $totalCommands(0, sample, 1, false)
  echo "s ", s.deduplicate
  return $(s.deduplicate.sum)

proc part2(sample: Commands): string =
  let total = $totalCommands(0, sample, false)
  echo "s ", se.toSeq.sorted()
  return $(se.toSeq.sum)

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
#    check doCommand(0, "bksp") == 0
#    check doCommand(10, "bksp") == 1
#    check doCommand(1, "bksp") == 0
#
#    check doCommand(118, "/7") == 16
#    check doCommand(17, "/7") == 2
#    check $part1(parse(s1)) == "4268"
#    echo "part1 ", $part1(parse(fileToString("resources/day05.txt")))

  test "part 2":
    check doCommandMany(0, "3") == 3
    check doCommandMany(3, "3") == 33
    check doCommandMany(0, "*11") == 0
    check doCommandMany(123, "*11") == 1353
    check doCommandMany(101, "1->8") == 808
    check doCommandMany(0, "0->8") == 8
    check doCommandMany(123, "oct") == 173
    check doCommandMany(173, "oct") == 255
    check doCommandMany(0, "bksp") == 0
    check doCommandMany(10, "bksp") == 1
    check doCommandMany(1, "bksp") == 0

    check doCommandMany(118, "/7") == 16
    check doCommandMany(17, "/7") == 2
    check doCommandMany(9999, "*7") == 9999
    check doCommandMany(9999, "7") == 9999
    check doCommandMany(9999, "/2") == 4999

    check doCommandMany(5000, "*2") == 5000
    echo "par2"
    check $part2(parse(s1)) == "35332647"
#    echo $part2(parse(fileToString("resources/day04.txt")).join)

  # 35332647
  # 19407419
