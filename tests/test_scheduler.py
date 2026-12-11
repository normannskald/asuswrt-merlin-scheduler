#!/usr/bin/env python3
"""
Automated Test Suite (Tiers 1-3) for Asuswrt-Merlin Scheduler Addon.
Uses pure Python 3 + local bash sandbox with mocked router binaries.
"""

import os
import re
import sys
import json
import time
import shutil
import base64
import tempfile
import unittest
import subprocess

TESTS_DIR = os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT = os.path.abspath(os.path.join(TESTS_DIR, ".."))
SCHEDULER_SH = os.path.join(PROJECT_ROOT, "scheduler.sh")
INSTALL_SH = os.path.join(PROJECT_ROOT, "install.sh")
PAGE_ASP = os.path.join(PROJECT_ROOT, "scheduler_page.asp")


def find_bash():
    candidates = [
        r"C:\Program Files\Git\bin\bash.exe",
        r"C:\Program Files\Git\usr\bin\bash.exe",
        r"C:\Program Files\Git\usr\bin\sh.exe",
    ]
    git_exe = shutil.which("git")
    if git_exe:
        git_root = os.path.dirname(os.path.dirname(os.path.abspath(git_exe)))
        candidates.insert(0, os.path.join(git_root, "usr", "bin", "sh.exe"))
        candidates.insert(0, os.path.join(git_root, "usr", "bin", "bash.exe"))
        candidates.insert(0, os.path.join(git_root, "bin", "bash.exe"))
    wb = shutil.which("bash")
    if wb and "system32" not in wb.lower() and "windowsapps" not in wb.lower():
        candidates.append(wb)
    for candidate in candidates:
        if candidate and os.path.exists(candidate):
            return candidate
    return None


BASH_EXE = find_bash()
GIT_USR_BIN = os.path.dirname(BASH_EXE) if BASH_EXE else None


def to_posix_path(win_path: str) -> str:
    p = os.path.abspath(win_path).replace("\\", "/")
    if len(p) >= 2 and p[1] == ":":
        drive = p[0].lower()
        return f"/{drive}{p[2:]}"
    return p


SAMPLE_MENUTREE_JS = """define(function(){
var menuTree = {
list: [
{
menuName: "<#485#>",
index: "menu_WAN",
tab: [
{url: "Advanced_WAN_Content.asp", tabName: "<#486#>"},
{url: "user3.asp", tabName: "Split DNS"},
{url: "NULL", tabName: "__INHERIT__"}
]
},
{
menuName: "<#587#>",
index: "menu_VPN",
tab: [
{url: "user1.asp", tabName: "AmneziaWG"},
{url: "user2.asp", tabName: "AmneziaWG Server"},
{url: "NULL", tabName: "__INHERIT__"}
]
},
{
menuName: "<#506#>",
index: "menu_Setting",
tab: [
{url: "Advanced_OperationMode_Content.asp", tabName: "<#507#>"},
{url: "Advanced_System_Content.asp", tabName: "<#509#>"},
{url: "NULL", tabName: "__INHERIT__"}
]
}
]
};
return menuTree;
});
"""


class RouterSandbox:
    """Isolated temp filesystem + mock router binaries for testing real scheduler.sh."""

    def __init__(self):
        self.root = tempfile.mkdtemp(prefix="sched_test_")
        self.bin_dir = os.path.join(self.root, "bin")
        self.addon_dir = os.path.join(self.root, "jffs_addons_scheduler")
        self.www_user = os.path.join(self.root, "www_user")
        self.jffs_scripts = os.path.join(self.root, "jffs_scripts")
        self.custom_settings = os.path.join(self.root, "custom_settings.txt")
        self.syslog_path = os.path.join(self.root, "syslog.log")
        self.menutree_tmp = os.path.join(self.root, "menuTree.js")
        self.lockfile = os.path.join(self.root, "menutree.lock")
        self.save_tok_file = os.path.join(self.root, "scheduler_save_tok")
        self.crontab_file = os.path.join(self.root, "crontabs.txt")

        os.makedirs(self.bin_dir, exist_ok=True)
        os.makedirs(self.addon_dir, exist_ok=True)
        os.makedirs(self.www_user, exist_ok=True)
        os.makedirs(self.jffs_scripts, exist_ok=True)

        # Copy scheduler.sh and scheduler_page.asp into sandbox addon_dir
        shutil.copy2(SCHEDULER_SH, os.path.join(self.addon_dir, "scheduler.sh"))
        shutil.copy2(PAGE_ASP, os.path.join(self.addon_dir, "scheduler_page.asp"))

        # Occupy user1..user3 like real router
        for i, marker in [(1, "AWG"), (2, "AWGS"), (3, "AS_SPLITDNS_UI_PAGE")]:
            with open(os.path.join(self.www_user, f"user{i}.asp"), "w", encoding="utf-8", newline="\n") as f:
                f.write(f"<!-- {marker} -->\n")

        # Initial external cru jobs
        with open(self.crontab_file, "w", encoding="utf-8", newline="\n") as f:
            f.write("0 4 * * * '/jffs/addons/amneziawg/amneziawg.sh' update_geo #awg_geo_update#\n")
            f.write("*/5 * * * * '/jffs/addons/amneziawg/amneziawg.sh' watchdog #awg_watchdog#\n")
            f.write("*/1 * * * * '/jffs/addons/amneziawg/amneziawg.sh' status #awg_status#\n")

        # Initial jffs scripts (mix of standard hooks + custom user scripts)
        for name in ["services-start", "service-event", "firewall-start", "dnsmasq.postconf"]:
            with open(os.path.join(self.jffs_scripts, name), "w", encoding="utf-8", newline="\n") as f:
                f.write("#!/bin/sh\necho existing\n")
        with open(os.path.join(self.jffs_scripts, "awg-nightly-restart.sh"), "w", encoding="utf-8", newline="\n") as f:
            f.write("#!/bin/sh\necho restart\n")
        os.chmod(os.path.join(self.jffs_scripts, "awg-nightly-restart.sh"), 0o755)

        # Custom settings with other addons' keys
        with open(self.custom_settings, "w", encoding="utf-8", newline="\n") as f:
            f.write("awg_enabled 1\nsplitdns_mode custom\n")

        # Syslog sample
        with open(self.syslog_path, "w", encoding="utf-8", newline="\n") as f:
            f.write("Dec  8 04:30:00 awg-nightly-restart: Starting scheduled awg0 restart\n")
            f.write("Dec  8 04:30:03 awg-nightly-restart: Finished scheduled awg0 restart (rc=0)\n")
            f.write("Dec  8 05:00:00 hostapd: unrelated wifi event\n")

        with open(self.menutree_tmp, "w", encoding="utf-8", newline="\n") as f:
            f.write(SAMPLE_MENUTREE_JS)

        self._write_mock_binaries()

    def _write_mock_binaries(self):
        cron_posix = to_posix_path(self.crontab_file)
        syslog_posix = to_posix_path(self.syslog_path)

        cru_sh = f"""#!/bin/sh
F="{cron_posix}"
if [ "$1" = "l" ]; then
    cat "$F" 2>/dev/null
    exit 0
fi
if [ "$1" = "a" ] || [ "$1" = "d" ]; then
    ID="$2"
    grep -v "#${{ID}}#$" "$F" > "$F.new" 2>/dev/null || true
    if [ "$1" = "a" ]; then
        shift
        shift
        echo "$* #$ID#" >> "$F.new"
    fi
    mv -f "$F.new" "$F"
    exit 0
fi
exit 1
"""
        nvram_sh = """#!/bin/sh
if [ "$1" = "get" ]; then
    case "$2" in
        lan_ipaddr) echo "192.168.50.1" ;;
        preferred_lang) echo "RU" ;;
        jffs2_scripts) echo "1" ;;
    esac
fi
exit 0
"""
        logger_sh = f"""#!/bin/sh
TAG="user"
if [ "$1" = "-t" ]; then
    TAG="$2"
    shift
    shift
fi
echo "Dec  8 12:00:00 $TAG: $*" >> "{syslog_posix}"
"""
        ps_sh = """#!/bin/sh
echo " 1569 admin     3424 S    crond -l 9"
echo " 4724 nobody    2100 S    dnsmasq"
"""
        pidof_sh = """#!/bin/sh
if [ "$1" = "crond" ]; then
    echo "1569"
    exit 0
fi
exit 1
"""
        py_posix = to_posix_path(sys.executable)
        base64_sh = f"""#!/bin/sh
if [ "$1" = "-d" ]; then
    "{py_posix}" -c "import sys, base64; sys.stdout.buffer.write(base64.b64decode(sys.stdin.read().strip()))"
else
    "{py_posix}" -c "import sys, base64; sys.stdout.write(base64.b64encode(sys.stdin.buffer.read()).decode('ascii'))"
fi
"""
        for name, content in [
            ("cru", cru_sh),
            ("nvram", nvram_sh),
            ("logger", logger_sh),
            ("ps", ps_sh),
            ("pidof", pidof_sh),
            ("base64", base64_sh),
        ]:
            path = os.path.join(self.bin_dir, name)
            with open(path, "w", encoding="utf-8", newline="\n") as f:
                f.write(content)
            os.chmod(path, 0o755)

    def run(self, args: str, timeout_sec: int = 20, extra_env=None):
        assert BASH_EXE is not None, "Git Bash (bash.exe) is required to run shell tests."
        env = os.environ.copy()
        posix_bin = to_posix_path(self.bin_dir)
        path_parts = [posix_bin]
        if GIT_USR_BIN:
            path_parts.append(to_posix_path(GIT_USR_BIN))
        path_parts.append(env.get("PATH", ""))
        env["PATH"] = ":".join(path_parts)
        env["SCHED_ADDON_DIR"] = to_posix_path(self.addon_dir)
        env["SCHED_WWW_USER_DIR"] = to_posix_path(self.www_user)
        env["SCHED_JFFS_SCRIPTS_DIR"] = to_posix_path(self.jffs_scripts)
        env["SCHED_CUSTOM_SETTINGS"] = to_posix_path(self.custom_settings)
        env["SCHED_SYSLOG_PATH"] = to_posix_path(self.syslog_path)
        env["SCHED_MENUTREE_TMP"] = to_posix_path(self.menutree_tmp)
        env["SCHED_LOCKFILE"] = to_posix_path(self.lockfile)
        env["SCHED_SAVE_TOK_FILE"] = to_posix_path(self.save_tok_file)
        if extra_env:
            env.update(extra_env)

        script_posix = to_posix_path(os.path.join(self.addon_dir, "scheduler.sh"))
        return subprocess.run(
            [BASH_EXE, "-c", f'"{script_posix}" {args}'],
            env=env,
            capture_output=True,
            text=True,
            encoding="utf-8",
            timeout=timeout_sec,
        )

    def cleanup(self):
        shutil.rmtree(self.root, ignore_errors=True)


class Tier1StaticTests(unittest.TestCase):
    def test_lf_line_endings(self):
        for fname in ["scheduler.sh", "install.sh", "scheduler_page.asp"]:
            path = os.path.join(PROJECT_ROOT, fname)
            with open(path, "rb") as f:
                data = f.read()
            self.assertNotIn(b"\r\n", data, f"{fname} must use Unix LF line endings, found CRLF")

    def test_shell_syntax_check(self):
        self.assertIsNotNone(BASH_EXE, "bash.exe not found")
        for fname in ["scheduler.sh", "install.sh"]:
            path = to_posix_path(os.path.join(PROJECT_ROOT, fname))
            res = subprocess.run([BASH_EXE, "-n", path], capture_output=True, text=True)
            self.assertEqual(res.returncode, 0, f"Syntax check failed for {fname}: {res.stderr}")

    def test_no_forbidden_binaries(self):
        for fname in ["scheduler.sh", "install.sh"]:
            with open(os.path.join(PROJECT_ROOT, fname), "r", encoding="utf-8") as f:
                content = f.read()
            self.assertNotRegex(content, r"\bjq\b", f"{fname} must not depend on jq")
            self.assertNotRegex(content, r"(^|[ \t;|&])timeout\s+", f"{fname} must not call GNU timeout binary")


class Tier2BackendFunctionalTests(unittest.TestCase):
    def setUp(self):
        self.sb = RouterSandbox()

    def tearDown(self):
        self.sb.cleanup()

    def test_json_parser_complex_commands_and_sync_cron(self):
        tasks = [
            {
                "id": "awg0_nightly",
                "enabled": 1,
                "name": "Ночной рестарт \"awg0\" {test}",
                "cron": "30 4 * * *",
                "command": "/jffs/scripts/awg-nightly-restart.sh && logger -t \"tag\" 'ok'",
            },
            {
                "id": "disabled_task",
                "enabled": 0,
                "name": "Disabled one",
                "cron": "0 * * * *",
                "command": "echo should_not_sync",
            },
            {
                "id": "bad_cron",
                "enabled": 1,
                "name": "Invalid cron",
                "cron": "99 4 * * *",
                "command": "echo invalid",
            },
        ]
        with open(os.path.join(self.sb.addon_dir, "tasks.json"), "w", encoding="utf-8", newline="\n") as f:
            json.dump(tasks, f, ensure_ascii=False)

        res = self.sb.run("apply")
        self.assertEqual(res.returncode, 0, res.stderr)

        with open(self.sb.crontab_file, "r", encoding="utf-8") as f:
            cron_lines = f.read()

        # External jobs untouched
        self.assertIn("#awg_geo_update#", cron_lines)
        self.assertIn("#awg_watchdog#", cron_lines)
        self.assertIn("#awg_status#", cron_lines)

        # Managed active task registered directly with escaped command preserved
        self.assertIn("30 4 * * * /jffs/scripts/awg-nightly-restart.sh && logger -t \"tag\" 'ok' #sched_awg0_nightly#", cron_lines)
        self.assertNotIn("#sched_disabled_task#", cron_lines)
        self.assertNotIn("#sched_bad_cron#", cron_lines)

        # Check status JSON
        with open(os.path.join(self.sb.www_user, "scheduler_status.htm"), "r", encoding="utf-8") as f:
            status = json.load(f)
        self.assertEqual(status["enabled"], 1)
        self.assertEqual(status["managed_count"], 3)
        self.assertEqual(status["managed_active_count"], 1)
        self.assertEqual(status["external_count"], 3)
        self.assertEqual(status["active_managed_ids"], ["awg0_nightly"])
        self.assertEqual(len(status["external_jobs"]), 3)

        # Verify script discovery found awg-nightly-restart.sh and excluded Merlin hooks
        disc_names = [s["name"] for s in status["discovered_scripts"]]
        self.assertIn("awg-nightly-restart.sh", disc_names)
        for hook in ["services-start", "service-event", "firewall-start", "dnsmasq.postconf"]:
            self.assertNotIn(hook, disc_names)

        # Disable master switch -> clears #sched_*# ONLY
        with open(os.path.join(self.sb.addon_dir, "scheduler.conf"), "w", encoding="utf-8", newline="\n") as f:
            f.write('ENABLED="0"\nSLOT="user4.asp"\n')
        res2 = self.sb.run("apply")
        self.assertEqual(res2.returncode, 0)
        with open(self.sb.crontab_file, "r", encoding="utf-8") as f:
            cron_after = f.read()
        self.assertNotIn("#sched_", cron_after)
        self.assertIn("#awg_geo_update#", cron_after)

    def test_cron_validator_rejects_injections(self):
        valid = ["30 4 * * *", "*/5 * * * *", "0 2 1-15/2 * 1,3,5", "0 0 * * 0,7"]
        invalid = [
            "30 4 * *",
            "60 4 * * *",
            "0 24 * * *",
            "0 0 32 * *",
            "0 0 * 13 *",
            "0 0 * * 8",
            "30 4 * * * ; rm -rf /",
            "*/0 * * * *",
        ]
        for expr in valid:
            r = self.sb.run(f'validate_cron "{expr}"')
            self.assertEqual(r.returncode, 0, f"Expected valid cron: {expr} (err={r.stderr})")
        for expr in invalid:
            r = self.sb.run(f'validate_cron "{expr}"')
            self.assertNotEqual(r.returncode, 0, f"Expected invalid cron: {expr}")

    def test_run_now_capture_and_timeout(self):
        tasks = [
            {
                "id": "echo_task",
                "enabled": 1,
                "name": "Echo JSON test",
                "cron": "0 * * * *",
                "command": "printf 'line1 \"quoted\" \\\\slash\\nline2'; exit 0",
            },
            {
                "id": "fail_task",
                "enabled": 1,
                "name": "Fail test",
                "cron": "0 * * * *",
                "command": "echo oops >&2; exit 42",
            },
            {
                "id": "hang_task",
                "enabled": 1,
                "name": "Hang test",
                "cron": "0 * * * *",
                "command": "sleep 6",
            },
        ]
        with open(os.path.join(self.sb.addon_dir, "tasks.json"), "w", encoding="utf-8", newline="\n") as f:
            json.dump(tasks, f)

        r1 = self.sb.run("run_now echo_task")
        self.assertEqual(r1.returncode, 0, r1.stderr)
        data1 = json.loads(r1.stdout)
        self.assertEqual(data1["exit_code"], 0)
        self.assertFalse(data1["timed_out"])
        self.assertIn('line1 "quoted"', data1["output"])

        r2 = self.sb.run("run_now fail_task")
        self.assertEqual(r2.returncode, 0)
        data2 = json.loads(r2.stdout)
        self.assertEqual(data2["exit_code"], 42)
        self.assertIn("oops", data2["output"])

        r3 = self.sb.run("run_now hang_task", timeout_sec=12, extra_env={"SCHED_RUN_TIMEOUT": "2"})
        self.assertEqual(r3.returncode, 0, r3.stderr)
        data3 = json.loads(r3.stdout)
        self.assertTrue(data3["timed_out"])
        self.assertEqual(data3["exit_code"], 124)

    def test_transient_settings_and_syslog_json(self):
        tasks = [
            {
                "id": "awg_job",
                "enabled": 1,
                "name": "AWG Restart",
                "cron": "30 4 * * *",
                "command": "/jffs/scripts/awg-nightly-restart.sh",
            }
        ]
        b64 = base64.b64encode(json.dumps(tasks).encode("utf-8")).decode("ascii")
        with open(self.sb.custom_settings, "a", encoding="utf-8", newline="\n") as f:
            f.write(f"scheduler_enable 1\nscheduler_tasks_b64 {b64}\nscheduler_save_tok tok_apply_1\n")

        res = self.sb.run("apply")
        self.assertEqual(res.returncode, 0, res.stderr)

        # Verify custom_settings preserved non-scheduler keys and cleaned scheduler_*
        with open(self.sb.custom_settings, "r", encoding="utf-8") as f:
            cs = f.read()
        self.assertIn("awg_enabled 1", cs)
        self.assertIn("splitdns_mode custom", cs)
        self.assertNotIn("scheduler_", cs)

        # Verify status JSON received save_tok during apply
        with open(os.path.join(self.sb.www_user, "scheduler_status.htm"), "r", encoding="utf-8") as f:
            stat_json = json.load(f)
        self.assertEqual(stat_json.get("save_tok"), "tok_apply_1")

        # Verify refresh also consumes scheduler_save_tok cleanly
        with open(self.sb.custom_settings, "a", encoding="utf-8", newline="\n") as f:
            f.write("scheduler_save_tok tok_refresh_2\n")
        res_ref = self.sb.run("refresh")
        self.assertEqual(res_ref.returncode, 0, res_ref.stderr)
        with open(self.sb.custom_settings, "r", encoding="utf-8") as f:
            self.assertNotIn("scheduler_", f.read())
        with open(os.path.join(self.sb.www_user, "scheduler_status.htm"), "r", encoding="utf-8") as f:
            stat_json2 = json.load(f)
        self.assertEqual(stat_json2.get("save_tok"), "tok_refresh_2")

        # Verify syslog JSON
        with open(os.path.join(self.sb.www_user, "scheduler_syslog.htm"), "r", encoding="utf-8") as f:
            sys_json = json.load(f)
        self.assertTrue(sys_json["crond_running"])
        self.assertEqual(sys_json["crond_pid"], 1569)
        self.assertTrue(sys_json["crond_quiet"])
        self.assertTrue(any("awg-nightly-restart" in line for line in sys_json["lines"]))
        self.assertFalse(any("unrelated wifi" in line for line in sys_json["lines"]))

    def test_mount_unmount_reset_and_uninstall(self):
        res = self.sb.run("start")
        self.assertEqual(res.returncode, 0, res.stderr)

        # Dynamic slot user4.asp allocated
        u4 = os.path.join(self.sb.www_user, "user4.asp")
        self.assertTrue(os.path.exists(u4))
        with open(u4, "r", encoding="utf-8") as f:
            self.assertIn("AS_SCHEDULER_UI_PAGE", f.read())

        # menuTree.js patched in menu_Setting without touching Split DNS or AmneziaWG
        with open(self.sb.menutree_tmp, "r", encoding="utf-8") as f:
            mt = f.read()
        self.assertIn("AS_SCHEDULER_TAB", mt)
        self.assertIn('user4.asp', mt)
        self.assertIn("Планировщик", mt)
        self.assertIn("Scheduler", mt)
        self.assertIn('tabName: "Split DNS"', mt)
        self.assertIn('tabName: "AmneziaWG"', mt)

        # Hooks added while preserving existing lines
        with open(os.path.join(self.sb.jffs_scripts, "services-start"), "r", encoding="utf-8") as f:
            ss = f.read()
        self.assertIn("scheduler.sh", ss)
        self.assertIn("echo existing", ss)

        # Surgical reset
        res_rst = self.sb.run("reset")
        self.assertEqual(res_rst.returncode, 0)
        with open(os.path.join(self.sb.addon_dir, "tasks.json"), "r", encoding="utf-8") as f:
            self.assertEqual(json.load(f), [])
        with open(self.sb.crontab_file, "r", encoding="utf-8") as f:
            self.assertIn("#awg_watchdog#", f.read())

        # Full uninstall
        res_un = self.sb.run("uninstall")
        self.assertEqual(res_un.returncode, 0)
        self.assertFalse(os.path.exists(u4))
        self.assertFalse(os.path.exists(self.sb.addon_dir))
        with open(self.sb.menutree_tmp, "r", encoding="utf-8") as f:
            mt_after = f.read()
        self.assertNotIn("AS_SCHEDULER_TAB", mt_after)
        self.assertIn('tabName: "Split DNS"', mt_after)
        with open(self.sb.crontab_file, "r", encoding="utf-8") as f:
            self.assertIn("#awg_geo_update#", f.read())

    def test_check_update_error_when_unreachable(self):
        curl_mock = os.path.join(self.sb.bin_dir, "curl")
        with open(curl_mock, "w", encoding="utf-8", newline="\n") as f:
            f.write("#!/bin/sh\nexit 22\n")
        os.chmod(curl_mock, 0o755)

        res = self.sb.run("check_update")
        self.assertEqual(res.returncode, 0, res.stderr)
        data = json.loads(res.stdout)
        self.assertEqual(data["status"], "error")
        self.assertEqual(data["latest_version"], "")
        self.assertFalse(data["update_available"])

    def test_check_update_ok_when_remote_newer(self):
        curl_mock = os.path.join(self.sb.bin_dir, "curl")
        with open(curl_mock, "w", encoding="utf-8", newline="\n") as f:
            f.write('#!/bin/sh\necho \'VERSION="1.3.0"\'\n')
        os.chmod(curl_mock, 0o755)

        res = self.sb.run("check_update")
        self.assertEqual(res.returncode, 0, res.stderr)
        data = json.loads(res.stdout)
        self.assertEqual(data["status"], "ok")
        self.assertEqual(data["latest_version"], "1.3.0")
        self.assertTrue(data["update_available"])

    def _stage_script_transient(self, req_id, name, raw_bytes, overwrite=False, chunk_size=1800):
        b64 = base64.b64encode(raw_bytes).decode("ascii")
        chunks = [b64[i:i + chunk_size] for i in range(0, len(b64), chunk_size)] or [""]
        lines = [
            f"scheduler_scr_req_id {req_id}",
            f"scheduler_scr_name {name}",
            f"scheduler_scr_overwrite {'1' if overwrite else '0'}",
            f"scheduler_scr_cnt {len(chunks)}",
        ]
        for idx, ch in enumerate(chunks):
            lines.append(f"scheduler_scr_c{idx} {ch}")
        with open(self.sb.custom_settings, "a", encoding="utf-8", newline="\n") as f:
            f.write("\n".join(lines) + "\n")

    def test_script_check_valid_invalid_and_zero_jffs_write(self):
        # 1. Valid CRLF script -> ok=True, exists=False, NO write to jffs_scripts
        valid_crlf = b"#!/bin/sh\r\necho 'hello world'\r\nexit 0\r\n"
        self._stage_script_transient("chk_1", "staged-valid.sh", valid_crlf)
        res = self.sb.run("service_event scheduler scheduler_sh_check")
        self.assertEqual(res.returncode, 0, res.stderr)
        with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
            r1 = json.load(f)
        self.assertEqual(r1["req_id"], "chk_1")
        self.assertTrue(r1["ok"])
        self.assertFalse(r1["exists"])
        self.assertFalse(os.path.exists(os.path.join(self.sb.jffs_scripts, "staged-valid.sh")))

        # 2. Check against existing script -> ok=True, exists=True, existing file untouched
        existing_path = os.path.join(self.sb.jffs_scripts, "awg-nightly-restart.sh")
        with open(existing_path, "r", encoding="utf-8") as f:
            orig_existing = f.read()
        self._stage_script_transient("chk_2", "awg-nightly-restart.sh", b"#!/bin/sh\necho changed\n")
        res2 = self.sb.run("service_event scheduler scheduler_sh_check")
        self.assertEqual(res2.returncode, 0, res2.stderr)
        with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
            r2 = json.load(f)
        self.assertTrue(r2["ok"])
        self.assertTrue(r2["exists"])
        with open(existing_path, "r", encoding="utf-8") as f:
            self.assertEqual(f.read(), orig_existing)

        # 3. Syntax error -> ok=False, code="syntax", error mentions filename (not /tmp/...), no JFFS write
        bad_syntax = b"#!/bin/sh\nif true; then\n  echo missing fi\n"
        self._stage_script_transient("chk_3", "broken-syntax.sh", bad_syntax)
        res3 = self.sb.run("service_event scheduler scheduler_sh_check")
        self.assertEqual(res3.returncode, 0, res3.stderr)
        with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
            r3 = json.load(f)
        self.assertFalse(r3["ok"])
        self.assertEqual(r3["code"], "syntax")
        self.assertIn("broken-syntax.sh", r3["error"])
        self.assertNotIn("/tmp/scheduler_scr_", r3["error"])
        self.assertFalse(os.path.exists(os.path.join(self.sb.jffs_scripts, "broken-syntax.sh")))

        # 4. Binary NUL byte rejection
        self._stage_script_transient("chk_4", "bin-test.sh", b"#!/bin/sh\x00echo bad\n")
        self.sb.run("service_event scheduler scheduler_sh_check")
        with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
            r4 = json.load(f)
        self.assertFalse(r4["ok"])
        self.assertEqual(r4["code"], "binary")

        # 5. Reserved firmware hook rejection
        for idx, rname in enumerate(["services-start", "firewall-start.sh"], start=5):
            self._stage_script_transient(f"chk_{idx}", rname, b"#!/bin/sh\necho hi\n")
            self.sb.run("service_event scheduler scheduler_sh_check")
            with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
                rr = json.load(f)
            self.assertFalse(rr["ok"])
            self.assertEqual(rr["code"], "reserved")

        # 6. Path traversal rejection
        self._stage_script_transient("chk_7", "../evil.sh", b"#!/bin/sh\necho hi\n")
        self.sb.run("service_event scheduler scheduler_sh_check")
        with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
            r7 = json.load(f)
        self.assertFalse(r7["ok"])
        self.assertEqual(r7["code"], "invalid_name")

        # 7. Oversized payload rejection (> 16384 bytes)
        oversized = b"#!/bin/sh\n" + (b"# padding line 1234567890\n" * 700)
        self._stage_script_transient("chk_8", "huge.sh", oversized)
        self.sb.run("service_event scheduler scheduler_sh_check")
        with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
            r8 = json.load(f)
        self.assertFalse(r8["ok"])
        self.assertEqual(r8["code"], "too_large")

        # Custom settings preserved non-scheduler keys and cleaned scheduler_*
        with open(self.sb.custom_settings, "r", encoding="utf-8") as f:
            cs = f.read()
        self.assertIn("awg_enabled 1", cs)
        self.assertNotIn("scheduler_", cs)

    def test_script_save_read_overwrite_and_delete(self):
        # 1. Multi-chunk (> 4000 bytes raw) CRLF script save
        body_lines = [f"echo 'line {i:03d} padding_text_for_multi_chunk_test'" for i in range(95)]
        script_crlf = ("#!/bin/sh\r\n" + "\r\n".join(body_lines) + "\r\n").encode("utf-8")
        self.assertGreater(len(script_crlf), 4000)

        self._stage_script_transient("sav_1", "multi-chunk.sh", script_crlf, overwrite=False)
        res = self.sb.run("service_event scheduler scheduler_sh_save")
        self.assertEqual(res.returncode, 0, res.stderr)
        with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
            r1 = json.load(f)
        self.assertTrue(r1["ok"])
        self.assertTrue(r1["executable"])

        target = os.path.join(self.sb.jffs_scripts, "multi-chunk.sh")
        self.assertTrue(os.path.exists(target))
        with open(target, "rb") as f:
            saved_bytes = f.read()
        self.assertNotIn(b"\r\n", saved_bytes)
        self.assertEqual(saved_bytes, script_crlf.replace(b"\r\n", b"\n"))

        with open(os.path.join(self.sb.www_user, "scheduler_status.htm"), "r", encoding="utf-8") as f:
            status = json.load(f)
        self.assertIn("multi-chunk.sh", [s["name"] for s in status["discovered_scripts"]])

        # 2. Re-saving without overwrite -> code="exists", original untouched
        self._stage_script_transient("sav_2", "multi-chunk.sh", b"#!/bin/sh\necho overwrite_attempt\n", overwrite=False)
        self.sb.run("service_event scheduler scheduler_sh_save")
        with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
            r2 = json.load(f)
        self.assertFalse(r2["ok"])
        self.assertEqual(r2["code"], "exists")
        with open(target, "rb") as f:
            self.assertEqual(f.read(), saved_bytes)

        # 3. Re-saving broken syntax with overwrite=1 -> code="syntax", original valid file untouched
        self._stage_script_transient("sav_3", "multi-chunk.sh", b"#!/bin/sh\nif true; then\n", overwrite=True)
        self.sb.run("service_event scheduler scheduler_sh_save")
        with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
            r3 = json.load(f)
        self.assertFalse(r3["ok"])
        self.assertEqual(r3["code"], "syntax")
        with open(target, "rb") as f:
            self.assertEqual(f.read(), saved_bytes)

        # 4. Re-saving valid updated script with overwrite=1 (including $VAR, $(cmd), quotes, %s, backslashes) -> ok=True
        updated = b'#!/bin/sh\nVAR="val\\n100%s"\necho "updated_v2 $(date) $VAR"\n'
        self._stage_script_transient("sav_4", "multi-chunk.sh", updated, overwrite=True)
        self.sb.run("service_event scheduler scheduler_sh_save")
        with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
            r4 = json.load(f)
        self.assertTrue(r4["ok"])
        with open(target, "rb") as f:
            self.assertEqual(f.read(), updated)

        # 5. Read existing script, nonexistent script, and reserved hook
        with open(self.sb.custom_settings, "a", encoding="utf-8", newline="\n") as f:
            f.write("scheduler_scr_req_id rd_1\nscheduler_scr_name multi-chunk.sh\n")
        self.sb.run("service_event scheduler scheduler_sh_read")
        with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
            rd1 = json.load(f)
        self.assertTrue(rd1["ok"])
        self.assertIn("updated_v2 $(date) $VAR", rd1["content"])
        self.assertIn("100%s", rd1["content"])

        with open(self.sb.custom_settings, "a", encoding="utf-8", newline="\n") as f:
            f.write("scheduler_scr_req_id rd_2\nscheduler_scr_name missing.sh\n")
        self.sb.run("service_event scheduler scheduler_sh_read")
        with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
            rd2 = json.load(f)
        self.assertFalse(rd2["ok"])
        self.assertEqual(rd2["code"], "not_found")

        with open(self.sb.custom_settings, "a", encoding="utf-8", newline="\n") as f:
            f.write("scheduler_scr_req_id rd_3\nscheduler_scr_name services-start\n")
        self.sb.run("service_event scheduler scheduler_sh_read")
        with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
            rd3 = json.load(f)
        self.assertFalse(rd3["ok"])
        self.assertEqual(rd3["code"], "reserved")

        # 6. Delete saved script and verify reserved hook cannot be deleted
        with open(self.sb.custom_settings, "a", encoding="utf-8", newline="\n") as f:
            f.write("scheduler_scr_req_id del_1\nscheduler_scr_name multi-chunk.sh\n")
        self.sb.run("service_event scheduler scheduler_sh_del")
        with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
            dl1 = json.load(f)
        self.assertTrue(dl1["ok"])
        self.assertFalse(os.path.exists(target))
        with open(os.path.join(self.sb.www_user, "scheduler_status.htm"), "r", encoding="utf-8") as f:
            status_after = json.load(f)
        self.assertNotIn("multi-chunk.sh", [s["name"] for s in status_after["discovered_scripts"]])

        with open(self.sb.custom_settings, "a", encoding="utf-8", newline="\n") as f:
            f.write("scheduler_scr_req_id del_2\nscheduler_scr_name services-start\n")
        self.sb.run("service_event scheduler scheduler_sh_del")
        with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
            dl2 = json.load(f)
        self.assertFalse(dl2["ok"])
        self.assertEqual(dl2["code"], "reserved")
        self.assertTrue(os.path.exists(os.path.join(self.sb.jffs_scripts, "services-start")))

        with open(self.sb.custom_settings, "r", encoding="utf-8") as f:
            cs = f.read()
        self.assertIn("awg_enabled 1", cs)
        self.assertNotIn("scheduler_", cs)

    def test_script_read_binary_rejection_and_backup_roundtrip(self):
        # 1. Binary file with NUL bytes must be rejected by cmd_script_read
        bin_path = os.path.join(self.sb.jffs_scripts, "bin-file.sh")
        with open(bin_path, "wb") as f:
            f.write(b"#!/bin/sh\x00echo binary\n")
        with open(self.sb.custom_settings, "a", encoding="utf-8", newline="\n") as f:
            f.write("scheduler_scr_req_id bkr_bin\nscheduler_scr_name bin-file.sh\n")
        res_bin = self.sb.run("service_event scheduler scheduler_sh_read")
        self.assertEqual(res_bin.returncode, 0, res_bin.stderr)
        with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
            rb = json.load(f)
        self.assertFalse(rb["ok"])
        self.assertEqual(rb["code"], "binary")

        # 2. Backup roundtrip: create two custom scripts, read both via scheduler_sh_read
        s1_path = os.path.join(self.sb.jffs_scripts, "bk-alpha.sh")
        s2_path = os.path.join(self.sb.jffs_scripts, "bk-beta.sh")
        s1_content = "#!/bin/sh\necho alpha_orig\n"
        s2_content = "#!/bin/sh\necho beta_orig\n"
        with open(s1_path, "w", encoding="utf-8", newline="\n") as f:
            f.write(s1_content)
        with open(s2_path, "w", encoding="utf-8", newline="\n") as f:
            f.write(s2_content)

        bundled = {}
        for idx, sname in enumerate(["bk-alpha.sh", "bk-beta.sh"], start=1):
            with open(self.sb.custom_settings, "a", encoding="utf-8", newline="\n") as f:
                f.write(f"scheduler_scr_req_id bkr_{idx}\nscheduler_scr_name {sname}\n")
            rr = self.sb.run("service_event scheduler scheduler_sh_read")
            self.assertEqual(rr.returncode, 0, rr.stderr)
            with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
                rd = json.load(f)
            self.assertTrue(rd["ok"], rd)
            content_lf = rd["content"] if rd["content"].endswith("\n") else rd["content"] + "\n"
            bundled[sname] = content_lf

        # Delete bk-alpha.sh and modify bk-beta.sh locally
        os.remove(s1_path)
        with open(s2_path, "w", encoding="utf-8", newline="\n") as f:
            f.write("#!/bin/sh\necho beta_modified\n")

        # 3. Restore with overwrite=0 -> missing bk-alpha.sh restored (LF, 0755), existing bk-beta.sh rejected with exists & kept
        self._stage_script_transient("rst_1", "bk-alpha.sh", bundled["bk-alpha.sh"].encode("utf-8"), overwrite=False)
        self.sb.run("service_event scheduler scheduler_sh_save")
        with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
            rs1 = json.load(f)
        self.assertTrue(rs1["ok"])
        self.assertTrue(rs1["executable"])
        with open(s1_path, "r", encoding="utf-8") as f:
            self.assertEqual(f.read(), s1_content)

        self._stage_script_transient("rst_2", "bk-beta.sh", bundled["bk-beta.sh"].encode("utf-8"), overwrite=False)
        self.sb.run("service_event scheduler scheduler_sh_save")
        with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
            rs2 = json.load(f)
        self.assertFalse(rs2["ok"])
        self.assertEqual(rs2["code"], "exists")
        with open(s2_path, "r", encoding="utf-8") as f:
            self.assertIn("beta_modified", f.read())

        # 4. Restore bk-beta.sh with overwrite=1 -> overwritten cleanly
        self._stage_script_transient("rst_3", "bk-beta.sh", bundled["bk-beta.sh"].encode("utf-8"), overwrite=True)
        self.sb.run("service_event scheduler scheduler_sh_save")
        with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
            rs3 = json.load(f)
        self.assertTrue(rs3["ok"])
        with open(s2_path, "r", encoding="utf-8") as f:
            self.assertEqual(f.read(), s2_content)

    def test_universal_slot_allocation_zero_to_three_occupied(self):
        for occupied in range(0, 4):
            sb = RouterSandbox()
            try:
                for p in os.listdir(sb.www_user):
                    if p.startswith("user") and p.endswith(".asp"):
                        os.remove(os.path.join(sb.www_user, p))
                for i in range(1, occupied + 1):
                    with open(os.path.join(sb.www_user, f"user{i}.asp"), "w", encoding="utf-8", newline="\n") as f:
                        f.write(f"<!-- THIRD_PARTY_{i} -->\n")

                res = sb.run("mount_ui")
                self.assertEqual(res.returncode, 0, res.stderr)

                expected_slot = f"user{occupied + 1}.asp"
                slot_path = os.path.join(sb.www_user, expected_slot)
                self.assertTrue(os.path.exists(slot_path), f"Expected {expected_slot} for occupied={occupied}")
                with open(slot_path, "r", encoding="utf-8") as f:
                    self.assertIn("AS_SCHEDULER_UI_PAGE", f.read())

                for i in range(1, occupied + 1):
                    with open(os.path.join(sb.www_user, f"user{i}.asp"), "r", encoding="utf-8") as f:
                        self.assertEqual(f.read(), f"<!-- THIRD_PARTY_{i} -->\n")

                with open(sb.menutree_tmp, "r", encoding="utf-8") as f:
                    mt = f.read()
                self.assertIn(f'{{url: "{expected_slot}"', mt)
                self.assertIn("AS_SCHEDULER_TAB", mt)
            finally:
                sb.cleanup()

    def test_inplace_slot_reuse_and_duplicate_cleanup(self):
        # First mount places Scheduler on user4.asp
        res1 = self.sb.run("mount_ui")
        self.assertEqual(res1.returncode, 0, res1.stderr)
        u4 = os.path.join(self.sb.www_user, "user4.asp")
        self.assertTrue(os.path.exists(u4))

        # Simulate stale duplicate slot on user6.asp and upgraded scheduler_page.asp content
        u6 = os.path.join(self.sb.www_user, "user6.asp")
        with open(u6, "w", encoding="utf-8", newline="\n") as f:
            f.write("<!-- AS_SCHEDULER_UI_PAGE -->\n<!-- STALE_DUP -->\n")
        staged_asp = os.path.join(self.sb.addon_dir, "scheduler_page.asp")
        with open(staged_asp, "a", encoding="utf-8", newline="\n") as f:
            f.write("\n<!-- UPGRADE_MARKER_V121 -->\n")

        res2 = self.sb.run("mount_ui")
        self.assertEqual(res2.returncode, 0, res2.stderr)
        self.assertTrue(os.path.exists(u4), "Existing slot user4.asp should be reused in-place")
        self.assertFalse(os.path.exists(u6), "Duplicate slot user6.asp should be purged")
        with open(u4, "r", encoding="utf-8") as f:
            content = f.read()
        self.assertIn("UPGRADE_MARKER_V121", content)
        self.assertFalse(os.path.exists(os.path.join(self.sb.www_user, "user5.asp")), "Should not leak into user5.asp")

    def test_parallel_concurrent_mount_with_splitdns(self):
        splitdns_sh = os.path.abspath(
            os.path.join(PROJECT_ROOT, "..", "Split DNS (MerlinWRT addon)", "splitdns.sh")
        )
        splitdns_asp = os.path.abspath(
            os.path.join(PROJECT_ROOT, "..", "Split DNS (MerlinWRT addon)", "splitdns_page.asp")
        )
        if not os.path.exists(splitdns_sh):
            self.skipTest("Sibling Split DNS repo not found")

        for occupied in (0, 1, 2, 3):
            sb = RouterSandbox()
            try:
                split_dir = os.path.join(sb.root, "jffs_addons_splitdns")
                os.makedirs(split_dir, exist_ok=True)
                shutil.copy2(splitdns_sh, os.path.join(split_dir, "splitdns.sh"))
                if os.path.exists(splitdns_asp):
                    shutil.copy2(splitdns_asp, os.path.join(split_dir, "splitdns_page.asp"))

                for p in os.listdir(sb.www_user):
                    if p.startswith("user") and p.endswith(".asp"):
                        os.remove(os.path.join(sb.www_user, p))
                for i in range(1, occupied + 1):
                    with open(os.path.join(sb.www_user, f"user{i}.asp"), "w", encoding="utf-8", newline="\n") as f:
                        f.write(f"<!-- AWG_{i} -->\n")

                env = os.environ.copy()
                posix_bin = to_posix_path(sb.bin_dir)
                path_parts = [posix_bin]
                if GIT_USR_BIN:
                    path_parts.append(to_posix_path(GIT_USR_BIN))
                path_parts.append(env.get("PATH", ""))
                env["PATH"] = ":".join(path_parts)
                env["SCHED_ADDON_DIR"] = to_posix_path(sb.addon_dir)
                env["SCHED_WWW_USER_DIR"] = to_posix_path(sb.www_user)
                env["SCHED_JFFS_SCRIPTS_DIR"] = to_posix_path(sb.jffs_scripts)
                env["SCHED_CUSTOM_SETTINGS"] = to_posix_path(sb.custom_settings)
                env["SCHED_SYSLOG_PATH"] = to_posix_path(sb.syslog_path)
                env["SCHED_MENUTREE_TMP"] = to_posix_path(sb.menutree_tmp)
                env["SCHED_LOCKFILE"] = to_posix_path(sb.lockfile)
                env["SCHED_SAVE_TOK_FILE"] = to_posix_path(sb.save_tok_file)

                env["SPLITDNS_ADDON_DIR"] = to_posix_path(split_dir)
                env["SPLITDNS_WWW_USER_DIR"] = to_posix_path(sb.www_user)
                env["SPLITDNS_MENUTREE_TMP"] = to_posix_path(sb.menutree_tmp)
                env["SPLITDNS_LOCKFILE"] = to_posix_path(sb.lockfile)
                env["SPLITDNS_CUSTOM_SETTINGS"] = to_posix_path(sb.custom_settings)

                sched_posix = to_posix_path(os.path.join(sb.addon_dir, "scheduler.sh"))
                split_posix = to_posix_path(os.path.join(split_dir, "splitdns.sh"))

                p1 = subprocess.Popen(
                    [BASH_EXE, "-c", f'"{split_posix}" mount_ui'],
                    env=env, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, encoding="utf-8"
                )
                p2 = subprocess.Popen(
                    [BASH_EXE, "-c", f'"{sched_posix}" mount_ui'],
                    env=env, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, encoding="utf-8"
                )
                out1, err1 = p1.communicate(timeout=30)
                out2, err2 = p2.communicate(timeout=30)
                self.assertEqual(p1.returncode, 0, f"splitdns mount_ui failed (occ={occupied}): {err1}")
                self.assertEqual(p2.returncode, 0, f"scheduler mount_ui failed (occ={occupied}): {err2}")

                sched_slots = []
                split_slots = []
                for idx in range(1, 10):
                    p = os.path.join(sb.www_user, f"user{idx}.asp")
                    if not os.path.exists(p):
                        continue
                    with open(p, "r", encoding="utf-8") as f:
                        body = f.read()
                    if "AS_SCHEDULER_UI_PAGE" in body:
                        sched_slots.append(f"user{idx}.asp")
                    if "AS_SPLITDNS_UI_PAGE" in body:
                        split_slots.append(f"user{idx}.asp")

                self.assertEqual(len(sched_slots), 1, f"Scheduler slots={sched_slots} (occ={occupied})")
                self.assertEqual(len(split_slots), 1, f"SplitDNS slots={split_slots} (occ={occupied})")
                self.assertNotEqual(sched_slots[0], split_slots[0], "Slots must never collide")
                self.assertEqual(
                    {sched_slots[0], split_slots[0]},
                    {f"user{occupied + 1}.asp", f"user{occupied + 2}.asp"},
                )

                with open(sb.menutree_tmp, "r", encoding="utf-8") as f:
                    mt = f.read()
                self.assertIn(f'{{url: "{sched_slots[0]}"', mt)
                self.assertIn("AS_SCHEDULER_TAB", mt)
                self.assertIn(f'{{url: "{split_slots[0]}"', mt)
                self.assertIn('tabName: "Split DNS"', mt)
                self.assertIn('tabName: "AmneziaWG"', mt)
            finally:
                sb.cleanup()

        # 5. Broken syntax entry in backup fails sh -n without touching existing file
        self._stage_script_transient("rst_4", "bk-beta.sh", b"#!/bin/sh\nif true; then\n", overwrite=True)
        self.sb.run("service_event scheduler scheduler_sh_save")
        with open(os.path.join(self.sb.www_user, "scheduler_sh.htm"), "r", encoding="utf-8") as f:
            rs4 = json.load(f)
        self.assertFalse(rs4["ok"])
        self.assertEqual(rs4["code"], "syntax")
        with open(s2_path, "r", encoding="utf-8") as f:
            self.assertEqual(f.read(), s2_content)

    def test_universal_slot_allocation_zero_to_three_occupied(self):
        for occupied in range(0, 4):
            sb = RouterSandbox()
            try:
                for p in os.listdir(sb.www_user):
                    if p.startswith("user") and p.endswith(".asp"):
                        os.remove(os.path.join(sb.www_user, p))
                for i in range(1, occupied + 1):
                    with open(os.path.join(sb.www_user, f"user{i}.asp"), "w", encoding="utf-8", newline="\n") as f:
                        f.write(f"<!-- THIRD_PARTY_{i} -->\n")

                res = sb.run("mount_ui")
                self.assertEqual(res.returncode, 0, res.stderr)

                expected_slot = f"user{occupied + 1}.asp"
                slot_path = os.path.join(sb.www_user, expected_slot)
                self.assertTrue(os.path.exists(slot_path), f"Expected {expected_slot} for occupied={occupied}")
                with open(slot_path, "r", encoding="utf-8") as f:
                    self.assertIn("AS_SCHEDULER_UI_PAGE", f.read())

                for i in range(1, occupied + 1):
                    with open(os.path.join(sb.www_user, f"user{i}.asp"), "r", encoding="utf-8") as f:
                        self.assertEqual(f.read(), f"<!-- THIRD_PARTY_{i} -->\n")

                with open(sb.menutree_tmp, "r", encoding="utf-8") as f:
                    mt = f.read()
                self.assertIn(f'{{url: "{expected_slot}"', mt)
                self.assertIn("AS_SCHEDULER_TAB", mt)
            finally:
                sb.cleanup()

    def test_inplace_slot_reuse_and_duplicate_cleanup(self):
        # First mount places Scheduler on user4.asp
        res1 = self.sb.run("mount_ui")
        self.assertEqual(res1.returncode, 0, res1.stderr)
        u4 = os.path.join(self.sb.www_user, "user4.asp")
        self.assertTrue(os.path.exists(u4))

        # Simulate stale duplicate slot on user6.asp and upgraded scheduler_page.asp content
        u6 = os.path.join(self.sb.www_user, "user6.asp")
        with open(u6, "w", encoding="utf-8", newline="\n") as f:
            f.write("<!-- AS_SCHEDULER_UI_PAGE -->\n<!-- STALE_DUP -->\n")
        staged_asp = os.path.join(self.sb.addon_dir, "scheduler_page.asp")
        with open(staged_asp, "a", encoding="utf-8", newline="\n") as f:
            f.write("\n<!-- UPGRADE_MARKER_V121 -->\n")

        res2 = self.sb.run("mount_ui")
        self.assertEqual(res2.returncode, 0, res2.stderr)
        self.assertTrue(os.path.exists(u4), "Existing slot user4.asp should be reused in-place")
        self.assertFalse(os.path.exists(u6), "Duplicate slot user6.asp should be purged")
        with open(u4, "r", encoding="utf-8") as f:
            content = f.read()
        self.assertIn("UPGRADE_MARKER_V121", content)
        self.assertFalse(os.path.exists(os.path.join(self.sb.www_user, "user5.asp")), "Should not leak into user5.asp")

    def test_parallel_concurrent_mount_with_splitdns(self):
        splitdns_sh = os.path.abspath(
            os.path.join(PROJECT_ROOT, "..", "Split DNS (MerlinWRT addon)", "splitdns.sh")
        )
        splitdns_asp = os.path.abspath(
            os.path.join(PROJECT_ROOT, "..", "Split DNS (MerlinWRT addon)", "splitdns_page.asp")
        )
        if not os.path.exists(splitdns_sh):
            self.skipTest("Sibling Split DNS repo not found")

        for occupied in (0, 1, 2, 3):
            sb = RouterSandbox()
            try:
                split_dir = os.path.join(sb.root, "jffs_addons_splitdns")
                os.makedirs(split_dir, exist_ok=True)
                shutil.copy2(splitdns_sh, os.path.join(split_dir, "splitdns.sh"))
                if os.path.exists(splitdns_asp):
                    shutil.copy2(splitdns_asp, os.path.join(split_dir, "splitdns_page.asp"))

                for p in os.listdir(sb.www_user):
                    if p.startswith("user") and p.endswith(".asp"):
                        os.remove(os.path.join(sb.www_user, p))
                for i in range(1, occupied + 1):
                    with open(os.path.join(sb.www_user, f"user{i}.asp"), "w", encoding="utf-8", newline="\n") as f:
                        f.write(f"<!-- AWG_{i} -->\n")

                env = os.environ.copy()
                posix_bin = to_posix_path(sb.bin_dir)
                path_parts = [posix_bin]
                if GIT_USR_BIN:
                    path_parts.append(to_posix_path(GIT_USR_BIN))
                path_parts.append(env.get("PATH", ""))
                env["PATH"] = ":".join(path_parts)
                env["SCHED_ADDON_DIR"] = to_posix_path(sb.addon_dir)
                env["SCHED_WWW_USER_DIR"] = to_posix_path(sb.www_user)
                env["SCHED_JFFS_SCRIPTS_DIR"] = to_posix_path(sb.jffs_scripts)
                env["SCHED_CUSTOM_SETTINGS"] = to_posix_path(sb.custom_settings)
                env["SCHED_SYSLOG_PATH"] = to_posix_path(sb.syslog_path)
                env["SCHED_MENUTREE_TMP"] = to_posix_path(sb.menutree_tmp)
                env["SCHED_LOCKFILE"] = to_posix_path(sb.lockfile)
                env["SCHED_SAVE_TOK_FILE"] = to_posix_path(sb.save_tok_file)

                env["SPLITDNS_ADDON_DIR"] = to_posix_path(split_dir)
                env["SPLITDNS_WWW_USER_DIR"] = to_posix_path(sb.www_user)
                env["SPLITDNS_MENUTREE_TMP"] = to_posix_path(sb.menutree_tmp)
                env["SPLITDNS_LOCKFILE"] = to_posix_path(sb.lockfile)
                env["SPLITDNS_CUSTOM_SETTINGS"] = to_posix_path(sb.custom_settings)

                sched_posix = to_posix_path(os.path.join(sb.addon_dir, "scheduler.sh"))
                split_posix = to_posix_path(os.path.join(split_dir, "splitdns.sh"))

                p1 = subprocess.Popen(
                    [BASH_EXE, "-c", f'"{split_posix}" mount_ui'],
                    env=env, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, encoding="utf-8"
                )
                p2 = subprocess.Popen(
                    [BASH_EXE, "-c", f'"{sched_posix}" mount_ui'],
                    env=env, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, encoding="utf-8"
                )
                out1, err1 = p1.communicate(timeout=30)
                out2, err2 = p2.communicate(timeout=30)
                self.assertEqual(p1.returncode, 0, f"splitdns mount_ui failed (occ={occupied}): {err1}")
                self.assertEqual(p2.returncode, 0, f"scheduler mount_ui failed (occ={occupied}): {err2}")

                sched_slots = []
                split_slots = []
                for idx in range(1, 10):
                    p = os.path.join(sb.www_user, f"user{idx}.asp")
                    if not os.path.exists(p):
                        continue
                    with open(p, "r", encoding="utf-8") as f:
                        body = f.read()
                    if "AS_SCHEDULER_UI_PAGE" in body:
                        sched_slots.append(f"user{idx}.asp")
                    if "AS_SPLITDNS_UI_PAGE" in body:
                        split_slots.append(f"user{idx}.asp")

                self.assertEqual(len(sched_slots), 1, f"Scheduler slots={sched_slots} (occ={occupied})")
                self.assertEqual(len(split_slots), 1, f"SplitDNS slots={split_slots} (occ={occupied})")
                self.assertNotEqual(sched_slots[0], split_slots[0], "Slots must never collide")
                self.assertEqual(
                    {sched_slots[0], split_slots[0]},
                    {f"user{occupied + 1}.asp", f"user{occupied + 2}.asp"},
                )

                with open(sb.menutree_tmp, "r", encoding="utf-8") as f:
                    mt = f.read()
                self.assertIn(f'{{url: "{sched_slots[0]}"', mt)
                self.assertIn("AS_SCHEDULER_TAB", mt)
                self.assertIn(f'{{url: "{split_slots[0]}"', mt)
                self.assertIn('tabName: "Split DNS"', mt)
                self.assertIn('tabName: "AmneziaWG"', mt)
            finally:
                sb.cleanup()


class Tier3WebUIStaticAuditTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        with open(PAGE_ASP, "r", encoding="utf-8") as f:
            cls.html = f.read()
        cls.ru_keys, cls.en_keys = cls._extract_lang_keys(cls.html)

    @staticmethod
    def _extract_lang_keys(html: str):
        # Extract SCHEDULER_LANG = { ru: { ... }, en: { ... } };
        m = re.search(r"var\s+SCHEDULER_LANG\s*=\s*\{(.*?)\n\};", html, re.DOTALL)
        assert m, "SCHEDULER_LANG dictionary not found in scheduler_page.asp"
        body = m.group(1)

        m_ru = re.search(r"\bru:\s*\{(.*?)\n\s*\},\s*\n\s*en:\s*\{(.*?)\n\s*\}", body, re.DOTALL)
        assert m_ru, "Could not split ru and en sections in SCHEDULER_LANG"

        key_re = re.compile(r"^\s*([a-zA-Z0-9_]+)\s*:", re.MULTILINE)
        ru_keys = set(key_re.findall(m_ru.group(1)))
        en_keys = set(key_re.findall(m_ru.group(2)))
        return ru_keys, en_keys

    def test_ui_marker_present(self):
        self.assertIn("<!-- AS_SCHEDULER_UI_PAGE -->", self.html)

    def test_ru_en_dictionary_parity(self):
        missing_in_en = sorted(self.ru_keys - self.en_keys)
        missing_in_ru = sorted(self.en_keys - self.ru_keys)
        self.assertEqual(missing_in_en, [], f"Keys missing in EN: {missing_in_en}")
        self.assertEqual(missing_in_ru, [], f"Keys missing in RU: {missing_in_ru}")

    def test_all_i18n_and_hint_keys_resolve(self):
        attrs = re.findall(r'data-(?:i18n|i18n-val|i18n-ph|hint)="([^"]+)"', self.html)
        self.assertGreater(len(attrs), 40, "Expected rich i18n and hover hint coverage")
        for key in attrs:
            self.assertIn(key, self.ru_keys, f"Attribute key '{key}' missing in RU dictionary")
            self.assertIn(key, self.en_keys, f"Attribute key '{key}' missing in EN dictionary")

    def test_hover_hint_coverage_on_controls(self):
        # Verify hover event delegation is wired
        self.assertIn('document.addEventListener("mouseover"', self.html)
        self.assertIn('document.addEventListener("mouseout"', self.html)
        self.assertIn("overlib(", self.html)
        self.assertIn("nd()", self.html)

        # Every <a class="hintstyle"> label must have data-hint resolving in RU & EN
        hintstyle_tags = re.findall(r'<a\b[^>]*class="hintstyle"[^>]*>', self.html)
        self.assertGreaterEqual(len(hintstyle_tags), 20)
        for tag in hintstyle_tags:
            m = re.search(r'data-hint="([^"]+)"', tag)
            self.assertIsNotNone(m, f"hintstyle link missing data-hint: {tag}")
            self.assertIn(m.group(1), self.ru_keys)
            self.assertIn(m.group(1), self.en_keys)

        # Task toggle icon must carry hover-triggered hint_row_toggle
        self.assertIn('data-hint", "hint_row_toggle"', self.html)
        self.assertIn('data-hint-trigger", "hover"', self.html)

        # Native VPN Director & Split DNS UI assets + instant apply + drag-and-drop
        for token in [
            "/images/New_ui/enable.svg",
            "/images/New_ui/disable.svg",
            "/images/New_ui/enable_hover.svg",
            "/images/New_ui/disable_hover.svg",
            "add_btn sched-thead-add-btn",
            "edit_btn sched-icon-btn",
            "remove_btn sched-icon-btn",
            "button_gen sched-run-btn",
            "sched-drag-handle",
            "saveAndApplySilent",
        ]:
            self.assertIn(token, self.html, f"Missing expected UI feature/asset: {token}")

        # Apply button and dirty banner must be removed (instant silent apply)
        self.assertNotIn("btn_apply_main", self.html)
        self.assertNotIn("ui_dirty_banner", self.html)

        # Buttons and textareas must NOT carry data-hint (avoid off-cursor overlib)
        self.assertNotRegex(self.html, r'<input\b[^>]*type="button"[^>]*data-hint=')
        self.assertNotRegex(self.html, r'<input\b[^>]*data-hint=[^>]*type="button"')
        self.assertNotRegex(self.html, r'<textarea\b[^>]*data-hint=')
        self.assertNotRegex(self.html, r'<select\b[^>]*data-hint=')

        # Section headers with buttons must enforce white text title class
        self.assertIn("sched-thead-title", self.html)

        # Verify overlib LEFT-placement -150px firmware bug override
        self.assertIn("schedHorizontalPlacement", self.html)
        self.assertIn('registerHook("horizontalPlacement"', self.html)

        # Verify >100% progress fix (no showLoading(actionWait)), double syslog rows, and ADDON_VERSION sync
        self.assertIn("showLoading();", self.html)
        self.assertNotIn("showLoading(actionWait)", self.html)
        self.assertIn('rows="16"', self.html)
        self.assertIn("ADDON_VERSION", self.html)

        with open(SCHEDULER_SH, "r", encoding="utf-8") as sf:
            sh_src = sf.read()
        self.assertIn('sh "$ADDON_DIR/scheduler.sh" mount_ui', sh_src)
        self.assertIn('sh "$ADDON_DIR/scheduler.sh" apply', sh_src)
        self.assertIn("/tmp/addonwebui.lock", sh_src)
        self.assertIn("set -C;", sh_src)
        self.assertIn("${MENUTREE_TMP}.new.$$", sh_src)

        # Verify silent /start_apply.htm + flag="background" RPC & save_tok polling
        self.assertNotIn("/applyapp.cgi", self.html)
        self.assertIn('name="flag"', self.html)
        self.assertIn('form.flag.value = "background"', self.html)
        self.assertIn("scheduler_save_tok", self.html)
        self.assertIn("pollStatusForToken", self.html)

        # Verify togglingRowIndex is reset BEFORE applyParsedStatus(parsed) and table re-renders on timeout
        m_save = re.search(r"function saveAndApplySilent\(onDone\)\s*\{(.*?)\n\}", self.html, re.DOTALL)
        self.assertIsNotNone(m_save, "saveAndApplySilent function not found")
        save_body = m_save.group(1)
        idx_reset = save_body.find("togglingRowIndex = -1;")
        idx_apply = save_body.find("applyParsedStatus(parsed);")
        self.assertNotEqual(idx_reset, -1)
        self.assertNotEqual(idx_apply, -1)
        self.assertLess(idx_reset, idx_apply, "togglingRowIndex must reset before applyParsedStatus(parsed)")
        self.assertIn("renderManagedTasksTable();", save_body)

        # Verify script upload card, viewer modal, Task List header, and XSS-safe RPC endpoints
        for token in [
            "modal_script_file",
            "modal_script_card",
            "modal_script_filename",
            "modal_script_error_box",
            "modal_script_preview",
            "btn_modal_save",
            "script_view_modal",
            "script_view_textarea",
            "btn_script_view_copy",
            "sec_task_list",
            "scheduler_sh_check",
            "scheduler_sh_save",
            "scheduler_sh_read",
            "scheduler_sh_del",
            "/user/scheduler_sh.htm",
            "chk_export_include_scripts",
            "ui_backup_export_status",
            "ui_backup_import_status",
            "extractAllTaskJffsScriptNames",
            "readScriptFromRouter",
            "refreshDiscoveredScriptsFromRouter",
            "utf8ByteLength",
            "hasBinaryControlChars",
            "confirm_import_scripts",
            "confirm_import_overwrite",
        ]:
            self.assertIn(token, self.html, f"Missing expected script upload/viewer/backup feature: {token}")

        # Backup include-scripts checkbox must be checked by default
        self.assertRegex(self.html, r'<input\b[^>]*id="chk_export_include_scripts"[^>]*checked="checked"')

        # Version parity across scheduler.sh, install.sh, and scheduler_page.asp
        with open(INSTALL_SH, "r", encoding="utf-8") as inf:
            inst_src = inf.read()
        m_sh = re.search(r'^VERSION="([^"]+)"', sh_src, re.MULTILINE)
        m_in = re.search(r'^VERSION="([^"]+)"', inst_src, re.MULTILINE)
        m_ui = re.search(r'var\s+ADDON_VERSION\s*=\s*"([^"]+)"', self.html)
        self.assertIsNotNone(m_sh)
        self.assertIsNotNone(m_in)
        self.assertIsNotNone(m_ui)
        self.assertEqual(m_sh.group(1), m_in.group(1))
        self.assertEqual(m_sh.group(1), m_ui.group(1))

        # Asuswrt-Merlin httpd check_xss_blacklist() strips action_script/URLs containing "script"
        for action_name in re.findall(r'submitViaMerlinApi\("([^"]+)"', self.html):
            self.assertNotIn("script", action_name.lower(), f"action_script '{action_name}' triggers Merlin XSS blacklist")
        for endpoint in re.findall(r'/user/scheduler_[a-zA-Z0-9_]+\.htm', self.html):
            self.assertNotIn("script", endpoint.lower(), f"Endpoint '{endpoint}' triggers Merlin XSS blacklist")


def run_suite(selected_tier=0, verbose=False):
    loader = unittest.TestLoader()
    suite = unittest.TestSuite()
    if selected_tier in (0, 1):
        suite.addTests(loader.loadTestsFromTestCase(Tier1StaticTests))
    if selected_tier in (0, 2):
        suite.addTests(loader.loadTestsFromTestCase(Tier2BackendFunctionalTests))
    if selected_tier in (0, 3):
        suite.addTests(loader.loadTestsFromTestCase(Tier3WebUIStaticAuditTests))

    runner = unittest.TextTestRunner(verbosity=2 if verbose else 1)
    result = runner.run(suite)
    return result.wasSuccessful()


if __name__ == "__main__":
    ok = run_suite(verbose=True)
    sys.exit(0 if ok else 1)
