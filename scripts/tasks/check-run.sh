#!/bin/bash
set -e

# The Run method sets ^VSCodeQuickstart.RunCompleted when executed.
result=$(iris session iris -U USER <<'IRIS'
if $DATA(^VSCodeQuickstart.RunCompleted) {
    write 1,!
} else {
    write 0,!
}
IRIS
)

if [ "$result" != "1" ]; then
  echo "The Run method has not been executed yet."
  exit 1
fi

echo "Run method executed successfully."
