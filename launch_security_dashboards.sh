#!/bin/bash

# Quick launcher - simple alias for the vulnerability selector
# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"
./vulnerability_dashboard_selector.sh