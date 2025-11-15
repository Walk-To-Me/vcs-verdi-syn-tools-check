#!/bin/bash

#================================================================
# Script to run simulation flow
#
# It navigates into the 'src/' directory and executes:
#   1. make simv  (Compile the simulation)
#   2. make case0 (Run a specific testcase)
#   3. make verdi (Launch Verdi for debugging)
#
# The script will exit immediately if any command fails.
#================================================================

# --- Script Configuration ---
# Set strict mode: exit on error, exit on unset variable
set -euo pipefail

# --- Main Logic ---

# Define the source directory
SRC_DIR="sim_uvm"

# Get the absolute path of the script's directory for clarity in messages
SCRIPT_DIR=$(pwd)

echo "🚀 Starting simulation script..."
echo "--------------------------------------------------"
echo "Workspace: ${SCRIPT_DIR}"

# 1. Check if the source directory exists
if [ ! -d "${SRC_DIR}" ]; then
  echo "❌ Error: Directory '${SRC_DIR}' not found in '${SCRIPT_DIR}'."
  echo "Script terminated."
  exit 1
fi

# 2. Navigate into the source directory
# Using 'cd' here is safe because of 'set -e'. If cd fails, the script stops.
cd "${SRC_DIR}"
echo "✅ Changed directory to '$(pwd)'"
echo "--------------------------------------------------"

# 3. Execute the make commands sequentially
echo "▶️  Step 1: Compiling the simulator with 'make simv'..."
if make simv; then
  echo "✅ 'make simv' completed successfully."
  echo "--------------------------------------------------"

  echo "▶️  Step 2: Running the testcase with 'make case0'..."
  if make case0; then
    echo "✅ 'make case0' completed successfully."
    echo "--------------------------------------------------"

    echo "▶️  Step 3: Launching Verdi with 'make verdi'..."
    if make verdi; then
      echo "✅ 'make verdi' command issued."
    else
      echo "❌ Error: 'make verdi' failed."
      exit 1
    fi

  else
    echo "❌ Error: 'make case0' failed. Halting execution."
    exit 1
  fi

else
  echo "❌ Error: 'make simv' failed during compilation. Halting execution."
  exit 1
fi

echo "--------------------------------------------------"
echo "🎉 All commands executed successfully. Script finished."
echo ""
