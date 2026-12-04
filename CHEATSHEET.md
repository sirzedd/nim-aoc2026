
# Nimlang Cheatsheet

## Sorting


Sort by priority example

```nim
# sorts characters by r's, v's, b's, g's, y's, o's in that order
#ooyvvrb -> rvvbgyoo
proc sortSample(sample: string): string = 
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
  return sampleSort.join("")
```

