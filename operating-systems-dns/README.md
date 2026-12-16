# Operating Systems — DNS Lookup Scripts

University coursework source snapshot containing Linux Bash and Windows batch attempts at an interactive DNS lookup utility. Original script logic is preserved; filenames have been simplified.

## Files and behaviour

- `dns_lookup.sh`: accepts a file of domain names or presents an interactive menu. Uses `host` and `awk` to extract IPv4 address results.
- `dns_lookup.bat`: submitted Windows implementation using `nslookup`, a menu and file input. This version contains known defects and should be treated as an unfinished coursework snapshot.

The accompanying submitted report was reviewed for context. It discusses process states, shortest-job-first scheduling, deadlock and resource allocation, server performance, and additional file-management scripting exercises. The report itself is not included here.

## Bash usage

Requires Bash, `host` and `awk`.

```sh
bash dns_lookup.sh
bash dns_lookup.sh domains.txt
```

Use one domain per line in the input file. DNS queries are sent to the machine's configured resolver when the script runs.

## Validation and limitations

- `bash -n dns_lookup.sh` passes. Live DNS behaviour has not been tested for this upload.
- Bash does not reject extra arguments, check dependency availability or validate input-file readability. Blank lines and lookup errors are not handled separately. The parser only captures IPv4 `has address` results.
- The Windows script has not been run on Windows. Its `elseif` syntax is invalid in cmd.exe; variable expansion inside parenthesised blocks and menu control flow also need correction.
- Windows output parsing can capture the DNS resolver's address and does not robustly distinguish answer addresses or handle IPv6/localised output. File paths and user input require safer handling.

This snapshot demonstrates coursework practice with functions/subroutines, loops, menus, file input and command output parsing. It is not a production DNS tool.
