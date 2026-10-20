#!/bin/bash
set -e

# The debug session runs Greeter.Run, which stores the greeting in
# ^VSCodeQuickstart.LastGreeting. If the learner changed the `name`
# variable at the breakpoint, the stored greeting contains "Debugger".
if iris session iris -U USER <<'IRIS'
if $Get(^VSCodeQuickstart.LastGreeting)'["Debugger" do $zu(4, $job, 1)
halt
IRIS
then
  echo "Debug session completed with a modified variable."
else
  echo "The debug session has not run, or the variable was not changed to \"Debugger\"."
  exit 1
fi
