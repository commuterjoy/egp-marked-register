PROMPT=$(cat prompt.txt)

tail -n +2 file_ids.csv | while IFS=, read -r LOCAL_FILE FILE_ID; do
  BASE="${LOCAL_FILE:r}"

  echo "OCR $LOCAL_FILE..."

  jq -r '.output[].content[]? | select(.type=="output_text") | .text' \
    "responses/$BASE.response.json" \
    > "csv/$BASE.csv"

done

echo "Done. CSV files are in ./csv"

