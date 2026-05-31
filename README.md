
```
# Put your OpenAI API KEY in an env file - `OPENAI_API_KEY=sk-proj-wLs9...`
.env

# Split the files in to individual PDFs
pdfseparate marked-register.pdf page-%03d.pdf

# Load the PDFs in to OpenAI user store & store references in `file_ids.csv`
./001-uploader.sh

# OCR the data and store as JSON
./002-process.sh

# Extract the TSV data to JSON
./003-to-cvs.sh

# Concat the TSVs
cat ./in/8-BQ-0* | grep -v difficulty > ./out/8-BQ.tsv
```

