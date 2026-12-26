#!/bin/sh
# runs the quine and its reversed copy, each one must print its own source

mkdir -p out

echo "1. the program"
cat quine.cs
echo

echo
echo "2. it prints its own source"
dotnet run -p:PublishAot=false quine.cs > out/printed.txt
cmp out/printed.txt quine.cs && echo "same"

echo
echo "3. the reversed program prints its own source too"
rev quine.cs | tr -d '\n' > out/reversed.cs
dotnet run -p:PublishAot=false out/reversed.cs > out/printed-reversed.txt
cmp out/printed-reversed.txt out/reversed.cs && echo "same"
