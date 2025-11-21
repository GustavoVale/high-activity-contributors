#!/usr/bin/env bash

# Usage: ./count_extensions_single.sh input.csv
# Description:
#   Reads a CSV file where each line contains one or more file paths (separated by commas),
#   counts file extensions, and writes the results to ../output-[filename].csv

input_file="$1"

# Validate input
if [[ -z "$input_file" ]]; then
  echo "Usage: $0 <input_csv_file>"
  exit 1
fi

if [[ ! -f "$input_file" ]]; then
  echo "❌ File not found: $input_file"
  exit 1
fi

# Extract project name and define output path
project_name="$(basename "$input_file" .csv)"
output_file="../output-${project_name}.csv"

declare -A counts

# Read CSV lines
while IFS= read -r line; do
  IFS=',' read -ra files <<< "$line"
  for file in "${files[@]}"; do
    file=$(echo "$file" | xargs) # trim spaces
    ext="${file##*.}"
    [[ "$file" == "$ext" ]] && continue  # skip files without extension
    ((counts["$ext"]++))
  done
done < "$input_file"

# Write header to output file
echo "Project, Extension, Count" > "$output_file"

# Write sorted results
for ext in "${!counts[@]}"; do
  echo "${project_name}, ${ext}, ${counts[$ext]}"
done | sort -t',' -k3 -nr >> "$output_file"

echo "✅ Analysis complete."
echo "📄 Results saved to: $output_file"
