#!/bin/zsh

NUXMV="/Users/timwilliams/Downloads/nuXmv-2.1.0-macos-universal/bin/nuXmv"
PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
RESULTS_DIR="$PROJECT_ROOT/results"

mkdir -p "$RESULTS_DIR"

echo "Running ideal (no faults) model..."
$NUXMV "$PROJECT_ROOT/model.smv" > "$RESULTS_DIR/ideal.txt"

echo "Running lossy (faulty) model..."
$NUXMV "$PROJECT_ROOT/model_lossy.smv" > "$RESULTS_DIR/lossy.txt"

echo "Done. Results in $RESULTS_DIR/ideal.txt and $RESULTS_DIR/lossy.txt"
