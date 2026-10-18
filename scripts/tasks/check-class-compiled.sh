#!/bin/bash
set -e

# Check that VSCodeQuickstart.Greeter is compiled in the USER namespace.
result=$(iris session iris -U USER <<'IRIS'
set exists=##class(%Dictionary.CompiledClass).%ExistsId("VSCodeQuickstart.Greeter")
write exists,!
IRIS
)

if [ "$result" != "1" ]; then
  echo "VSCodeQuickstart.Greeter is not compiled in IRIS."
  exit 1
fi

echo "VSCodeQuickstart.Greeter is compiled."
