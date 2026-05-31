PROMPT=$(cat prompt.txt)

set -e

set -a
source .env
set +a

tail -n +2 file_ids.csv | while IFS=, read -r LOCAL_FILE FILE_ID; do
  BASE="${LOCAL_FILE:r}"

  jq -n \
    --arg model "gpt-5.5" \
    --arg file_id "$FILE_ID" \
    --arg prompt "$PROMPT" \
    '{
      model: $model,
      input: [
        {
          role: "user",
          content: [
            {
              type: "input_file",
              file_id: $file_id
            },
            {
              type: "input_text",
              text: $prompt
            }
          ]
        }
      ]
    }' > "requests/$BASE.request.json"

  echo "OCR $LOCAL_FILE..."

  curl -s https://api.openai.com/v1/responses \
    -H "Authorization: Bearer $OPENAI_API_KEY" \
    -H "Content-Type: application/json" \
    -d @"requests/$BASE.request.json" \
    > "responses/$BASE.response.json"

done

echo "Done. CSV files are in ./csv"

