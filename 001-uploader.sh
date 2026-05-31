#!/bin/bash
set -euo pipefail

set -a
source .env
set +a

echo "local_file,openai_file_id" > file_ids.csv

for pdf in marked-register-pages/*.pdf; do
  echo "Uploading $pdf..."

  FILE_ID=$(
    curl -s https://api.openai.com/v1/files \
      -H "Authorization: Bearer $OPENAI_API_KEY" \
      -F purpose="user_data" \
      -F file=@"$pdf" |
    jq -r '.id'
  )

  echo "$pdf,$FILE_ID" >> file_ids.csv
done

echo "Done."
echo "Results written to file_ids.csv"
