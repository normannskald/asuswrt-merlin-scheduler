# Changelog

All notable changes to **Asuswrt-Merlin Scheduler (`asuswrt-merlin-scheduler`)** will be documented in this file.

## [1.2.1] - 2026-12-11

### Fixed
- **Web UI Slot & `menuTree.js` Race Condition (`/tmp/addonwebui.lock`)**: Aligned `mount_ui()` and `unmount_ui()` with the standard Asuswrt-Merlin shared lock `/tmp/addonwebui.lock` (using `flock -x` with an atomic `mkdir` fallback when `flock` is unavailable), wrapping slot allocation, ASP deployment, `menuTree.js` patching, and bind-mount refresh inside a single critical section.
- **Atomic Slot Claiming & In-Place Reuse**: Added `set -C` (`O_CREAT|O_EXCL`) atomic slot claiming to protect against non-locking addons, fixed fallback `am_get_webui_page()` semantics to match `/usr/sbin/helper.sh`, reused existing `AS_SCHEDULER_UI_PAGE` slots in-place during upgrades, and switched `menuTree.js` updates to PID-unique temporary files (`${MENUTREE_TMP}.new.$$`).

## [1.2.0] - 2026-12-08

### Added
- **Optional Custom `.sh` Scripts Bundling in Backup & Restore**: Added an **Include custom scripts (.sh)** / **Включить пользовательские скрипты (.sh)** checkbox next to **Save setting** (enabled by default). When checked, JSON backups automatically read and bundle the contents of custom `.sh` scripts from `/jffs/scripts/` referenced by Scheduler's tasks (excluding reserved Asuswrt-Merlin firmware hooks).
- **Guided Script Restoration & Conflict Protection on Import**: When importing a backup JSON that contains bundled `scripts`, Scheduler prompts whether to restore them to `/jffs/scripts/` (Cancel restores only settings and tasks), checks the router for existing filenames and asks once whether to overwrite conflicts or skip existing files, applies standard validation (`≤ 16 KB`, non-binary UTF-8, `CRLF → LF`, `chmod 755`, router-side `sh -n` check, reserved hook protection), and displays a detailed summary report with live progress indicators.

### Fixed
- **Binary File Guard on Script Read (`cmd_script_read`)**: Added NUL-byte detection to `cmd_script_read` in `scheduler.sh` so binary files in `/jffs/scripts/` are rejected cleanly with `code="binary"` during both script viewing and backup export.

## [1.1.1] - 2026-12-08

### Fixed
- **Timeout in Script Viewer & `.sh` Upload Validation (`check_xss_blacklist`)**: Asuswrt-Merlin `httpd` silently strips `action_script` values containing the substring `"script"` via `check_xss_blacklist()`. Renamed all script RPC actions to `scheduler_sh_check`, `scheduler_sh_save`, `scheduler_sh_read`, and `scheduler_sh_del`, and moved the response endpoint from `/user/scheduler_script.htm` to `/user/scheduler_sh.htm` so `service-event` triggers reliably on the router.
- **Large Script JSON Streaming**: `write_script_result_json()` now streams escaped script content directly to the temp file instead of buffering it in a shell variable, avoiding BusyBox shell size limits.

### Changed
- **Task List Table Header**: Renamed the managed tasks table title from **Добавить задачу / Add Task** to **Список задач / Task List**.

## [1.1.0] - 2026-12-08

### Added
- **`.sh` Script Upload & Live Validation in Task Modal**: Upload local `.sh` files (up to 16 KB) directly when adding or editing a task, with instant browser checks (`.sh` extension, size limit, non-binary UTF-8, warnings for `CRLF → LF`, `#!/bin/bash` on BusyBox `ash`, and missing shebang) plus immediate router-side `sh -n` syntax validation in `/tmp` RAM with zero JFFS flash writes until Save.
- **Deferred Atomic Save & Overwrite Protection**: Uploaded scripts are written atomically to `/jffs/scripts/` (via chunked Base64 over `amng_custom`, auto `CRLF → LF`, and `chmod 755`) only when clicking **Save**, with editable target filenames, protection against overwriting reserved Asuswrt-Merlin firmware hooks, overwrite confirmation on filename conflicts, and a collapsible line-numbered code preview.
- **Per-Task Script Viewer Modal**: Tasks referencing scripts in `/jffs/scripts/` display a **Code / Код** button opening a read-only viewer modal with line numbers, executable (`chmod +x`) status, file size, and clipboard copy.
- **Unused Script Cleanup Prompt**: Deleting a task whose `/jffs/scripts/` script is no longer referenced by any other managed or external cron job prompts whether to delete the script file from the router as well.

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
