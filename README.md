# Chandra OCR Setup

## About Chandra

Chandra is a highly accurate OCR model that converts images and PDFs into structured HTML/Markdown/JSON while preserving layout information. It excels at handling:
- Complex documents including tables and forms
- Handwriting recognition
- Form reconstruction with checkbox detection
- Mathematical notation
- Image extraction with captions
- 40+ languages

## Installation

Chandra has been successfully installed in a virtual environment with ARM64 Python (3.13.7).

### Setup Steps Completed:

```bash
# Created venv with native ARM64 homebrew Python
/opt/homebrew/bin/python3 -m venv venv

# Activated virtual environment
source venv/bin/activate

# Installed chandra-ocr (note: use python -m pip due to pip alias)
python -m pip install chandra-ocr
```

### How to Use:

Always activate the virtual environment before using Chandra:

**Option 1: Use the activation script (recommended)**
```bash
cd /Users/thomaschi/projects/chandra
source activate.sh
```

**Option 2: Manual activation**
```bash
cd /Users/thomaschi/projects/chandra
source venv/bin/activate
```

## Usage

You can use Chandra in three ways:

### 1. vLLM Server (Recommended for production)
```bash
# Start the server
chandra_vllm

# Process documents (in another terminal)
chandra input.pdf ./output
```

### 2. Local HuggingFace Method
```bash
chandra input.pdf ./output --method hf
```

### 3. Interactive Web Interface
```bash
chandra_app
```

## Output

Chandra generates:
- Markdown files
- HTML files
- JSON metadata
- Extracted images

All organized in subdirectories within your specified output folder.

## Testing

The `data/` folder is provided for storing test files. Place your PDFs, images, or documents there for testing.

```bash
# Example: Process a test file
source activate.sh
chandra data/test.pdf ./output --method hf
```

## Examples

See [EXAMPLES.md](EXAMPLES.md) for detailed usage examples and tips.

## Documentation

Full documentation: https://github.com/datalab-to/chandra
