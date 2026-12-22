# Splunk SPL Cheatsheet (`SPLK-1001`)

Quick reference for the core exam domains (Search, Fields, Pipeline, Transforming Commands, Lookups, Alerts).

## 1. Search Optimization Order (Best Practice)

Filter as narrowly as possible **before** the first pipe `|`:

```spl
index=windows sourcetype=XmlWinEventLog:Security EventCode=4625 earliest=-24h
| fields _time, host, Account_Name, Source_Network_Address
| stats count by Account_Name, Source_Network_Address
| sort - count
```

## 2. Syntax Rules Frequently Tested

- Boolean operators **`AND`**, **`OR`**, **`NOT`** must be **UPPERCASE**.
- `=` field **names** are case-sensitive; field **values** are generally case-insensitive.
- Default order of precedence: `NOT` → `OR` → `AND` (always group with parentheses `(A OR B) AND C`).
- `index`, `host`, `source`, `sourcetype`, and `_time` are default fields.

## 3. Core Pipeline Commands

| Command | Purpose | Common Trap |
| :--- | :--- | :--- |
| `fields` | Include (`fields a, b`) or exclude (`fields - a`) fields | Improves performance when used early |
| `table` | Format output as columns | Only shows listed fields (removes others) |
| `rename` | Rename a field (`rename src as source_ip`) | Old field name is unavailable after rename |
| `dedup` | Remove duplicate events based on field(s) | Keeps the most recent event by default |
| `sort` | Sort ascending (`sort field`) or descending (`sort - field`) | Limit with `sort 10 - count` |
| `top` | Most frequent values | Defaults to **10** rows; adds `count` & `percent` |
| `rare` | Least frequent values | Defaults to **10** rows; adds `count` & `percent` |
| `stats` | Aggregate metrics (`count`, `dc`, `sum`, `avg`, `values`) | Use `by` clause to group (`stats count by user`) |
| `lookup` / `inputlookup` | Enrich events using CSV lookup definitions | Case-sensitive match by default unless configured |

## 4. Files in This Folder

- [detections.spl](./detections.spl) — Starter SOC detection queries (adapt `index=`, `sourcetype=`, and field names to match your Splunk TA/lab).
