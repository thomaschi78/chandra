#!/bin/bash

# Chandra OCR activation script
# This script activates the virtual environment for using Chandra

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Activating Chandra OCR virtual environment..."
source "$SCRIPT_DIR/venv/bin/activate"

echo ""
echo "Chandra OCR is ready! Available commands:"
echo "  - chandra <input> <output>        # Process documents"
echo "  - chandra_app                     # Launch web interface"
echo "  - chandra_vllm                    # Start vLLM server"
echo ""
echo "Examples:"
echo "  chandra document.pdf ./output --method hf"
echo "  chandra image.png ./output"
echo ""
echo "Type 'chandra --help' for more options."
echo ""

# Start a new shell with the venv activated
exec "$SHELL"
