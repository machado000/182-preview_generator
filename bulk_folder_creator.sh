#!/bin/bash

# Idempotent script to create banner folders from banner_list.csv
# Uses mkdir -p which won't fail if directory already exists

echo "Creating banner folders..."

# Read TSV file (skip header) and extract folder names from linha_criativa column
tail -n +2 banner_list.tsv | while IFS=$'\t' read -r item linha_criativa veiculo tamanho tempo looping complexidade tipo iframe_src iframe_width iframe_height || [[ -n "$linha_criativa" ]]; do
    # Extract folder name from linha_criativa (e.g., banner_name -> banner_name)
    if [[ -n "$linha_criativa" && "$linha_criativa" != "linha_criativa" ]]; then
        folder=$(echo "$linha_criativa" | sed 's|^\./||' | sed 's|/.*$||')
        
        # Create folder if it doesn't exist (idempotent with -p flag)
        if [[ -n "$folder" ]]; then
            mkdir -p "$folder"
            echo "✓ $folder"
        fi
    fi
done

echo ""
echo "Done! All folders created successfully."