#!/bin/sh
# ==============================================================================
# Scheduler Addon for Asuswrt-Merlin
# File: /jffs/addons/scheduler/scheduler.sh
# License: MIT
# Copyright (c) 2026 normannskald
# ==============================================================================

set -u
export PATH="/bin:/sbin:/usr/bin:/usr/sbin:/opt/bin:/opt/sbin:${PATH:-}"

# --- Global Paths & Constants (env-overridable for sandbox testing) ---
TAG="scheduler"
VERSION="1.2.1"
GITHUB_REPO="normannskald/asuswrt-merlin-scheduler"
RAW_URL="https://raw.githubusercontent.com/${GITHUB_REPO}/main"

ADDON_DIR="${SCHED_ADDON_DIR:-/jffs/addons/scheduler}"
WWW_USER_DIR="${SCHED_WWW_USER_DIR:-/www/user}"
JFFS_SCRIPTS_DIR="${SCHED_JFFS_SCRIPTS_DIR:-/jffs/scripts}"
CUSTOM_SETTINGS="${SCHED_CUSTOM_SETTINGS:-/jffs/addons/custom_settings.txt}"
SYSLOG_PATH="${SCHED_SYSLOG_PATH:-/tmp/syslog.log}"
MENUTREE_TMP="${SCHED_MENUTREE_TMP:-/tmp/menuTree.js}"
MENUTREE_WWW="${SCHED_MENUTREE_WWW:-/www/require/modules/menuTree.js}"
LOCKFILE="${SCHED_LOCKFILE:-/tmp/addonwebui.lock}"
SAVE_TOK_FILE="${SCHED_SAVE_TOK_FILE:-/tmp/scheduler_save_tok}"
RUN_TIMEOUT="${SCHED_RUN_TIMEOUT:-30}"

CONF_FILE="$ADDON_DIR/scheduler.conf"
TASKS_FILE="$ADDON_DIR/tasks.json"
PAGE_SOURCE="$ADDON_DIR/scheduler_page.asp"

STATUS_FILE="$WWW_USER_DIR/scheduler_status.htm"
CS_FILE="$WWW_USER_DIR/scheduler_cs.htm"
RUN_FILE="$WWW_USER_DIR/scheduler_run.htm"
SYSLOG_FILE="$WWW_USER_DIR/scheduler_syslog.htm"
UPDATE_FILE="$WWW_USER_DIR/scheduler_update.htm"
SCRIPT_FILE="$WWW_USER_DIR/scheduler_sh.htm"

SCRIPT_MAX_BYTES="${SCHED_SCRIPT_MAX_BYTES:-16384}"
SCRIPT_READ_MAX_BYTES="${SCHED_SCRIPT_READ_MAX_BYTES:-32768}"

SERVICES_START="$JFFS_SCRIPTS_DIR/services-start"
SERVICE_EVENT="$JFFS_SCRIPTS_DIR/service-event"
CRON_PREFIX="sched_"

# --- Configuration State Variables & Defaults ---
ENABLED="1"
SLOT="none"

# --- Source helper.sh if available, provide fallbacks for offline testing ---
if [ -f /usr/sbin/helper.sh ] && [ -z "${SCHED_WWW_USER_DIR:-}" ]; then
    . /usr/sbin/helper.sh
else
    am_get_webui_page() {
        am_webui_page="none"
        local i=1
        while [ "$i" -le 20 ]; do
            local p="${WWW_USER_DIR}/user${i}.asp"
            if [ -f "$p" ] && [ -n "${1:-}" ] && [ -f "$1" ]; then
                local m1=$(md5sum < "$1" 2>/dev/null)
                local m2=$(md5sum < "$p" 2>/dev/null)
                if [ -n "$m1" ] && [ "$m1" = "$m2" ]; then
                    am_webui_page="user${i}.asp"
                    return 0
                fi
            elif [ "$am_webui_page" = "none" ] && [ ! -f "$p" ]; then
                am_webui_page="user${i}.asp"
            fi
            i=$((i + 1))
        done
        [ "$am_webui_page" != "none" ] && return 0
        return 1
    }
fi

acquire_webui_lock_dir() {
    local lock_dir="${LOCKFILE}.dir"
    local tries=0
    while ! mkdir "$lock_dir" 2>/dev/null; do
        if [ -f "$lock_dir/pid" ]; then
            local owner_pid=$(cat "$lock_dir/pid" 2>/dev/null | tr -cd '0-9')
            if [ -n "$owner_pid" ] && ! kill -0 "$owner_pid" 2>/dev/null; then
                rm -rf "$lock_dir" 2>/dev/null || true
                continue
            fi
        fi
        tries=$((tries + 1))
        if [ "$tries" -ge 300 ]; then
            log "WARN: Timed out waiting for Web UI lock ($lock_dir); breaking stale lock."
            rm -rf "$lock_dir" 2>/dev/null || true
            mkdir "$lock_dir" 2>/dev/null && break
            return 1
        fi
        if has_cmd usleep; then
            usleep 100000 2>/dev/null || sleep 1
        else
            sleep 1
        fi
    done
    printf '%s\n' "$$" > "$lock_dir/pid" 2>/dev/null || true
    return 0
}

release_webui_lock_dir() {
    local lock_dir="${LOCKFILE}.dir"
    if [ -f "$lock_dir/pid" ]; then
        local owner_pid=$(cat "$lock_dir/pid" 2>/dev/null | tr -cd '0-9')
        if [ "$owner_pid" = "$$" ]; then
            rm -rf "$lock_dir" 2>/dev/null || true
        fi
    else
        rm -rf "$lock_dir" 2>/dev/null || true
    fi
}

has_cmd() {
    if [ -x /usr/bin/which ] || [ -x /bin/which ]; then
        which "$1" >/dev/null 2>&1
    else
        command -v "$1" >/dev/null 2>&1
    fi
}

# --- Logging & JSON Escaping ---
log() {
    logger -t "$TAG" "$*" 2>/dev/null || true
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" >&2
}

json_escape_str() {
    awk '
    BEGIN {
        for (i = 1; i < 32; i++) {
            c = sprintf("%c", i)
            ctrl[c] = 1
        }
        first = 1
    }
    {
        if (!first) printf "\\n"
        first = 0
        line = $0
        gsub(/\r/, "", line)
        out = ""
        n = length(line)
        for (i = 1; i <= n; i++) {
            ch = substr(line, i, 1)
            if (ch == "\\") out = out "\\\\"
            else if (ch == "\"") out = out "\\\""
            else if (ch == "\t") out = out "\\t"
            else if (ch in ctrl) out = out ""
            else out = out ch
        }
        printf "%s", out
    }'
}

json_escape_arg() {
    printf '%s' "$1" | json_escape_str
}

# --- Configuration Management ---
load_config() {
    ENABLED="1"
    SLOT="none"

    local script_ver="$VERSION"
    if [ -f "$CONF_FILE" ]; then
        . "$CONF_FILE"
    fi
    VERSION="$script_ver"

    if [ ! -f "$TASKS_FILE" ]; then
        mkdir -p "$ADDON_DIR"
        echo "[]" > "$TASKS_FILE"
        chmod 644 "$TASKS_FILE" 2>/dev/null || true
    fi
}

save_config() {
    mkdir -p "$ADDON_DIR"
    local tmp="$CONF_FILE.tmp.$$"
    cat << EOF > "$tmp"
ENABLED="${ENABLED:-1}"
SLOT="${SLOT:-none}"
VERSION="$VERSION"
LAST_UPDATE="$(date -u '+%Y-%m-%d %H:%M:%S' 2>/dev/null || date)"
EOF
    mv -f "$tmp" "$CONF_FILE"
    chmod 644 "$CONF_FILE" 2>/dev/null || true
}

# --- Cron Validation ---
# Validates a standard 5-field cron expression: min hour dom mon dow
validate_cron_expr() {
    local expr="${1:-}"
    [ -z "$expr" ] && return 1
    printf '%s' "$expr" | awk '
    function valid_part(part, minv, maxv,    a, n, i, tok, slash_arr, dash_arr, v, v1, v2, step, p_tmp) {
        if (part == "") return 0
        p_tmp = part
        gsub(/\//, "", p_tmp)
        if (p_tmp ~ /[^0-9*,-]/) return 0
        n = split(part, a, ",")
        for (i = 1; i <= n; i++) {
            tok = a[i]
            if (tok == "") return 0
            step = ""
            if (index(tok, "/") > 0) {
                if (split(tok, slash_arr, "/") != 2) return 0
                tok = slash_arr[1]
                step = slash_arr[2]
                if (step !~ /^[0-9]+$/ || (step + 0) < 1) return 0
            }
            if (tok == "*") continue
            if (index(tok, "-") > 0) {
                if (split(tok, dash_arr, "-") != 2) return 0
                if (dash_arr[1] !~ /^[0-9]+$/ || dash_arr[2] !~ /^[0-9]+$/) return 0
                v1 = dash_arr[1] + 0
                v2 = dash_arr[2] + 0
                if (v1 < minv || v2 > maxv || v1 > v2) return 0
            } else {
                if (tok !~ /^[0-9]+$/) return 0
                v = tok + 0
                if (v < minv || v > maxv) return 0
            }
        }
        return 1
    }
    BEGIN { ok = 0 }
    {
        line = line " " $0
    }
    END {
        gsub(/\r/, "", line)
        gsub(/^[ \t]+|[ \t]+$/, "", line)
        nf = split(line, f, /[ \t]+/)
        if (nf != 5) exit 1
        if (!valid_part(f[1], 0, 59)) exit 1
        if (!valid_part(f[2], 0, 23)) exit 1
        if (!valid_part(f[3], 1, 31)) exit 1
        if (!valid_part(f[4], 1, 12)) exit 1
        if (!valid_part(f[5], 0, 7)) exit 1
        ok = 1
        exit 0
    }'
}

# --- Character-Level JSON Array-of-Objects Parser for tasks.json ---
# Outputs one record per line delimited by ASCII Unit Separator (\037):
# id \037 enabled \037 cron \037 command \037 name \037 _
parse_tasks_tsv() {
    local file="${1:-$TASKS_FILE}"
    [ -f "$file" ] || return 0
    awk '
    BEGIN {
        us = sprintf("%c", 31)
        raw = ""
    }
    {
        gsub(/\r/, "", $0)
        raw = raw (raw == "" ? "" : " ") $0
    }
    END {
        len = length(raw)
        i = 1
        in_str = 0
        esc = 0
        brace_depth = 0
        expect_key = 0
        expect_colon = 0
        expect_val = 0
        reading_bare = 0
        cur_str = ""
        cur_key = ""
        bare_val = ""
        delete fields

        while (i <= len) {
            ch = substr(raw, i, 1)

            if (in_str) {
                if (esc) {
                    if (ch == "n" || ch == "r" || ch == "t") cur_str = cur_str " "
                    else cur_str = cur_str ch
                    esc = 0
                } else if (ch == "\\") {
                    esc = 1
                } else if (ch == "\"") {
                    in_str = 0
                    if (brace_depth == 1) {
                        if (expect_key) {
                            cur_key = cur_str
                            expect_key = 0
                            expect_colon = 1
                        } else if (expect_val) {
                            fields[cur_key] = cur_str
                            expect_val = 0
                            cur_key = ""
                        }
                    }
                    cur_str = ""
                } else {
                    if (ch != us) cur_str = cur_str ch
                }
                i++
                continue
            }

            if (reading_bare) {
                if (ch == " " || ch == "\t" || ch == "," || ch == "}" || ch == "]") {
                    reading_bare = 0
                    if (brace_depth == 1 && cur_key != "") {
                        fields[cur_key] = bare_val
                        cur_key = ""
                        expect_val = 0
                    }
                    bare_val = ""
                    # fall through to process delimiter ch
                } else {
                    bare_val = bare_val ch
                    i++
                    continue
                }
            }

            if (ch == "\"") {
                in_str = 1
                cur_str = ""
                i++
                continue
            }

            if (ch == "{") {
                brace_depth++
                if (brace_depth == 1) {
                    for (k in fields) delete fields[k]
                    expect_key = 1
                    expect_colon = 0
                    expect_val = 0
                    cur_key = ""
                }
                i++
                continue
            }

            if (ch == "}") {
                if (brace_depth == 1) {
                    tid = fields["id"]
                    ten = fields["enabled"]
                    tcron = fields["cron"]
                    tcmd = fields["command"]
                    tname = fields["name"]
                    if (ten == "true") ten = "1"
                    else if (ten == "false") ten = "0"
                    else if (ten == "") ten = "1"
                    gsub(us, "", tid)
                    gsub(us, "", tcron)
                    gsub(us, "", tcmd)
                    gsub(us, "", tname)
                    if (tcron != "" || tcmd != "") {
                        printf "%s%s%s%s%s%s%s%s%s%s_\n", tid, us, ten, us, tcron, us, tcmd, us, tname, us
                    }
                }
                if (brace_depth > 0) brace_depth--
                expect_key = 0
                expect_colon = 0
                expect_val = 0
                i++
                continue
            }

            if (brace_depth == 1) {
                if (ch == ":" && expect_colon) {
                    expect_colon = 0
                    expect_val = 1
                } else if (ch == "," && !expect_val) {
                    expect_key = 1
                    expect_colon = 0
                    cur_key = ""
                } else if (expect_val && ch != " " && ch != "\t" && ch != "\n") {
                    reading_bare = 1
                    bare_val = ch
                }
            }

            i++
        }
    }' "$file"
}

# --- Direct cru Synchronization ---
sync_cron() {
    load_config
    local us=$(printf '\037')

    # 1. Remove only scheduler-managed entries (#sched_<id>#)
    local existing_ids=$(cru l 2>/dev/null | sed -n "s/.*#\(${CRON_PREFIX}[^#]*\)#[[:space:]]*$/\1/p")
    if [ -n "$existing_ids" ]; then
        local eid
        for eid in $existing_ids; do
            cru d "$eid" 2>/dev/null || true
        done
    fi

    # 2. If globally disabled, leave all managed tasks unregistered
    if [ "${ENABLED:-0}" != "1" ]; then
        log "Scheduler is disabled globally; managed cron tasks cleared."
        return 0
    fi

    if [ ! -f "$TASKS_FILE" ] || [ ! -s "$TASKS_FILE" ]; then
        return 0
    fi

    local idx=0
    local active_count=0
    local tsv_tmp="/tmp/scheduler_tasks_$$.tsv"
    parse_tasks_tsv "$TASKS_FILE" > "$tsv_tmp"

    while IFS="$us" read -r t_id t_en t_cron t_cmd t_name _dummy; do
        idx=$((idx + 1))
        [ "$t_en" = "1" ] || continue

        local clean_id=$(printf '%s' "$t_id" | tr -cd 'a-zA-Z0-9_')
        [ -z "$clean_id" ] && clean_id="t${idx}"

        local clean_cron=$(printf '%s' "$t_cron" | awk '{$1=$1; print}')
        local clean_cmd=$(printf '%s' "$t_cmd" | tr -d '\r\n' | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')

        if [ -z "$clean_cmd" ]; then
            log "WARN: Skipping task '$clean_id' with empty command."
            continue
        fi

        if ! validate_cron_expr "$clean_cron"; then
            log "WARN: Skipping task '$clean_id' with invalid cron expression: $clean_cron"
            continue
        fi

        cru a "${CRON_PREFIX}${clean_id}" "${clean_cron} ${clean_cmd}" 2>/dev/null || {
            log "ERROR: Failed to register cru task '${CRON_PREFIX}${clean_id}'."
            continue
        }
        active_count=$((active_count + 1))
    done < "$tsv_tmp"

    rm -f "$tsv_tmp"
    log "Synced $active_count active managed task(s) directly to cru."
    return 0
}

# --- External cru & Active Managed Introspection ---
list_active_managed_ids_json() {
    cru l 2>/dev/null | awk -v pfx="$CRON_PREFIX" '
    BEGIN { printf "["; first = 1 }
    {
        if (match($0, /#[^#]+#[ \t]*$/)) {
            tag = substr($0, RSTART + 1, RLENGTH - 2)
            sub(/#[ \t]*$/, "", tag)
            if (index(tag, pfx) == 1) {
                id = substr(tag, length(pfx) + 1)
                if (!first) printf ", "
                first = 0
                gsub(/\\/, "\\\\", id)
                gsub(/"/, "\\\"", id)
                printf "\"%s\"", id
            }
        }
    }
    END { printf "]" }'
}

list_external_cron_json() {
    cru l 2>/dev/null | awk -v pfx="$CRON_PREFIX" '
    function jesc(s,    out, n, i, ch) {
        out = ""
        n = length(s)
        for (i = 1; i <= n; i++) {
            ch = substr(s, i, 1)
            if (ch == "\\") out = out "\\\\"
            else if (ch == "\"") out = out "\\\""
            else if (ch == "\t") out = out "\\t"
            else out = out ch
        }
        return out
    }
    BEGIN { printf "["; first = 1 }
    {
        line = $0
        gsub(/\r/, "", line)
        gsub(/^[ \t]+|[ \t]+$/, "", line)
        if (line == "" || substr(line, 1, 1) == "#") next

        job_id = ""
        if (match(line, /#[^#]+#[ \t]*$/)) {
            tag = substr(line, RSTART + 1)
            sub(/#[ \t]*$/, "", tag)
            job_id = tag
            if (index(job_id, pfx) == 1) next
            line = substr(line, 1, RSTART - 1)
            gsub(/[ \t]+$/, "", line)
        }

        # Extract first 5 cron fields and remainder as command
        rest = line
        cron = ""
        ok = 1
        for (k = 1; k <= 5; k++) {
            gsub(/^[ \t]+/, "", rest)
            if (match(rest, /^[^ \t]+/)) {
                f = substr(rest, 1, RLENGTH)
                cron = (cron == "" ? f : cron " " f)
                rest = substr(rest, RLENGTH + 1)
            } else {
                ok = 0
                break
            }
        }
        if (!ok) next
        gsub(/^[ \t]+/, "", rest)

        if (!first) printf ", "
        first = 0
        printf "{\"id\": \"%s\", \"cron\": \"%s\", \"command\": \"%s\"}", jesc(job_id), jesc(cron), jesc(rest)
    }
    END { printf "]" }'
}

# --- Script Name & Reserved Firmware Hook Validation ---
is_reserved_jffs_script() {
    local name="${1:-}"
    [ -z "$name" ] && return 0
    local stem="${name%.sh}"
    case "$name" in
        .*|*.bak|*.tmp) return 0 ;;
    esac
    case "$name" in
        init-start|services-start|services-stop|wan-start|wan-event|firewall-start|nat-start|\
        dnsmasq.postconf|post-mount|pre-mount|unmount|service-event|service-event-end|\
        ddns-start|openvpn-event|wgclient-start|wgclient-stop|wgserver-start|wgserver-stop|\
        smb.postconf|smb.conf.add|update-notification|ledsoff|ledson|cru-script)
            return 0
            ;;
    esac
    case "$stem" in
        init-start|services-start|services-stop|wan-start|wan-event|firewall-start|nat-start|\
        dnsmasq.postconf|post-mount|pre-mount|unmount|service-event|service-event-end|\
        ddns-start|openvpn-event|wgclient-start|wgclient-stop|wgserver-start|wgserver-stop|\
        smb.postconf|smb.conf.add|update-notification|ledsoff|ledson|cru-script)
            return 0
            ;;
    esac
    return 1
}

# Returns: 0 = valid, 1 = invalid format/traversal, 2 = reserved firmware hook
validate_script_name() {
    local name="${1:-}"
    local require_sh="${2:-1}"
    [ -z "$name" ] && return 1
    [ "${#name}" -gt 64 ] && return 1
    case "$name" in
        */*|*\\*|*..*) return 1 ;;
    esac
    if is_reserved_jffs_script "$name"; then
        return 2
    fi
    if ! printf '%s\n' "$name" | awk -v req_sh="$require_sh" '
        { s = $0 }
        END {
            if (NR != 1) exit 1
            if (req_sh == "1") {
                exit (s ~ /^[a-zA-Z0-9][a-zA-Z0-9._-]*\.sh$/ ? 0 : 1)
            } else {
                exit (s ~ /^[a-zA-Z0-9][a-zA-Z0-9._-]*$/ ? 0 : 1)
            }
        }'; then
        return 1
    fi
    return 0
}

# --- Auto-Discovery of Custom Scripts in /jffs/scripts/ ---
discover_jffs_scripts_json() {
    if [ ! -d "$JFFS_SCRIPTS_DIR" ]; then
        echo "[]"
        return 0
    fi

    local first=1
    printf '['
    for f in "$JFFS_SCRIPTS_DIR"/*; do
        [ -f "$f" ] || continue
        local base=$(basename "$f")
        if is_reserved_jffs_script "$base"; then
            continue
        fi
        local is_exec="false"
        [ -x "$f" ] && is_exec="true"
        local esc_name=$(json_escape_arg "$base")
        local esc_path=$(json_escape_arg "$f")
        if [ "$first" -eq 0 ]; then
            printf ', '
        fi
        first=0
        printf '{"name": "%s", "path": "%s", "executable": %s}' "$esc_name" "$esc_path" "$is_exec"
    done
    printf ']'
}

# --- Syslog & crond Diagnostics ---
generate_syslog_json() {
    mkdir -p "$WWW_USER_DIR"

    local crond_pid="0"
    local crond_running="false"
    local crond_cmd=""
    local crond_quiet="false"

    local ps_out=""
    ps_out=$(ps w 2>/dev/null || ps 2>/dev/null || true)
    if [ -n "$ps_out" ]; then
        local crond_line=$(printf '%s\n' "$ps_out" | grep -E '(^|[ /])crond([[:space:]]|$)' | grep -v grep | head -n 1 || true)
        if [ -n "$crond_line" ]; then
            crond_running="true"
            crond_pid=$(printf '%s' "$crond_line" | awk '{print $1}')
            crond_cmd=$(printf '%s' "$crond_line" | sed 's/^[[:space:]]*[0-9]*[[:space:]]*[^[:space:]]*[[:space:]]*[^[:space:]]*[[:space:]]*//')
            if printf '%s' "$crond_line" | grep -qE '(^|[[:space:]])-l[[:space:]]*(8|9)([[:space:]]|$)'; then
                crond_quiet="true"
            fi
        fi
    fi

    # Collect custom script basenames (with and without .sh) from tasks.json for syslog matching
    local us=$(printf '\037')
    local pattern="crond|scheduler:|cron\.update"
    if [ -f "$TASKS_FILE" ] && [ -s "$TASKS_FILE" ]; then
        local tsv_tmp="/tmp/scheduler_syslog_tags_$$.tsv"
        parse_tasks_tsv "$TASKS_FILE" > "$tsv_tmp"
        while IFS="$us" read -r _id _en _cron t_cmd _name _dummy; do
            local first_tok=$(printf '%s' "$t_cmd" | awk '{print $1}')
            case "$first_tok" in
                /*)
                    local b=$(basename "$first_tok" 2>/dev/null || true)
                    local b_no_sh="${b%.sh}"
                    local safe_b=$(printf '%s' "$b_no_sh" | tr -cd 'a-zA-Z0-9_-')
                    if [ -n "$safe_b" ] && [ ${#safe_b} -ge 3 ]; then
                        pattern="${pattern}|${safe_b}"
                    fi
                    ;;
            esac
        done < "$tsv_tmp"
        rm -f "$tsv_tmp"
    fi

    local lines_json="[]"
    if [ -f "$SYSLOG_PATH" ]; then
        lines_json=$(tail -n 2000 "$SYSLOG_PATH" 2>/dev/null | grep -E "$pattern" 2>/dev/null | tail -n 80 | awk '
        BEGIN {
            for (i = 1; i < 32; i++) ctrl[sprintf("%c", i)] = 1
            printf "["
            first = 1
        }
        {
            line = $0
            gsub(/\r/, "", line)
            out = ""
            n = length(line)
            for (i = 1; i <= n; i++) {
                ch = substr(line, i, 1)
                if (ch == "\\") out = out "\\\\"
                else if (ch == "\"") out = out "\\\""
                else if (ch == "\t") out = out "\\t"
                else if (ch in ctrl) out = out ""
                else out = out ch
            }
            if (!first) printf ", "
            first = 0
            printf "\"%s\"", out
        }
        END { printf "]" }')
    fi

    local esc_cmd=$(json_escape_arg "$crond_cmd")
    local esc_pat=$(json_escape_arg "$pattern")
    local tmp_sys="/tmp/scheduler_syslog.tmp.$$"
    cat << EOF > "$tmp_sys"
{
  "crond_running": $crond_running,
  "crond_pid": ${crond_pid:-0},
  "crond_cmd": "$esc_cmd",
  "crond_quiet": $crond_quiet,
  "pattern": "$esc_pat",
  "lines": $lines_json
}
EOF
    mv -f "$tmp_sys" "$SYSLOG_FILE"
    chmod 644 "$SYSLOG_FILE" 2>/dev/null || true
}

# --- Status Generation ---
update_status() {
    mkdir -p "$WWW_USER_DIR"

    local crond_pid="0"
    local crond_running="false"
    if has_cmd pidof; then
        local pids=$(pidof crond 2>/dev/null || true)
        if [ -n "$pids" ]; then
            crond_pid=$(printf '%s' "$pids" | awk '{print $1}')
            crond_running="true"
        fi
    fi
    if [ "$crond_running" = "false" ]; then
        local ps_pid=$(ps 2>/dev/null | grep -E '(^|[ /])crond([[:space:]]|$)' | grep -v grep | awk '{print $1}' | head -n 1 || true)
        if [ -n "$ps_pid" ]; then
            crond_pid="$ps_pid"
            crond_running="true"
        fi
    fi

    local tasks_json="[]"
    if [ -f "$TASKS_FILE" ] && [ -s "$TASKS_FILE" ]; then
        tasks_json=$(cat "$TASKS_FILE" 2>/dev/null || echo "[]")
    fi

    local active_ids_json=$(list_active_managed_ids_json)
    local ext_json=$(list_external_cron_json)
    local scripts_json=$(discover_jffs_scripts_json)

    local managed_count=0
    local us=$(printf '\037')
    if [ -f "$TASKS_FILE" ] && [ -s "$TASKS_FILE" ]; then
        managed_count=$(parse_tasks_tsv "$TASKS_FILE" | wc -l | tr -dc '0-9')
        [ -n "$managed_count" ] || managed_count=0
    fi

    local active_managed_count=$(cru l 2>/dev/null | grep -c "#${CRON_PREFIX}[^#]*#[[:space:]]*$" || true)
    [ -n "$active_managed_count" ] || active_managed_count=0

    local external_count=$(cru l 2>/dev/null | awk -v pfx="$CRON_PREFIX" '
    BEGIN { cnt = 0 }
    {
        line = $0; gsub(/\r/, "", line); gsub(/^[ \t]+|[ \t]+$/, "", line)
        if (line == "" || substr(line, 1, 1) == "#") next
        if (match(line, /#[^#]+#[ \t]*$/)) {
            tag = substr(line, RSTART + 1)
            sub(/#[ \t]*$/, "", tag)
            if (index(tag, pfx) == 1) next
        }
        cnt++
    }
    END { print cnt }')
    [ -n "$external_count" ] || external_count=0

    local router_time=$(date '+%Y-%m-%d %H:%M:%S' 2>/dev/null || echo "")

    local cur_tok="$SAVE_TOK"
    if [ -z "$cur_tok" ] && [ -f "$SAVE_TOK_FILE" ]; then
        cur_tok=$(cat "$SAVE_TOK_FILE" 2>/dev/null | tr -cd 'a-zA-Z0-9_-')
    fi

    local tmp_stat="/tmp/scheduler_status.tmp.$$"
    cat << EOF > "$tmp_stat"
{
  "version": "$VERSION",
  "save_tok": "$cur_tok",
  "enabled": ${ENABLED:-0},
  "service_status": "$([ "${ENABLED:-0}" = "1" ] && echo "running" || echo "stopped")",
  "crond_running": $crond_running,
  "crond_pid": ${crond_pid:-0},
  "slot": "${SLOT:-none}",
  "managed_count": ${managed_count:-0},
  "managed_active_count": ${active_managed_count:-0},
  "external_count": ${external_count:-0},
  "router_time": "$router_time",
  "active_managed_ids": $active_ids_json,
  "tasks": $tasks_json,
  "external_jobs": $ext_json,
  "discovered_scripts": $scripts_json
}
EOF
    mv -f "$tmp_stat" "$STATUS_FILE"
    chmod 644 "$STATUS_FILE" 2>/dev/null || true
}

# --- Transient Settings Handling ---
RUN_CMD_B64=""
RUN_REQ_ID=""
SAVE_TOK=""
SCR_REQ_ID=""
SCR_NAME=""
SCR_CNT="0"
SCR_OVERWRITE="0"
SCR_CHUNKS_DIR=""

decode_b64() {
    local b64_data=$(printf '%s' "$1" | tr -cd 'A-Za-z0-9+/=')
    [ -z "$b64_data" ] && return 1
    if has_cmd base64; then
        printf '%s' "$b64_data" | base64 -d 2>/dev/null
    elif has_cmd openssl; then
        printf '%s' "$b64_data" | openssl base64 -d -A 2>/dev/null
    else
        return 1
    fi
}

decode_b64_stdin() {
    if has_cmd base64; then
        tr -cd 'A-Za-z0-9+/=' | base64 -d 2>/dev/null
    elif has_cmd openssl; then
        tr -cd 'A-Za-z0-9+/=' | openssl base64 -d -A 2>/dev/null
    else
        return 1
    fi
}

cleanup_script_chunks() {
    if [ -n "${SCR_CHUNKS_DIR:-}" ] && [ -d "$SCR_CHUNKS_DIR" ]; then
        rm -rf "$SCR_CHUNKS_DIR"
    fi
    SCR_CHUNKS_DIR=""
}

parse_transient_settings() {
    local trans_file="$1"
    [ ! -f "$trans_file" ] && return 0

    local config_changed=0
    while IFS= read -r line || [ -n "$line" ]; do
        local key=$(printf '%s' "$line" | sed 's/[= ].*//')
        local val=""
        if printf '%s' "$line" | grep -q '[= ]'; then
            val=$(printf '%s' "$line" | sed 's/^[^= ]*[= ]//')
        fi
        case "$key" in
            scheduler_enable|scheduler_enabled)
                local raw_en=$(printf '%s' "$val" | tr -cd '01')
                [ "$raw_en" = "1" ] && ENABLED="1" || ENABLED="0"
                config_changed=1
                ;;
            scheduler_tasks_b64)
                local tmp_dec="/tmp/scheduler_dec_$$.json"
                if decode_b64 "$val" > "$tmp_dec" 2>/dev/null && [ -s "$tmp_dec" ]; then
                    if awk 'BEGIN{ok=0}{b=b $0}END{gsub(/^[ \t\r\n]+|[ \t\r\n]+$/,"",b); if(substr(b,1,1)=="[" && substr(b,length(b),1)=="]") ok=1; exit(ok?0:1)}' "$tmp_dec"; then
                        mv -f "$tmp_dec" "$TASKS_FILE"
                        chmod 644 "$TASKS_FILE" 2>/dev/null || true
                        config_changed=1
                    else
                        log "WARN: Ignored malformed tasks JSON payload."
                        rm -f "$tmp_dec"
                    fi
                else
                    rm -f "$tmp_dec"
                fi
                ;;
            scheduler_run_b64)
                RUN_CMD_B64=$(printf '%s' "$val" | tr -cd 'A-Za-z0-9+/=')
                ;;
            scheduler_run_req_id)
                RUN_REQ_ID=$(printf '%s' "$val" | tr -cd 'a-zA-Z0-9_-')
                ;;
            scheduler_save_tok)
                SAVE_TOK=$(printf '%s' "$val" | tr -cd 'a-zA-Z0-9_-')
                if [ -n "$SAVE_TOK" ]; then
                    printf '%s\n' "$SAVE_TOK" > "$SAVE_TOK_FILE" 2>/dev/null || true
                fi
                ;;
            scheduler_scr_req_id)
                SCR_REQ_ID=$(printf '%s' "$val" | tr -cd 'a-zA-Z0-9_-')
                ;;
            scheduler_scr_name)
                SCR_NAME=$(printf '%s' "$val" | tr -d '\r\n')
                ;;
            scheduler_scr_cnt)
                SCR_CNT=$(printf '%s' "$val" | tr -cd '0-9')
                [ -z "$SCR_CNT" ] && SCR_CNT="0"
                ;;
            scheduler_scr_overwrite)
                SCR_OVERWRITE=$(printf '%s' "$val" | tr -cd '01')
                [ -z "$SCR_OVERWRITE" ] && SCR_OVERWRITE="0"
                ;;
            scheduler_scr_c[0-9]*)
                local cidx="${key#scheduler_scr_c}"
                case "$cidx" in
                    ""|*[!0-9]*) ;;
                    *)
                        if [ "$cidx" -le 32 ] 2>/dev/null; then
                            if [ -z "$SCR_CHUNKS_DIR" ]; then
                                SCR_CHUNKS_DIR="/tmp/scheduler_scr_chunks_$$"
                                rm -rf "$SCR_CHUNKS_DIR"
                                mkdir -p "$SCR_CHUNKS_DIR"
                            fi
                            printf '%s' "$val" | tr -cd 'A-Za-z0-9+/=' > "$SCR_CHUNKS_DIR/$cidx"
                        fi
                        ;;
                esac
                ;;
        esac
    done < "$trans_file"

    if [ "$config_changed" = "1" ]; then
        save_config
    fi
}

consume_transient_settings() {
    if [ -f "$CUSTOM_SETTINGS" ] && grep -q '^scheduler_' "$CUSTOM_SETTINGS" 2>/dev/null; then
        local trans="/tmp/scheduler_transient_$$.tmp"
        grep '^scheduler_' "$CUSTOM_SETTINGS" > "$trans" 2>/dev/null || true
        sed -i '/^scheduler_/d' "$CUSTOM_SETTINGS" 2>/dev/null || true
        parse_transient_settings "$trans"
        rm -f "$trans"
    fi
}

# --- Portable Process-Tree Termination & Run Now ---
kill_process_tree() {
    local root_pid="$1"
    local sig="${2:-TERM}"
    [ -z "$root_pid" ] && return 0

    if has_cmd pkill; then
        pkill "-${sig}" -P "$root_pid" 2>/dev/null || true
    else
        # Fallback via ps scanning PPIDs if supported
        local child_pids=$(ps -o pid,ppid 2>/dev/null | awk -v p="$root_pid" '$2 == p { print $1 }' || true)
        local c
        for c in $child_pids; do
            kill "-${sig}" "$c" 2>/dev/null || true
        done
    fi
    kill "-${sig}" "$root_pid" 2>/dev/null || true
}

get_uptime_ms() {
    if [ -r /proc/uptime ]; then
        awk '{printf "%d\n", $1 * 1000}' /proc/uptime 2>/dev/null || echo "0"
    else
        local s=$(date +%s 2>/dev/null || echo "0")
        echo $((s * 1000))
    fi
}

cmd_run_now() {
    local arg_id="${1:-}"
    local run_cmd=""
    local req_id="${RUN_REQ_ID:-cli}"

    if [ -n "$RUN_CMD_B64" ]; then
        run_cmd=$(decode_b64 "$RUN_CMD_B64" 2>/dev/null || true)
    elif [ -n "$arg_id" ]; then
        local us=$(printf '\037')
        local tsv_tmp="/tmp/scheduler_run_lookup_$$.tsv"
        parse_tasks_tsv "$TASKS_FILE" > "$tsv_tmp"
        while IFS="$us" read -r t_id _en _cron t_cmd _name _dummy; do
            if [ "$t_id" = "$arg_id" ]; then
                run_cmd="$t_cmd"
                req_id="$t_id"
                break
            fi
        done < "$tsv_tmp"
        rm -f "$tsv_tmp"
    fi

    run_cmd=$(printf '%s' "$run_cmd" | tr -d '\r\n' | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
    mkdir -p "$WWW_USER_DIR"

    if [ -z "$run_cmd" ]; then
        local tmp_err="/tmp/scheduler_run.tmp.$$"
        cat << EOF > "$tmp_err"
{
  "req_id": "$(json_escape_arg "$req_id")",
  "command": "",
  "exit_code": 1,
  "timed_out": false,
  "time_ms": 0,
  "timestamp": "$(date '+%Y-%m-%d %H:%M:%S' 2>/dev/null || echo "")",
  "output": "ERROR: Empty command or task not found."
}
EOF
        mv -f "$tmp_err" "$RUN_FILE"
        chmod 644 "$RUN_FILE" 2>/dev/null || true
        cat "$RUN_FILE"
        return 1
    fi

    local out_tmp="/tmp/scheduler_run_out_$$.tmp"
    local rc_tmp="/tmp/scheduler_run_rc_$$.tmp"
    : > "$out_tmp"
    rm -f "$rc_tmp"

    local t_start=$(get_uptime_ms)
    local timeout_sec="${RUN_TIMEOUT:-30}"

    (
        sh -c "$run_cmd" >"$out_tmp" 2>&1
        echo "$?" > "$rc_tmp"
    ) &
    local child_pid=$!

    local timed_out="false"
    local use_usleep=0
    if has_cmd usleep; then
        use_usleep=1
    fi

    local elapsed_ticks=0
    local max_ticks="$timeout_sec"
    if [ "$use_usleep" -eq 1 ]; then
        max_ticks=$((timeout_sec * 5))
    fi

    while kill -0 "$child_pid" 2>/dev/null; do
        if [ "$elapsed_ticks" -ge "$max_ticks" ]; then
            timed_out="true"
            kill_process_tree "$child_pid" TERM
            sleep 1
            kill_process_tree "$child_pid" KILL
            break
        fi
        if [ "$use_usleep" -eq 1 ]; then
            usleep 200000 2>/dev/null || sleep 1
        else
            sleep 1
        fi
        elapsed_ticks=$((elapsed_ticks + 1))
    done

    wait "$child_pid" 2>/dev/null || true

    local t_end=$(get_uptime_ms)
    local t_diff=$((t_end - t_start))
    [ "$t_diff" -lt 0 ] && t_diff=0

    local exit_code=0
    if [ "$timed_out" = "true" ]; then
        exit_code=124
    elif [ -f "$rc_tmp" ]; then
        exit_code=$(cat "$rc_tmp" 2>/dev/null | tr -cd '0-9')
        [ -z "$exit_code" ] && exit_code=1
    fi

    local out_esc=""
    if [ -s "$out_tmp" ]; then
        local out_bytes=$(wc -c < "$out_tmp" 2>/dev/null | tr -cd '0-9')
        if [ -n "$out_bytes" ] && [ "$out_bytes" -gt 8192 ]; then
            out_esc=$(head -c 8192 "$out_tmp" | json_escape_str)
            out_esc="${out_esc}\\n... [truncated to 8192 bytes]"
        else
            out_esc=$(json_escape_str < "$out_tmp")
        fi
    fi

    rm -f "$out_tmp" "$rc_tmp"

    local cmd_esc=$(json_escape_arg "$run_cmd")
    local req_esc=$(json_escape_arg "$req_id")
    local ts=$(date '+%Y-%m-%d %H:%M:%S' 2>/dev/null || echo "")

    local tmp_run="/tmp/scheduler_run.tmp.$$"
    cat << EOF > "$tmp_run"
{
  "req_id": "$req_esc",
  "command": "$cmd_esc",
  "exit_code": $exit_code,
  "timed_out": $timed_out,
  "time_ms": $t_diff,
  "timestamp": "$ts",
  "output": "$out_esc"
}
EOF
    mv -f "$tmp_run" "$RUN_FILE"
    chmod 644 "$RUN_FILE" 2>/dev/null || true

    log "Manual run [$req_id]: rc=$exit_code timed_out=$timed_out (${t_diff}ms) cmd=$run_cmd"
    update_status
    generate_syslog_json
    cat "$RUN_FILE"
    return 0
}

# --- Custom Script Upload Check, Save, Read & Delete ---
# Globals populated by prepare_staged_script_tmp for caller response building
STAGED_ERR_CODE=""
STAGED_ERR_MSG=""
STAGED_SIZE=0

write_script_result_json() {
    local req_id="${1:-}"
    local action="${2:-}"
    local ok="${3:-false}"
    local code="${4:-}"
    local name="${5:-}"
    local path="${6:-}"
    local size="${7:-0}"
    local exists="${8:-false}"
    local executable="${9:-false}"
    local truncated="${10:-false}"
    local content_file="${11:-}"
    local err_msg="${12:-}"

    mkdir -p "$WWW_USER_DIR"
    local tmp_scr="/tmp/scheduler_script.tmp.$$"
    {
        printf '{\n'
        printf '  "req_id": "%s",\n' "$(json_escape_arg "$req_id")"
        printf '  "action": "%s",\n' "$(json_escape_arg "$action")"
        printf '  "ok": %s,\n' "$ok"
        printf '  "code": "%s",\n' "$(json_escape_arg "$code")"
        printf '  "name": "%s",\n' "$(json_escape_arg "$name")"
        printf '  "path": "%s",\n' "$(json_escape_arg "$path")"
        printf '  "size": %s,\n' "${size:-0}"
        printf '  "exists": %s,\n' "$exists"
        printf '  "executable": %s,\n' "$executable"
        printf '  "truncated": %s,\n' "$truncated"
        printf '  "content": "'
        if [ -n "$content_file" ] && [ -f "$content_file" ] && [ -s "$content_file" ]; then
            json_escape_str < "$content_file"
        fi
        printf '",\n'
        printf '  "error": "%s"\n' "$(json_escape_arg "$err_msg")"
        printf '}\n'
    } > "$tmp_scr"
    mv -f "$tmp_scr" "$SCRIPT_FILE"
    chmod 644 "$SCRIPT_FILE" 2>/dev/null || true
}

prepare_staged_script_tmp() {
    local out_lf="$1"
    STAGED_ERR_CODE=""
    STAGED_ERR_MSG=""
    STAGED_SIZE=0

    validate_script_name "$SCR_NAME" 1
    local vrc=$?
    if [ "$vrc" -eq 2 ]; then
        STAGED_ERR_CODE="reserved"
        STAGED_ERR_MSG="Reserved Asuswrt-Merlin hook script name is not allowed."
        return 1
    elif [ "$vrc" -ne 0 ]; then
        STAGED_ERR_CODE="invalid_name"
        STAGED_ERR_MSG="Invalid script filename (must be a safe *.sh filename)."
        return 1
    fi

    local cnt="${SCR_CNT:-0}"
    case "$cnt" in
        ""|*[!0-9]*) cnt=0 ;;
    esac
    if [ "$cnt" -lt 1 ] || [ "$cnt" -gt 24 ] || [ -z "$SCR_CHUNKS_DIR" ] || [ ! -d "$SCR_CHUNKS_DIR" ]; then
        STAGED_ERR_CODE="invalid_payload"
        STAGED_ERR_MSG="Missing or invalid script chunk metadata."
        return 1
    fi

    local tmp_b64="/tmp/scheduler_scr_b64_$$.tmp"
    local tmp_raw="/tmp/scheduler_scr_raw_$$.tmp"
    local tmp_err="/tmp/scheduler_scr_err_$$.tmp"
    : > "$tmp_b64"

    local i=0
    while [ "$i" -lt "$cnt" ]; do
        if [ ! -f "$SCR_CHUNKS_DIR/$i" ]; then
            rm -f "$tmp_b64" "$tmp_raw" "$tmp_err"
            STAGED_ERR_CODE="invalid_payload"
            STAGED_ERR_MSG="Missing script chunk $i."
            return 1
        fi
        cat "$SCR_CHUNKS_DIR/$i" >> "$tmp_b64"
        i=$((i + 1))
    done

    if ! decode_b64_stdin < "$tmp_b64" > "$tmp_raw"; then
        rm -f "$tmp_b64" "$tmp_raw" "$tmp_err"
        STAGED_ERR_CODE="decode_error"
        STAGED_ERR_MSG="Failed to decode Base64 script payload."
        return 1
    fi
    rm -f "$tmp_b64"

    local raw_bytes=$(wc -c < "$tmp_raw" 2>/dev/null | tr -cd '0-9')
    [ -z "$raw_bytes" ] && raw_bytes=0
    if [ "$raw_bytes" -eq 0 ]; then
        rm -f "$tmp_raw" "$tmp_err"
        STAGED_ERR_CODE="empty"
        STAGED_ERR_MSG="Script file is empty."
        return 1
    fi
    if [ "$raw_bytes" -gt "$SCRIPT_MAX_BYTES" ]; then
        rm -f "$tmp_raw" "$tmp_err"
        STAGED_ERR_CODE="too_large"
        STAGED_ERR_MSG="Script exceeds maximum allowed size (${SCRIPT_MAX_BYTES} bytes)."
        return 1
    fi

    local nonnul_bytes=$(tr -d '\000' < "$tmp_raw" 2>/dev/null | wc -c | tr -cd '0-9')
    [ -z "$nonnul_bytes" ] && nonnul_bytes=0
    if [ "$nonnul_bytes" -ne "$raw_bytes" ]; then
        rm -f "$tmp_raw" "$tmp_err"
        STAGED_ERR_CODE="binary"
        STAGED_ERR_MSG="Binary file detected (NUL bytes are not allowed in shell scripts)."
        return 1
    fi

    tr -d '\r' < "$tmp_raw" > "$out_lf"
    rm -f "$tmp_raw"

    local lf_bytes=$(wc -c < "$out_lf" 2>/dev/null | tr -cd '0-9')
    [ -z "$lf_bytes" ] && lf_bytes=0
    if [ "$lf_bytes" -eq 0 ]; then
        rm -f "$out_lf" "$tmp_err"
        STAGED_ERR_CODE="empty"
        STAGED_ERR_MSG="Script file is empty."
        return 1
    fi
    STAGED_SIZE="$lf_bytes"

    if ! sh -n "$out_lf" >"$tmp_err" 2>&1; then
        local err_msg=""
        if [ -s "$tmp_err" ]; then
            err_msg=$(awk -v tp="$out_lf" -v nm="$SCR_NAME" '
            {
                line = $0
                while ((idx = index(line, tp)) > 0) {
                    line = substr(line, 1, idx - 1) nm substr(line, idx + length(tp))
                }
                if (NR > 1) printf "\n"
                printf "%s", line
            }' "$tmp_err")
        fi
        [ -z "$err_msg" ] && err_msg="Shell syntax check (sh -n) failed."
        rm -f "$out_lf" "$tmp_err"
        STAGED_ERR_CODE="syntax"
        STAGED_ERR_MSG="$err_msg"
        return 1
    fi

    rm -f "$tmp_err"
    return 0
}

cmd_script_check() {
    local req_id="${SCR_REQ_ID:-cli}"
    local tmp_lf="/tmp/scheduler_scr_chk_$$.sh"
    local exists="false"
    local target=""

    if ! prepare_staged_script_tmp "$tmp_lf"; then
        rm -f "$tmp_lf"
        cleanup_script_chunks
        if [ -n "$SCR_NAME" ] && validate_script_name "$SCR_NAME" 1 >/dev/null 2>&1; then
            [ -e "$JFFS_SCRIPTS_DIR/$SCR_NAME" ] && exists="true"
        fi
        write_script_result_json "$req_id" "check" "false" "$STAGED_ERR_CODE" "$SCR_NAME" "" "$STAGED_SIZE" "$exists" "false" "false" "" "$STAGED_ERR_MSG"
        cat "$SCRIPT_FILE"
        return 0
    fi

    rm -f "$tmp_lf"
    cleanup_script_chunks
    target="$JFFS_SCRIPTS_DIR/$SCR_NAME"
    [ -e "$target" ] && exists="true"

    write_script_result_json "$req_id" "check" "true" "ok" "$SCR_NAME" "$target" "$STAGED_SIZE" "$exists" "false" "false" "" ""
    cat "$SCRIPT_FILE"
    return 0
}

cmd_script_save() {
    local req_id="${SCR_REQ_ID:-cli}"
    local tmp_lf="/tmp/scheduler_scr_save_$$.sh"
    local exists="false"
    local target=""

    if ! prepare_staged_script_tmp "$tmp_lf"; then
        rm -f "$tmp_lf"
        cleanup_script_chunks
        if [ -n "$SCR_NAME" ] && validate_script_name "$SCR_NAME" 1 >/dev/null 2>&1; then
            [ -e "$JFFS_SCRIPTS_DIR/$SCR_NAME" ] && exists="true"
        fi
        write_script_result_json "$req_id" "save" "false" "$STAGED_ERR_CODE" "$SCR_NAME" "" "$STAGED_SIZE" "$exists" "false" "false" "" "$STAGED_ERR_MSG"
        cat "$SCRIPT_FILE"
        return 0
    fi

    target="$JFFS_SCRIPTS_DIR/$SCR_NAME"
    if [ -e "$target" ]; then
        exists="true"
        if [ "${SCR_OVERWRITE:-0}" != "1" ]; then
            rm -f "$tmp_lf"
            cleanup_script_chunks
            write_script_result_json "$req_id" "save" "false" "exists" "$SCR_NAME" "$target" "$STAGED_SIZE" "true" "false" "false" "" "Script file already exists in /jffs/scripts/."
            cat "$SCRIPT_FILE"
            return 0
        fi
    fi

    mkdir -p "$JFFS_SCRIPTS_DIR"
    local jffs_tmp="$JFFS_SCRIPTS_DIR/.${SCR_NAME}.tmp.$$"
    if ! cp -f "$tmp_lf" "$jffs_tmp" 2>/dev/null; then
        rm -f "$tmp_lf" "$jffs_tmp"
        cleanup_script_chunks
        write_script_result_json "$req_id" "save" "false" "write_error" "$SCR_NAME" "$target" "$STAGED_SIZE" "$exists" "false" "false" "" "Failed to write script to /jffs/scripts/."
        cat "$SCRIPT_FILE"
        return 0
    fi
    chmod 755 "$jffs_tmp" 2>/dev/null || true
    if ! mv -f "$jffs_tmp" "$target" 2>/dev/null; then
        rm -f "$tmp_lf" "$jffs_tmp"
        cleanup_script_chunks
        write_script_result_json "$req_id" "save" "false" "write_error" "$SCR_NAME" "$target" "$STAGED_SIZE" "$exists" "false" "false" "" "Failed to finalize script file in /jffs/scripts/."
        cat "$SCRIPT_FILE"
        return 0
    fi

    rm -f "$tmp_lf"
    cleanup_script_chunks
    log "Saved custom script to $target (${STAGED_SIZE} bytes, mode 755)."
    update_status
    write_script_result_json "$req_id" "save" "true" "ok" "$SCR_NAME" "$target" "$STAGED_SIZE" "true" "true" "false" "" ""
    cat "$SCRIPT_FILE"
    return 0
}

cmd_script_read() {
    local arg_name="${1:-}"
    [ -n "$arg_name" ] && SCR_NAME="$arg_name"
    local req_id="${SCR_REQ_ID:-cli}"

    validate_script_name "$SCR_NAME" 0
    local vrc=$?
    if [ "$vrc" -eq 2 ]; then
        write_script_result_json "$req_id" "read" "false" "reserved" "$SCR_NAME" "" "0" "false" "false" "false" "" "Access to reserved firmware hook scripts is restricted."
        cat "$SCRIPT_FILE"
        return 0
    elif [ "$vrc" -ne 0 ]; then
        write_script_result_json "$req_id" "read" "false" "invalid_name" "$SCR_NAME" "" "0" "false" "false" "false" "" "Invalid script filename."
        cat "$SCRIPT_FILE"
        return 0
    fi

    local target="$JFFS_SCRIPTS_DIR/$SCR_NAME"
    if [ ! -f "$target" ] || [ -L "$target" ]; then
        write_script_result_json "$req_id" "read" "false" "not_found" "$SCR_NAME" "$target" "0" "false" "false" "false" "" "Script file not found in /jffs/scripts/."
        cat "$SCRIPT_FILE"
        return 0
    fi

    local size=$(wc -c < "$target" 2>/dev/null | tr -cd '0-9')
    [ -z "$size" ] && size=0
    local nonnul_bytes=$(tr -d '\000' < "$target" 2>/dev/null | wc -c | tr -cd '0-9')
    [ -z "$nonnul_bytes" ] && nonnul_bytes=0
    if [ "$nonnul_bytes" -ne "$size" ]; then
        write_script_result_json "$req_id" "read" "false" "binary" "$SCR_NAME" "$target" "$size" "true" "false" "false" "" "Binary file detected (NUL bytes are not allowed in shell scripts)."
        cat "$SCRIPT_FILE"
        return 0
    fi
    local is_exec="false"
    [ -x "$target" ] && is_exec="true"
    local truncated="false"
    local tmp_read="/tmp/scheduler_scr_read_$$.tmp"

    if [ "$size" -gt "$SCRIPT_READ_MAX_BYTES" ]; then
        truncated="true"
        head -c "$SCRIPT_READ_MAX_BYTES" "$target" > "$tmp_read" 2>/dev/null || : > "$tmp_read"
    else
        cp -f "$target" "$tmp_read" 2>/dev/null || : > "$tmp_read"
    fi

    write_script_result_json "$req_id" "read" "true" "ok" "$SCR_NAME" "$target" "$size" "true" "$is_exec" "$truncated" "$tmp_read" ""
    rm -f "$tmp_read"
    cat "$SCRIPT_FILE"
    return 0
}

cmd_script_delete() {
    local arg_name="${1:-}"
    [ -n "$arg_name" ] && SCR_NAME="$arg_name"
    local req_id="${SCR_REQ_ID:-cli}"

    validate_script_name "$SCR_NAME" 0
    local vrc=$?
    if [ "$vrc" -eq 2 ]; then
        write_script_result_json "$req_id" "delete" "false" "reserved" "$SCR_NAME" "" "0" "true" "false" "false" "" "Deleting reserved firmware hook scripts is forbidden."
        cat "$SCRIPT_FILE"
        return 0
    elif [ "$vrc" -ne 0 ]; then
        write_script_result_json "$req_id" "delete" "false" "invalid_name" "$SCR_NAME" "" "0" "false" "false" "false" "" "Invalid script filename."
        cat "$SCRIPT_FILE"
        return 0
    fi

    local target="$JFFS_SCRIPTS_DIR/$SCR_NAME"
    if [ ! -f "$target" ] || [ -L "$target" ]; then
        write_script_result_json "$req_id" "delete" "false" "not_found" "$SCR_NAME" "$target" "0" "false" "false" "false" "" "Script file not found in /jffs/scripts/."
        cat "$SCRIPT_FILE"
        return 0
    fi

    if ! rm -f "$target" 2>/dev/null; then
        write_script_result_json "$req_id" "delete" "false" "delete_error" "$SCR_NAME" "$target" "0" "true" "false" "false" "" "Failed to delete script file."
        cat "$SCRIPT_FILE"
        return 0
    fi

    log "Deleted unused custom script $target."
    update_status
    write_script_result_json "$req_id" "delete" "true" "ok" "$SCR_NAME" "$target" "0" "false" "false" "false" "" ""
    cat "$SCRIPT_FILE"
    return 0
}

# --- Dynamic Slot Allocation & MenuTree Patching ---
mount_ui() {
    load_config
    mkdir -p "$WWW_USER_DIR" "$(dirname "$LOCKFILE")"
    rm -f "$WWW_USER_DIR/scheduler_script.htm" 2>/dev/null || true

    local page_src="$PAGE_SOURCE"
    if [ ! -f "$page_src" ] && [ -f "./scheduler_page.asp" ]; then
        page_src="./scheduler_page.asp"
    fi
    local placeholder_src=""
    if [ ! -f "$page_src" ]; then
        placeholder_src="/tmp/.scheduler_page_placeholder_$$.asp"
        cat << 'EOF' > "$placeholder_src"
<!-- AS_SCHEDULER_UI_PAGE -->
<html><head><title>Scheduler</title></head><body><h1>Scheduler UI Page</h1></body></html>
EOF
        page_src="$placeholder_src"
    fi

    local slot_tmp="/tmp/.scheduler_slot_$$"
    rm -f "$slot_tmp"

    # Critical section: slot discovery/claim, ASP deployment, and menuTree.js patching
    # serialized via standard /tmp/addonwebui.lock shared across Asuswrt-Merlin addons.
    (
        if has_cmd flock; then
            flock -x 9
        else
            acquire_webui_lock_dir || exit 1
            trap 'release_webui_lock_dir' EXIT INT TERM
        fi

        # 1. Reuse existing Scheduler slot in-place (preserving slot across upgrades & purging duplicates)
        local existing_slot=""
        local idx=1
        while [ "$idx" -le 20 ]; do
            local cand="$WWW_USER_DIR/user${idx}.asp"
            if [ -f "$cand" ] && grep -q "AS_SCHEDULER_UI_PAGE" "$cand" 2>/dev/null; then
                if [ -z "$existing_slot" ]; then
                    existing_slot="user${idx}.asp"
                else
                    rm -f "$cand"
                fi
            fi
            idx=$((idx + 1))
        done

        # 2. Allocate & atomically claim a slot via O_CREAT|O_EXCL (set -C) if not mounted
        am_webui_page="none"
        if [ -n "$existing_slot" ]; then
            am_webui_page="$existing_slot"
        else
            local attempt=0
            while [ "$attempt" -lt 20 ]; do
                attempt=$((attempt + 1))
                am_get_webui_page "$page_src"
                if [ -z "${am_webui_page:-}" ] || [ "$am_webui_page" = "none" ]; then
                    log "ERROR: No available Web UI slots (user1-user20 occupied)."
                    exit 1
                fi
                local target_page="$WWW_USER_DIR/$am_webui_page"
                if [ -f "$target_page" ]; then
                    if grep -q "AS_SCHEDULER_UI_PAGE" "$target_page" 2>/dev/null; then
                        break
                    fi
                    am_webui_page="none"
                    continue
                fi
                if ( set -C; printf '<!-- AS_SCHEDULER_UI_PAGE -->\n' > "$target_page" ) 2>/dev/null; then
                    break
                fi
                am_webui_page="none"
            done
        fi

        if [ -z "${am_webui_page:-}" ] || [ "$am_webui_page" = "none" ]; then
            log "ERROR: Failed to allocate Web UI slot (user1-user20)."
            exit 1
        fi

        # 3. Deploy ASP page atomically to allocated slot
        local asp_tmp="$WWW_USER_DIR/.${am_webui_page}.tmp.$$"
        if cp -f "$page_src" "$asp_tmp" 2>/dev/null; then
            chmod 644 "$asp_tmp" 2>/dev/null || true
            mv -f "$asp_tmp" "$WWW_USER_DIR/$am_webui_page"
        else
            rm -f "$asp_tmp"
            exit 1
        fi

        # 4. Self-heal & patch menuTree.js atomically using a PID-unique temp file
        if [ ! -s "$MENUTREE_TMP" ] && [ -f "$MENUTREE_WWW" ]; then
            if [ "$MENUTREE_TMP" = "/tmp/menuTree.js" ]; then
                umount /www/require/modules/menuTree.js 2>/dev/null || true
            fi
            cp -f "$MENUTREE_WWW" "$MENUTREE_TMP"
        fi

        if [ -f "$MENUTREE_TMP" ]; then
            local mt_tmp="${MENUTREE_TMP}.new.$$"
            if awk -v pg="$am_webui_page" '
                /AS_SCHEDULER_TAB/ { next }
                /index:[[:space:]]*"menu_Setting"/ { in_set=1 }
                in_set && /"NULL"/ && /__INHERIT__/ {
                    printf "{url: \"%s\", tabName: (typeof ui_lang !== \"undefined\" && ui_lang === \"RU\") ? \"Планировщик\" : \"Scheduler\"}, /* AS_SCHEDULER_TAB */\n", pg
                    in_set=0
                }
                { print }
            ' "$MENUTREE_TMP" > "$mt_tmp" && [ -s "$mt_tmp" ]; then
                mv -f "$mt_tmp" "$MENUTREE_TMP"
                chmod 644 "$MENUTREE_TMP" 2>/dev/null || true
            else
                rm -f "$mt_tmp"
                log "WARN: Failed to patch $MENUTREE_TMP; keeping existing menuTree."
            fi

            if [ "$MENUTREE_TMP" = "/tmp/menuTree.js" ] && [ -f /www/require/modules/menuTree.js ]; then
                local u_cnt=0
                while [ "$u_cnt" -lt 5 ] && umount /www/require/modules/menuTree.js 2>/dev/null; do
                    u_cnt=$((u_cnt + 1))
                done
                mount -o bind /tmp/menuTree.js /www/require/modules/menuTree.js 2>/dev/null || true
            fi
        fi

        printf '%s\n' "$am_webui_page" > "$slot_tmp"
    ) 9>"$LOCKFILE"
    local lock_rc=$?

    [ -n "$placeholder_src" ] && rm -f "$placeholder_src"
    local mounted_slot=""
    if [ -f "$slot_tmp" ]; then
        mounted_slot=$(cat "$slot_tmp" 2>/dev/null | tr -cd 'a-zA-Z0-9.')
        rm -f "$slot_tmp"
    fi
    if [ "$lock_rc" -ne 0 ] || [ -z "$mounted_slot" ] || [ "$mounted_slot" = "none" ]; then
        return 1
    fi

    SLOT="$mounted_slot"
    save_config

    # Helper endpoint to safely read existing custom_settings in Web UI
    printf '%s' 'SCHEDCS<% get_custom_settings(); %>SCHEDCS' > "$CS_FILE" 2>/dev/null || true
    chmod 644 "$CS_FILE" 2>/dev/null || true

    update_status
    generate_syslog_json
    log "Web UI mounted on $SLOT and menuTree.js patched."
    return 0
}

unmount_ui() {
    mkdir -p "$(dirname "$LOCKFILE")"
    (
        if has_cmd flock; then
            flock -x 9
        else
            acquire_webui_lock_dir || exit 1
            trap 'release_webui_lock_dir' EXIT INT TERM
        fi

        if [ -f "$MENUTREE_TMP" ]; then
            local mt_tmp="${MENUTREE_TMP}.new.$$"
            if awk '!/AS_SCHEDULER_TAB/' "$MENUTREE_TMP" > "$mt_tmp" && [ -s "$mt_tmp" ]; then
                mv -f "$mt_tmp" "$MENUTREE_TMP"
                chmod 644 "$MENUTREE_TMP" 2>/dev/null || true
            else
                rm -f "$mt_tmp"
            fi
            if [ "$MENUTREE_TMP" = "/tmp/menuTree.js" ] && [ -f /www/require/modules/menuTree.js ]; then
                local u_cnt=0
                while [ "$u_cnt" -lt 5 ] && umount /www/require/modules/menuTree.js 2>/dev/null; do
                    u_cnt=$((u_cnt + 1))
                done
                mount -o bind /tmp/menuTree.js /www/require/modules/menuTree.js 2>/dev/null || true
            fi
        fi

        for page in "$WWW_USER_DIR"/user*.asp; do
            [ -f "$page" ] || continue
            if grep -q "AS_SCHEDULER_UI_PAGE" "$page" 2>/dev/null; then
                rm -f "$page"
            fi
        done
    ) 9>"$LOCKFILE"

    rm -f "$STATUS_FILE" "$CS_FILE" "$RUN_FILE" "$SYSLOG_FILE" "$UPDATE_FILE" "$SCRIPT_FILE" "$WWW_USER_DIR/scheduler_script.htm"
    log "Web UI unmounted cleanly."
}

# --- Hook Management ---
ensure_services_start_hook() {
    mkdir -p "$JFFS_SCRIPTS_DIR"
    if [ ! -f "$SERVICES_START" ]; then
        echo "#!/bin/sh" > "$SERVICES_START"
    fi
    chmod 755 "$SERVICES_START" 2>/dev/null || true
    if ! grep -q "scheduler.sh" "$SERVICES_START" 2>/dev/null; then
        echo "(sleep 2; /jffs/addons/scheduler/scheduler.sh start) & # scheduler-addon" >> "$SERVICES_START"
    fi
}

ensure_service_event_hook() {
    mkdir -p "$JFFS_SCRIPTS_DIR"
    if [ ! -f "$SERVICE_EVENT" ]; then
        echo "#!/bin/sh" > "$SERVICE_EVENT"
    fi
    chmod 755 "$SERVICE_EVENT" 2>/dev/null || true
    if ! grep -q "scheduler.sh" "$SERVICE_EVENT" 2>/dev/null; then
        echo 'echo "$2" | grep -q "^scheduler" && /jffs/addons/scheduler/scheduler.sh "service_event" "$1" "$2" # scheduler-addon' >> "$SERVICE_EVENT"
    fi
}

# --- CLI Subcommands Implementation ---
cmd_start() {
    log "Starting Scheduler Addon..."
    load_config
    ensure_services_start_hook
    ensure_service_event_hook
    mount_ui
    sync_cron
    update_status
    generate_syslog_json
    log "Scheduler start complete."
}

cmd_stop() {
    log "Stopping Scheduler Addon..."
    load_config
    local existing_ids=$(cru l 2>/dev/null | sed -n "s/.*#\(${CRON_PREFIX}[^#]*\)#[[:space:]]*$/\1/p")
    if [ -n "$existing_ids" ]; then
        local eid
        for eid in $existing_ids; do
            cru d "$eid" 2>/dev/null || true
        done
    fi
    update_status
    generate_syslog_json
    log "Scheduler stop complete."
}

cmd_restart() {
    cmd_stop
    cmd_start
}

cmd_apply() {
    log "Applying Scheduler settings..."
    load_config
    consume_transient_settings
    sync_cron
    update_status
    generate_syslog_json
    log "Scheduler settings applied successfully."
}

cmd_refresh() {
    load_config
    consume_transient_settings
    update_status
    generate_syslog_json
}

cmd_reset() {
    log "Performing surgical reset of Scheduler..."
    load_config

    if [ -f "$CUSTOM_SETTINGS" ]; then
        sed -i '/^scheduler_/d' "$CUSTOM_SETTINGS" 2>/dev/null || true
    fi

    ENABLED="0"
    SLOT="${SLOT:-none}"
    save_config

    echo "[]" > "$TASKS_FILE"
    chmod 644 "$TASKS_FILE" 2>/dev/null || true

    sync_cron
    update_status
    generate_syslog_json
    log "Surgical reset completed. Other addons and external cru tasks remain untouched."
}

cmd_uninstall() {
    log "Uninstalling Scheduler Addon..."
    unmount_ui

    local existing_ids=$(cru l 2>/dev/null | sed -n "s/.*#\(${CRON_PREFIX}[^#]*\)#[[:space:]]*$/\1/p")
    if [ -n "$existing_ids" ]; then
        local eid
        for eid in $existing_ids; do
            cru d "$eid" 2>/dev/null || true
        done
    fi

    if [ -f "$SERVICES_START" ]; then
        sed -i '/scheduler\.sh/d' "$SERVICES_START" 2>/dev/null || true
    fi

    if [ -f "$SERVICE_EVENT" ]; then
        sed -i '/scheduler\.sh/d' "$SERVICE_EVENT" 2>/dev/null || true
    fi

    if [ -f "$CUSTOM_SETTINGS" ]; then
        sed -i '/^scheduler_/d' "$CUSTOM_SETTINGS" 2>/dev/null || true
    fi

    rm -rf "$ADDON_DIR"
    rm -f /opt/bin/scheduler
    log "Scheduler completely uninstalled."
}

cmd_check_update() {
    local rem_ver=""
    if has_cmd curl; then
        rem_ver=$(curl -fsSL --connect-timeout 5 --max-time 10 "${RAW_URL}/scheduler.sh" 2>/dev/null | grep '^VERSION=' | head -n 1 | cut -d'"' -f2 | tr -cd '0-9.' || true)
    fi

    if [ -n "$rem_ver" ]; then
        local update_available="false"
        if [ "$rem_ver" != "$VERSION" ]; then
            update_available="true"
        fi
        printf '{"status": "ok", "current_version": "%s", "latest_version": "%s", "update_available": %s}\n' \
            "$VERSION" "$rem_ver" "$update_available"
    else
        printf '{"status": "error", "current_version": "%s", "latest_version": "", "update_available": false, "error": "Repository unavailable or unreachable"}\n' \
            "$VERSION"
    fi
}

cmd_update() {
    log "Updating Scheduler Addon..."
    load_config
    local tmp_up="/tmp/scheduler_update_$$"
    mkdir -p "$tmp_up"
    trap 'rm -rf "$tmp_up"' EXIT INT TERM

    curl -fsSL "${RAW_URL}/scheduler.sh" -o "${tmp_up}/scheduler.sh" || {
        log "ERROR: Failed to download update."
        return 1
    }
    curl -fsSL "${RAW_URL}/scheduler_page.asp" -o "${tmp_up}/scheduler_page.asp" || {
        log "ERROR: Failed to download web page update."
        return 1
    }

    sh -n "${tmp_up}/scheduler.sh" || {
        log "ERROR: Syntax check failed on update script."
        return 1
    }
    grep -q "AS_SCHEDULER_UI_PAGE" "${tmp_up}/scheduler_page.asp" || {
        log "ERROR: Missing UI marker in update page."
        return 1
    }

    cp -p "$CONF_FILE" "${tmp_up}/scheduler.conf.bak" 2>/dev/null || true
    cp -p "$TASKS_FILE" "${tmp_up}/tasks.json.bak" 2>/dev/null || true

    cp -f "${tmp_up}/scheduler.sh" "$ADDON_DIR/scheduler.sh" && chmod 755 "$ADDON_DIR/scheduler.sh"
    cp -f "${tmp_up}/scheduler_page.asp" "$ADDON_DIR/scheduler_page.asp" && chmod 644 "$ADDON_DIR/scheduler_page.asp"

    sh "$ADDON_DIR/scheduler.sh" mount_ui
    sh "$ADDON_DIR/scheduler.sh" apply
    log "Scheduler updated successfully to latest release."
}

cmd_status() {
    load_config
    update_status
    generate_syslog_json
    local s_stat=$([ "${ENABLED:-0}" = "1" ] && echo "Running" || echo "Stopped")
    local m_cnt=$(parse_tasks_tsv "$TASKS_FILE" | wc -l | tr -dc '0-9')
    [ -n "$m_cnt" ] || m_cnt=0
    printf "========================================================\n"
    printf " Asuswrt-Merlin Scheduler v%s\n" "$VERSION"
    printf " Status        : %s\n" "$s_stat"
    printf " Managed Tasks : %s\n" "$m_cnt"
    printf " Dynamic Slot  : %s\n" "$SLOT"
    printf " Config File   : %s\n" "$CONF_FILE"
    printf " Status JSON   : %s\n" "$STATUS_FILE"
    printf "========================================================\n"
}

handle_service_event() {
    local evt="${2:-${1:-}}"
    case "$evt" in
        *sh_check*|*script_check*)
            load_config
            consume_transient_settings
            cmd_script_check
            ;;
        *sh_save*|*script_save*)
            load_config
            consume_transient_settings
            cmd_script_save
            ;;
        *sh_read*|*script_read*)
            load_config
            consume_transient_settings
            cmd_script_read
            ;;
        *sh_del*|*script_delete*)
            load_config
            consume_transient_settings
            cmd_script_delete
            ;;
        *check_update*)
            mkdir -p "$WWW_USER_DIR"
            rm -f "$UPDATE_FILE"
            local tmp_upd="/tmp/scheduler_update_check_$$.tmp"
            cmd_check_update > "$tmp_upd" 2>/dev/null || true
            mv -f "$tmp_upd" "$UPDATE_FILE" 2>/dev/null || true
            chmod 644 "$UPDATE_FILE" 2>/dev/null || true
            ;;
        *update*)
            cmd_update
            ;;
        *run*)
            load_config
            consume_transient_settings
            cmd_run_now
            ;;
        *refresh*)
            cmd_refresh
            ;;
        *apply*)
            cmd_apply
            ;;
        *reset*)
            cmd_reset
            ;;
        *restart*)
            cmd_restart
            ;;
        *start*)
            cmd_start
            ;;
        *stop*)
            cmd_stop
            ;;
        *)
            cmd_apply
            ;;
    esac
}

# --- Main Entry Point ---
COMMAND="${1:-}"

case "$COMMAND" in
    start)
        cmd_start
        ;;
    stop)
        cmd_stop
        ;;
    restart)
        cmd_restart
        ;;
    apply|sync)
        cmd_apply
        ;;
    refresh)
        cmd_refresh
        ;;
    reset)
        cmd_reset
        ;;
    mount_ui)
        mount_ui
        ;;
    unmount_ui)
        unmount_ui
        ;;
    run_now)
        shift
        load_config
        cmd_run_now "${1:-}"
        ;;
    script_check)
        load_config
        consume_transient_settings
        cmd_script_check
        ;;
    script_save)
        load_config
        consume_transient_settings
        cmd_script_save
        ;;
    script_read)
        shift
        load_config
        consume_transient_settings
        cmd_script_read "${1:-}"
        ;;
    script_delete)
        shift
        load_config
        consume_transient_settings
        cmd_script_delete "${1:-}"
        ;;
    check_update)
        cmd_check_update
        ;;
    update)
        cmd_update
        ;;
    uninstall)
        cmd_uninstall
        ;;
    status)
        cmd_status
        ;;
    service_event)
        shift
        handle_service_event "$@"
        ;;
    validate_cron)
        shift
        validate_cron_expr "${1:-}"
        exit $?
        ;;
    -h|--help|help)
        printf "Usage: %s {start|stop|restart|apply|sync|refresh|reset|mount_ui|unmount_ui|run_now|check_update|update|uninstall|status}\n" "$0"
        exit 0
        ;;
    *)
        if [ -z "$COMMAND" ]; then
            cmd_status
        else
            echo "Unknown command: $COMMAND" >&2
            printf "Usage: %s {start|stop|restart|apply|sync|refresh|reset|mount_ui|unmount_ui|run_now|check_update|update|uninstall|status}\n" "$0" >&2
            exit 1
        fi
        ;;
esac

exit $?
