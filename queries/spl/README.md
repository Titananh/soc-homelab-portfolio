# Splunk SPL cheatsheet

Working notes for the main `SPLK-1001` topics: basic search, fields, pipeline commands, statistical transforms, lookups, and alerts.

## Filter before the first pipe

Keep `index`, `sourcetype`, key terms, and time bounds before the first `|` so Splunk reads fewer events off disk:

```spl
index=windows sourcetype=XmlWinEventLog:Security EventCode=4625 earliest=-24h
| fields _time, host, Account_Name, Source_Network_Address
| stats count by Account_Name, Source_Network_Address
| sort - count
```

## Syntax details worth remembering

- `AND`, `OR`, and `NOT` must be uppercase.
- Field names are case-sensitive; searched field values are generally case-insensitive.
- Precedence is `NOT`, then `OR`, then `AND`. Group mixed conditions with parentheses like `(A OR B) AND C`.
- Default fields available on events include `index`, `host`, `source`, `sourcetype`, and `_time`.

## Core commands

| Command | What it does | Gotcha |
| :--- | :--- | :--- |
| `fields` | Keeps (`fields a, b`) or drops (`fields - a`) fields | Put it early to speed up searches |
| `table` | Prints listed columns | Drops every field not listed |
| `rename` | Renames a field (`rename src as source_ip`) | Old name stops working downstream |
| `dedup` | Removes duplicate rows for chosen field(s) | Keeps the newest event by default |
| `sort` | Sorts ascending (`sort f`) or descending (`sort - f`) | Pass a limit like `sort 10 - count` |
| `top` | Shows the most common values | Returns 10 rows by default with `count` and `percent` |
| `rare` | Shows the least common values | Returns 10 rows by default with `count` and `percent` |
| `stats` | Aggregates (`count`, `dc`, `sum`, `avg`, `values`) | Group with `by`, e.g. `stats count by user` |
| `lookup` / `inputlookup` | Enriches events from a CSV lookup | Matching is case-sensitive unless configured otherwise |

## Queries

See [detections.spl](./detections.spl). Adjust `index`, `sourcetype`, and field names to match your ingestion method (HEC JSON vs Windows add-on).
