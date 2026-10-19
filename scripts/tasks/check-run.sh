#!/bin/bash
set -e

# The Run method sets ^VSCodeQuickstart.RunCompleted when executed.
if iris session iris -U USER <<'IRIS'
if '$DATA(^VSCodeQuickstart.RunCompleted) do $zu(4, $job, 1)
halt
IRIS
then
  echo "Run method executed successfully."
else
  echo "The Run method has not been executed yet."
  exit 1
fi
