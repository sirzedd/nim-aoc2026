import common, algorithm
import math, tables, sets


type
  Light = int
  Lights = HashSet[Light]


var lightMap = initTable[Light, Lights]()

#7-8
#6-9,8
#1-4,6
#5-7,6,2
#9-2,4
#3-1
#8-3
proc parse(linesStr: string): Table[Light, Lights] = 
  proc parseLine(line: string): tuple[light: Light, lights: Lights] = 
    let lightLights = line.split("-")
    let light = lightLights[0].parseInt
    let lights = lightLights[1].split(",").mapIt(it.parseInt).toHashSet
    return (light, lights)
  var lightMap = initTable[Light, Lights]()
  for (l, ls) in linesStr.splitLines().mapIt(parseLine(it)):
    var oldLights: Lights = lightMap[l]
    oldLights.incl(ls)
    lightMap[l] = oldLights
    # go through other lights and connect
    for l in ls:
      var oldLights: Lights = lightMap[l]
      oldLights.incl(ls)
      lightMap[l] = oldLights
  return lightMap



proc part1(sample: Table[Light, Lights]): string =
  # find corners, then find edges, then find the center of the edges, should lead to center of length
  let corners = sample.pairs.toSeq.filterIt(it[1].len() <= 2)
  let edgesAndCorners = sample.pairs.toSeq.filterIt(it[1].len() <= 3)

  let c = corners[0] #any edge to start
  let edgeValue = c[0]
  let edgeConnections = c[1]

  #go along both edges should be 2, go along edgesAndCorners until we reach another edge
  #Build a seq then i can grab the middle of both width and height
  # then with original table keep connecting them until we reach in the middle

  return ""
  

proc part2(sample: Commands): string =
  queued = initHashSet[string]()
  let total = $figureOutDigits("0", sample)
  return total

when isMainModule:
  import std/unittest

  var sample = "[9] [*9] [/2] [1->9] [oct] [bksp]"

  test "part 1":
    echo ""
#    check $part1(parse(s1)) == "4268"
#    echo "part1 ", $part1(parse(fileToString("resources/day05.txt")))

  test "part 2":
    echo ""
#    check applyCommand("0", "3") == "3"
#    check $part2(parse(s1)) == "35332647"
#    echo $part2(parse(theSample.join))

  # 35332647
  # 19407419
