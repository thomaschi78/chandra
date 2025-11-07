# Test Data

This folder contains test files for Chandra OCR processing.

## Usage

Place your test PDFs, images, or other documents here to process with Chandra.

### Example

```bash
# From the chandra directory
source activate.sh

# Process a test file
chandra data/test.pdf ./output --method hf
```

## Supported File Types

- PDF documents
- Images (PNG, JPG, JPEG, etc.)
- Any format supported by Chandra OCR

## Note

Test files placed in this directory will be tracked by git by default. If you want to keep files private, add them to `.gitignore`.
