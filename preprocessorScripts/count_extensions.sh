#!/usr/bin/env bash

# This script counts file extensions from all CSV files in the current directory.
# Each line in a CSV file may contain one or more file paths separated by commas.
# Output: output.csv with columns Project, Extension, Count

output_file="../output.csv"
echo "Project, Extension, Count" > "$output_file"

# Iterate over all CSV files in current directory
for input_file in *.csv; do
  [[ -f "$input_file" ]] || continue  # skip if no CSV files

  declare -A counts
  project_name="${input_file%.*}"  # filename without extension

  # Read each line of the file
  while IFS= read -r line; do
    IFS=',' read -ra files <<< "$line"
    for file in "${files[@]}"; do
      file=$(echo "$file" | xargs) # trim spaces
      ext="${file##*.}"
      [[ "$file" == "$ext" ]] && continue  # skip if no extension
      ((counts["$ext"]++))
    done
  done < "$input_file"

  # Append results to output file, sorted by count (descending)
  for ext in "${!counts[@]}"; do
    echo "${project_name}, ${ext}, ${counts[$ext]}"
  done | sort -t',' -k3 -nr >> "$output_file"

  unset counts  # clear the associative array for next file
done

echo "✅ Analysis complete. Results saved to ${output_file}"
