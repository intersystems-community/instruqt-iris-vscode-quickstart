#!/bin/bash
set -e

# Check that VSCodeQuickstart.Greeter is compiled in the USER namespace.
if iris session iris -U USER <<'IRIS'
set exists=##class(%Dictionary.CompiledClass).%ExistsId("VSCodeQuickstart.Greeter")
if 'exists do $zu(4, $job, 1)
halt
IRIS
then
  echo "VSCodeQuickstart.Greeter is compiled."
else
  echo "VSCodeQuickstart.Greeter is not compiled in IRIS."
  exit 1
fi
