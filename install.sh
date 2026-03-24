#!/bin/bash

# Get the directory of this script
SCRIPT_DIR=$(dirname "$(realpath "$0")")

# Check if the source line is already in ~/.bashrc
if ! grep -q "source $SCRIPT_DIR/bashrc-haoyu" ~/.bashrc; then
    # Append the source command to ~/.bashrc
    echo "source $SCRIPT_DIR/bashrc-haoyu" >> ~/.bashrc
    echo "Added source line to ~/.bashrc"
else
    echo "Source line already exists in ~/.bashrc"
fi
