#!/usr/bin/env bash
set -e

# Reproduction script for withdraw_dispute_sink issue using Algorand AlgoKit
# This script sets up a local Algorand network, builds the contracts, deploys them, and runs the test suite.
# Prerequisites:
#   - Python 3.12+ and Poetry installed
#   - AlgoKit CLI (v2.0+) installed and in PATH
#   - Docker running (required for algokit localnet)

if ! command -v algokit >/dev/null 2>&1; then
  echo "Algokit CLI not found. Install with: pip install algokit-cli"
  exit 1
fi

# Start Algorand local network (Docker containers)
algokit localnet start

# Build contracts (compile TEAL and generate typed clients)
algokit project run build

# Deploy contracts to the localnet
algokit project deploy localnet

# Run the full test suite to verify the fix
poetry run pytest tests/ -v

echo "Reproduction script completed successfully."
