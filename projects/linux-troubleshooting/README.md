# Linux Troubleshooting Mini-Project

A beginner Bash project that checks fictional logs, saves a report, and demonstrates a verified backup and restore.

## Requirements

Linux or Ubuntu WSL with Bash, grep, tar, diff, and mktemp.

## Run from the repository root

1. Open the project: `cd projects/linux-troubleshooting`
2. Check the sample logs: `bash scripts/check-logs.sh`
3. Create the output folder: `mkdir -p output`
4. Save the report: `bash scripts/check-logs.sh > output/report.txt`
5. Read the report: `cat output/report.txt`

## Expected results

- app.log: 1 error line(s)
- clean.log: 0 error line(s)

## Backup and restore

Run these commands from the project folder, in the same Bash session:

```bash
tar -czf output/sample-logs.tar.gz -C . sample-logs
tar -tzf output/sample-logs.tar.gz
RESTORE_DIR=$(mktemp -d "$PWD/output/restore.XXXXXX")
tar -xzf output/sample-logs.tar.gz -C "$RESTORE_DIR"
diff -r sample-logs "$RESTORE_DIR/sample-logs"
```

If diff prints nothing and returns exit status 0, the folder contents match. This does not verify every file permission or other metadata.

## Safety and limitations

- All included log messages are fictional.
- The checker counts lines containing the case-sensitive text ERROR; it does not diagnose or fix problems.
- Generated output is ignored by Git.
- Redirection and archive creation replace the named output files when repeated.
- Same-storage backups are practice only; real backups need separate, protected storage.
- Never commit real logs containing passwords, tokens, or personal data.
