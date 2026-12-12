# Private Amazon S3 Storage Lab

## What I did

- Created a general-purpose S3 bucket in Europe Stockholm, eu-north-1.
- Kept Block all public access enabled.
- Kept ACLs disabled.
- Confirmed SSE-S3 encryption.
- Uploaded practice.txt, containing only fictional learning text.
- Downloaded the object through my authorized AWS console session.
- Saved the downloaded copy locally.
- Compared the original and downloaded files using SHA-256.

## Result

Both file hashes matched exactly, verifying identical file contents.

## Important concepts

- A bucket holds objects.
- An object is a stored file with metadata.
- Permissions control access; encryption protects stored data.
- A private object does not need public access enabled for an authorized download.

## Cleanup

Cleanup complete: deleted the S3 practice object and empty bucket after verifying the download. Local copies and GitHub files were retained.

