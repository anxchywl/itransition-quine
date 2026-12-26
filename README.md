# reversible quine

a c# program that prints its own source and still does it when the file is reversed

## how it works

the first half on separate lines

```csharp
var s = "...";                                          // text of the first half with {0} and {1} as gaps
s = string.Format(s, (char)34, s);                      // {0} becomes a quote, {1} becomes the text itself
Console.Write(s + "//" + string.Concat(s.Reverse()));   // the first half, then the same half backwards
```

- the second half goes after `//`, so the compiler skips it
- the whole file reads the same in both directions, so the reversed file is the same program

## check

needs .net 10

```
./check.sh
```

![check output](check.png)
