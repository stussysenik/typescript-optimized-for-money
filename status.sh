#!/bin/bash
echo "=== TypeScript Optimized for Money ==="
echo "Wave: $(jq -r .wave tasks/state.json)"
echo "Task: $(jq -r .task tasks/state.json)"
echo
echo "Next:"
jq -r '.next[]' tasks/state.json 2>/dev/null | sed 's/^/  /'
echo
echo "Parked:"
jq -r '.parked[]' tasks/state.json 2>/dev/null | sed 's/^/  /'
