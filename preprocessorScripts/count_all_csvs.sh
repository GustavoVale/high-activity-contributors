#!/usr/bin/env bash

# Output file
output_file="../filesCount-output.csv"

# Write header
echo "Filename,Total_Filepaths,Unique_Filepaths" > "$output_file"

# Loop through all CSV files in the current directory
for file in *.csv; do
  # Skip if no CSV files found
  [ -e "$file" ] || { echo "No CSV files found."; exit 1; }

  # Extract total filepaths (non-empty cells)
  total_count=$(cat "$file" | tr ',' '\n' | sed 's/^ *//;s/ *$//' | grep -v '^$' | wc -l)

  # Extract unique filepaths
  unique_count=$(cat "$file" | tr ',' '\n' | sed 's/^ *//;s/ *$//' | grep -v '^$' | sort -u | wc -l)

  # Append result to output CSV
  echo "${file},${total_count},${unique_count}" >> "$output_file"

  echo "Processed: $file → Total: $total_count | Unique: $unique_count"
done

echo
echo "✅ Results saved to $output_file"
