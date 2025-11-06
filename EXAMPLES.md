# Chandra OCR Examples

## Basic Usage

### Process a PDF with local HuggingFace model
```bash
chandra input.pdf ./output --method hf
```

### Process an image
```bash
chandra image.png ./output --method hf
```

### Process specific pages from a PDF
```bash
chandra document.pdf ./output --method hf --page-range "1-5,7,9-12"
```

## Advanced Options

### Control output files
```bash
# Don't save HTML files
chandra input.pdf ./output --method hf --no-html

# Don't include images
chandra input.pdf ./output --method hf --no-images

# Don't include headers and footers
chandra input.pdf ./output --method hf --no-headers-footers
```

### Performance tuning
```bash
# Adjust batch size for processing
chandra input.pdf ./output --method hf --batch-size 5

# Limit output tokens per page
chandra input.pdf ./output --method hf --max-output-tokens 4096
```

## Using vLLM Server (For Production)

### Terminal 1 - Start the server
```bash
source activate.sh
chandra_vllm
```

### Terminal 2 - Process documents
```bash
source activate.sh
chandra input.pdf ./output

# With parallel workers
chandra input.pdf ./output --max-workers 4

# With retry logic
chandra input.pdf ./output --max-retries 3
```

## Web Interface

Launch the interactive web application:
```bash
source activate.sh
chandra_app
```

Then open your browser to the URL shown in the terminal (typically http://localhost:8501).

## Output Structure

After processing a document, you'll get:

```
output/
├── input/              # Original input files
├── markdown/           # Converted markdown files
├── html/              # HTML versions (if --save-html)
├── json/              # Metadata and structured data
└── extracted_images/  # Images extracted from documents
```

## Tips

1. **First run will download the model** - This may take some time and requires a good internet connection

2. **Memory requirements** - Ensure you have enough RAM (recommended 16GB+) for processing large documents

3. **GPU acceleration** - If you have an Apple Silicon Mac, PyTorch will automatically use the Metal Performance Shaders for acceleration

4. **Best quality** - Use the HuggingFace method (`--method hf`) for best accuracy, or vLLM for faster batch processing
