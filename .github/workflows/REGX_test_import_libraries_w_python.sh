# Install nbcommands if not already installed
if ! command -v nbgrep &> /dev/null; then
    echo "nbcommands is not installed. Installing..."
    pip install nbcommands
fi

# Path for the output Python file
mkdir -p ./.github/workflows/testing
touch ./.github/workflows/testing/test_import_libraries.py
PYTHON_FILE="./.github/workflows/testing/test_import_libraries.py"

# Remove the output file if it already exists
rm -f "$PYTHON_FILE"

# Search for *.ipynb and *.py files recursively,
# skipping common virtual-environment folders
find . \
    -type d \( -name '.venv' -o -name 'venv' -o -name 'env' -o -name '.env' \) -prune -false \
    -o -type f \( -name '*.ipynb' -o -name '*.py' \) -print0 |
while IFS= read -r -d '' file; do
    if [[ "$file" == *.ipynb ]]; then
        # Extract import statements from Jupyter notebooks
        nbgrep "(?:from\s+(\w+(?:\.\w+)*)\s+import\s+(\*|\w+)(?:\s+as\s+\w+)?(?:,\s*\w+(?:\s+as\s+\w+)?)*|import\s+(\w+(?:\.\w+)*)\s+as\s+\w+(?:,\s*\w+(?:\s+as\s+\w+)?)*)|(?:^|\n)import\s+(\w+(?:\.\w+)*)\s+" "$file" \
            | grep -v 'nbgrep:' \
            | awk -F ':' '{sub(/^[^:]*:[^:]*:line [0-9]+:/, " ", $0)}1' \
            | sed 's/^[[:space:]]*//'
    else
        # Extract import statements from plain Python scripts
        grep -E '^\s*(from\s+[A-Za-z0-9_\.]+\s+import\s+.*|import\s+[A-Za-z0-9_\.]+)' "$file" \
            | sed 's/^[[:space:]]*//'
    fi
done | sort -u > "$PYTHON_FILE"

echo "<<<<<<< All extracted import statements from notebooks and Python scripts >>>>>>"
cat "$PYTHON_FILE"

# Generate test function
echo "" >> "$PYTHON_FILE.tmp"
echo "def test_import_libraries():" >> "$PYTHON_FILE.tmp"
echo "    try:" >> "$PYTHON_FILE.tmp"
grep "import" "$PYTHON_FILE" | sed 's/^/        /' >> "$PYTHON_FILE.tmp"
echo "    except ImportError as e:" >> "$PYTHON_FILE.tmp"
echo "        # If any of the libraries cannot be imported, the test will fail" >> "$PYTHON_FILE.tmp"
echo "        assert False, f\"Failed to import library: {e}\"" >> "$PYTHON_FILE.tmp"
echo "" >> "$PYTHON_FILE.tmp"
echo "    # If all libraries are imported successfully, the test passes" >> "$PYTHON_FILE.tmp"
echo "    assert True" >> "$PYTHON_FILE.tmp"

# Move the temporary file to the final location
mv "$PYTHON_FILE.tmp" "$PYTHON_FILE"
cat "$PYTHON_FILE"
