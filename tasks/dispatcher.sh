#!/bin/bash
echo "=== Dispatcher ==="
echo "Next action:"
jq -r '.task' tasks/state.json
echo
echo "Queue:"
jq -r '.next[]' tasks/state.json 2>/dev/null | nl
