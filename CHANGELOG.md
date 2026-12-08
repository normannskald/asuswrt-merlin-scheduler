# Changelog

All notable changes to **Asuswrt-Merlin Scheduler (`asuswrt-merlin-scheduler`)** will be documented in this file.

## [1.0.2] - 2026-12-08

### Fixed
- **Stuck toggle spinner in task row**: `pollStatusForToken()` previously invoked `applyParsedStatus(parsed)` (which re-rendered the tasks table) *before* `saveAndApplySilent()` reset `togglingRowIndex = -1`. Moved `applyParsedStatus(parsed)` into the `onMatch` callback *after* resetting `togglingRowIndex = -1`, and added `renderManagedTasksTable()` in the timeout fallback branch so the enable/disable icon updates immediately once saved.

## [1.0.1] - 2026-12-08

### Fixed
- **Disappearing tasks on immediate save & broken silent actions**: Switched silent form submissions (`saveAndApplySilent`, `runTaskNow`, `refreshAllFromRouter`, `checkAddonUpdate` fallback) from `/applyapp.cgi` to `/start_apply.htm` with `flag="background"` and `action_wait="0"`. Because `/applyapp.cgi` only wrote `amng_custom` without invoking `notify_services()`, `service-event` never ran and `scheduler_status.htm` remained stale, causing newly saved tasks to vanish on status reload. `/start_apply.htm` + `flag="background"` triggers `service-event` reliably without showing the blocking loading overlay or reloading the page.
- **Save-apply race protection (`save_tok`)**: Added a monotonic transient `scheduler_save_tok` echoed into `scheduler_status.htm` (`save_tok`) and polled via `pollStatusForToken()` after iframe load, preventing stale status snapshots from overwriting newly saved changes and preventing `304` ETag cache hits with sequence-numbered `xhrGet` cache-busters.

## [1.0.0] - 2026-12-08

### Added
- Native Asuswrt-Merlin Web UI addon integrated into **Administration (`menu_Setting`)** with dynamic `userX.asp` slot allocation and localized tab label (**Планировщик** / **Scheduler**).
- Full bilingual RU/EN interface automatically synchronized with router firmware `preferred_lang` / `ui_lang`, plus hover tooltips (`overlib`) for every UI element.
- Direct `cru` registration (`#sched_<id>#`) with zero wrapper overhead and zero flash wear, controlled by a global Enable/Disable master switch.
- Hybrid Schedule Builder in task modal: visual schedule configurator (Daily, Weekly Mon–Sun, Every N days, Monthly, Every N hours, Every N minutes + HH:MM) and raw 5-field Cron mode with live validation, human-readable description, and next 3 run times preview.
- Quick-fill Asuswrt-Merlin command presets (Reboot, Restart WAN, Restart dnsmasq, Restart Wi-Fi, Clear RAM cache, Restart WireGuard, Restart OpenVPN) and automatic discovery of custom user scripts in `/jffs/scripts/`.
- Inline **Run Now** execution console with exit code, duration (ms), stdout/stderr capture, 30s timeout protection, and confirmation guard for destructive commands.
- Read-only table of system/external `cru` tasks with human-readable schedule translations and live refresh.
- Recent `crond` & script syslog viewer with filtering and automatic detection of quiet `crond -l 9` mode.
- JSON backup export/import, surgical factory reset, GitHub update check & one-click update, and interactive CLI installer/uninstaller (`install.sh`).
