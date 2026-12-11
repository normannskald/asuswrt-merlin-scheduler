<!-- AS_SCHEDULER_UI_PAGE -->
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="X-UA-Compatible" content="IE=Edge" />
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta http-equiv="Pragma" content="no-cache" />
<meta http-equiv="Expires" content="-1" />
<link rel="shortcut icon" href="/images/favicon.png" />
<link rel="icon" href="/images/favicon.png" />
<title>Scheduler</title>
<link rel="stylesheet" type="text/css" href="/index_style.css" />
<link rel="stylesheet" type="text/css" href="/form_style.css" />
<link rel="stylesheet" type="text/css" href="/other.css" />
<script type="text/javascript" src="/state.js"></script>
<script type="text/javascript" src="/general.js"></script>
<script type="text/javascript" src="/popup.js"></script>
<script type="text/javascript" src="/help.js"></script>
<script type="text/javascript" src="/validator.js"></script>
<script type="text/javascript" src="/js/jquery.js"></script>
<style type="text/css">
/* <![CDATA[ */
.sched-subtext {
    font-size: 11px;
    color: #CCCCCC;
    margin-top: 3px;
    line-height: 1.35;
}
.sched-badge {
    display: inline-block;
    padding: 2px 7px;
    border-radius: 3px;
    font-size: 11px;
    font-weight: bold;
    background-color: #2F3A3E;
    color: #FFCC00;
    border: 1px solid #5A6A70;
    margin-left: 6px;
}
.sched-cron-pill {
    display: inline-block;
    padding: 1px 6px;
    border-radius: 3px;
    font-family: Courier New, Courier, monospace;
    font-size: 11px;
    background-color: #1F2D35;
    color: #FFCC00;
    border: 1px solid #485860;
    margin-top: 3px;
}
.sched-status-pill {
    display: inline-block;
    padding: 2px 8px;
    border-radius: 3px;
    font-size: 11px;
    font-weight: bold;
}
.sched-pill-ok {
    background-color: #1E4620;
    color: #98FB98;
    border: 1px solid #3C763D;
}
.sched-pill-warn {
    background-color: #4A3810;
    color: #FFCC00;
    border: 1px solid #8A6D3B;
}
.sched-pill-err {
    background-color: #5A1E1E;
    color: #FFB4B4;
    border: 1px solid #A94442;
}
.sched-dot {
    display: inline-block;
    width: 8px;
    height: 8px;
    border-radius: 50%;
    margin-right: 6px;
    vertical-align: middle;
}
.sched-dot-on { background-color: #5CB85C; }
.sched-dot-off { background-color: #888888; }
.sched-thead-add-wrap,
.sched-thead-bar {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 8px;
    min-height: 24px;
}
.sched-thead-add-left {
    display: inline-flex;
    align-items: center;
    gap: 6px;
}
.sched-thead-add-btn {
    width: 22px !important;
    height: 22px !important;
    background-size: 22px 22px !important;
    vertical-align: middle;
    margin: 0 !important;
}
.sched-saving-indicator {
    display: none;
    font-size: 11px;
    color: #FFCC00;
    font-weight: normal;
}
.sched-toggle-img {
    width: 20px;
    height: 20px;
    cursor: pointer;
    vertical-align: middle;
}
.sched-icon-btn {
    width: 24px !important;
    height: 24px !important;
    background-size: 24px 24px !important;
    vertical-align: middle;
    margin: 0 2px;
}
.sched-run-btn {
    min-width: 0 !important;
    width: auto !important;
    height: 24px !important;
    line-height: 20px !important;
    padding: 0 10px !important;
    font-size: 11px !important;
}
.sched-drag-handle {
    display: inline-block;
    cursor: move;
    color: #99A9B1;
    font-weight: bold;
    font-size: 14px;
    padding: 2px 4px 2px 2px;
    margin-right: 12px;
    user-select: none;
    vertical-align: middle;
}
.sched-task-row:hover .sched-drag-handle {
    color: #FFCC00;
}
.sched-task-row.dragging {
    opacity: 0.45;
}
.sched-task-row.drag-over td {
    border-top: 2px solid #FFCC00 !important;
}
.sched-preset-bar {
    background-color: #3B474B;
    border: 1px solid #22292C;
    padding: 6px 8px;
    margin-top: 6px;
    display: flex;
    align-items: center;
    flex-wrap: wrap;
    gap: 5px;
}
.sched-preset-label {
    font-size: 11px;
    color: #FFCC00;
    font-weight: bold;
    margin-right: 4px;
}
.sched-cmd-cell {
    text-align: left !important;
    padding: 4px 8px !important;
    font-family: Courier New, Courier, monospace !important;
    font-size: 12px;
    word-break: break-all;
}
.sched-name-cell {
    text-align: left !important;
    padding: 4px 8px !important;
    word-break: break-word;
    font-family: Arial, Helvetica, sans-serif !important;
}
.sched-sched-cell {
    text-align: left !important;
    padding: 4px 8px !important;
    font-family: Arial, Helvetica, sans-serif !important;
}
.textarea_ssh_table {
    width: 100%;
    background-color: #1F2D35;
    color: #FFFFFF;
    font-family: Courier New, Courier, monospace;
    font-size: 12px;
    padding: 6px;
    border: 1px solid #22292C;
    box-sizing: border-box;
    resize: vertical;
}
.sched-modal-box {
    position: fixed;
    top: 6%;
    left: 50%;
    transform: translate(-50%, 0);
    z-index: 10001;
    width: 640px;
    max-width: 95%;
    max-height: 88vh;
    overflow-y: auto;
    background-color: #283438;
    border: 2px solid #5A6A70;
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.75);
    padding: 16px;
}
.sched-modal-divider {
    width: 100%;
    height: 1px;
    background-color: #5A6A70;
    margin-bottom: 10px;
}
.sched-wd-group {
    display: flex;
    flex-wrap: wrap;
    gap: 6px;
    margin-top: 4px;
}
.sched-wd-chip {
    display: inline-flex;
    align-items: center;
    gap: 4px;
    padding: 3px 8px;
    background-color: #1F2D35;
    border: 1px solid #485860;
    border-radius: 3px;
    cursor: pointer;
    font-size: 12px;
}
.sched-raw-grid {
    display: flex;
    gap: 6px;
    flex-wrap: wrap;
}
.sched-raw-col {
    flex: 1 1 75px;
    text-align: center;
}
.sched-raw-col label {
    display: block;
    font-size: 10px;
    color: #CCCCCC;
    margin-bottom: 2px;
}
.sched-raw-col input {
    width: 92%;
    text-align: center;
    font-family: Courier New, Courier, monospace;
}
.sched-preview-box {
    background-color: #1F2D35;
    border: 1px solid #485860;
    padding: 8px 10px;
    font-size: 12px;
    line-height: 1.45;
}
.sched-btn-sm {
    min-width: 0 !important;
    width: auto !important;
    height: 24px !important;
    line-height: 20px !important;
    padding: 0 8px !important;
    font-size: 11px !important;
}
.FormTable thead td,
.FormTable_table thead td {
    font-family: Arial, Helvetica, sans-serif !important;
    font-size: 12px !important;
    font-weight: bold !important;
    color: #FFFFFF !important;
    line-height: 24px !important;
    height: 24px !important;
    padding: 3px 6px 3px 10px !important;
}
.FormTable thead td span.sched-thead-title,
.FormTable_table thead td span.sched-thead-title {
    font-family: Arial, Helvetica, sans-serif !important;
    font-size: 12px !important;
    font-weight: bold !important;
    color: #FFFFFF !important;
    background: transparent !important;
    background-color: transparent !important;
    padding: 0 !important;
    margin: 0 !important;
    line-height: 24px !important;
}
#overDiv {
    z-index: 20002 !important;
}
.sched-upload-card {
    background-color: #1F2D35;
    border: 1px solid #485860;
    padding: 8px 10px;
    margin-top: 6px;
}
.sched-upload-row {
    display: flex;
    align-items: center;
    flex-wrap: wrap;
    gap: 6px;
}
.sched-upload-err {
    background-color: #3D1B1B;
    border: 1px solid #A94442;
    color: #FFB4B4;
    font-family: Courier New, Courier, monospace;
    font-size: 11px;
    padding: 6px 8px;
    margin-top: 6px;
    white-space: pre-wrap;
    word-break: break-word;
}
.sched-upload-warn {
    background-color: #4A3810;
    border: 1px solid #8A6D3B;
    color: #FFCC00;
    font-size: 11px;
    padding: 5px 8px;
    margin-top: 6px;
    line-height: 1.35;
}
.sched-modal-wide {
    width: 720px;
}
.sched-view-code-btn {
    margin-top: 4px !important;
    display: inline-block;
}
/* ]]> */
</style>
</head>
<body onload="initSchedulerPage();" onunload="return unload_body();" class="bg">
<div id="TopBanner"></div>
<div id="Loading" class="popup_bg"></div>

<!-- Modal background and dialog for Add/Edit Task -->
<div id="task_modal_bg" class="popup_bg" style="display:none; z-index:10000;"></div>
<div id="task_modal" class="sched-modal-box" style="display:none;">
    <div class="formfonttitle" id="modal_task_title" style="font-size:14px; margin-bottom:8px;" data-i18n="modal_add_title">Добавление задачи</div>
    <div class="sched-modal-divider"></div>
    <table width="100%" border="1" align="center" cellpadding="4" cellspacing="0" bordercolor="#6b8fa3" class="FormTable">
        <tbody>
            <tr>
                <th width="28%">
                    <a class="hintstyle" href="javascript:void(0);" data-hint="hint_modal_name"><span data-i18n="lbl_modal_name">Название задачи</span></a>
                </th>
                <td>
                    <input type="text" id="modal_task_name" class="input_32_table" maxlength="64" placeholder="Например: Ночной рестарт VPN" data-i18n-ph="ph_task_name" style="width:95%;" autocorrect="off" autocapitalize="off" />
                </td>
            </tr>
            <tr>
                <th>
                    <a class="hintstyle" href="javascript:void(0);" data-hint="hint_modal_enabled"><span data-i18n="lbl_modal_enabled">Состояние задачи</span></a>
                </th>
                <td>
                    <label style="cursor:pointer;">
                        <input type="checkbox" id="modal_task_enabled" checked="checked" class="input" />
                        <span data-i18n="lbl_task_active_chk">Задача активна (добавлять в cru)</span>
                    </label>
                </td>
            </tr>
            <tr>
                <th>
                    <a class="hintstyle" href="javascript:void(0);" data-hint="hint_modal_sched_mode"><span data-i18n="lbl_sched_mode">Режим расписания</span></a>
                </th>
                <td>
                    <label style="margin-right:14px; cursor:pointer;">
                        <input type="radio" name="sched_mode_radio" id="sched_mode_visual" value="visual" checked="checked" onchange="switchScheduleMode('visual');" />
                        <span data-i18n="opt_mode_visual">Визуальный конструктор</span>
                    </label>
                    <label style="cursor:pointer;">
                        <input type="radio" name="sched_mode_radio" id="sched_mode_raw" value="raw" onchange="switchScheduleMode('raw');" />
                        <span data-i18n="opt_mode_raw">Ручной ввод Cron (5 полей)</span>
                    </label>
                </td>
            </tr>

            <!-- Visual Builder Block -->
            <tr id="row_visual_freq">
                <th>
                    <a class="hintstyle" href="javascript:void(0);" data-hint="hint_modal_freq"><span data-i18n="lbl_freq">Периодичность</span></a>
                </th>
                <td>
                    <select id="vis_freq" class="input_option" onchange="onVisualBuilderChange();" style="width:96%;">
                        <option value="daily" data-i18n="freq_daily">Ежедневно</option>
                        <option value="weekly" data-i18n="freq_weekly">По дням недели</option>
                        <option value="every_n_days" data-i18n="freq_every_n_days">Каждые N дней</option>
                        <option value="monthly" data-i18n="freq_monthly">Ежемесячно (число месяца)</option>
                        <option value="every_n_hours" data-i18n="freq_every_n_hours">Каждые N часов</option>
                        <option value="every_n_minutes" data-i18n="freq_every_n_minutes">Каждые N минут</option>
                    </select>
                </td>
            </tr>
            <tr id="row_visual_weekdays" style="display:none;">
                <th>
                    <a class="hintstyle" href="javascript:void(0);" data-hint="hint_modal_weekdays"><span data-i18n="lbl_weekdays">Дни недели</span></a>
                </th>
                <td>
                    <div class="sched-wd-group">
                        <label class="sched-wd-chip"><input type="checkbox" class="vis-wd" value="1" checked="checked" onchange="onVisualBuilderChange();" /><span data-i18n="wd_mon">Пн</span></label>
                        <label class="sched-wd-chip"><input type="checkbox" class="vis-wd" value="2" onchange="onVisualBuilderChange();" /><span data-i18n="wd_tue">Вт</span></label>
                        <label class="sched-wd-chip"><input type="checkbox" class="vis-wd" value="3" onchange="onVisualBuilderChange();" /><span data-i18n="wd_wed">Ср</span></label>
                        <label class="sched-wd-chip"><input type="checkbox" class="vis-wd" value="4" onchange="onVisualBuilderChange();" /><span data-i18n="wd_thu">Чт</span></label>
                        <label class="sched-wd-chip"><input type="checkbox" class="vis-wd" value="5" onchange="onVisualBuilderChange();" /><span data-i18n="wd_fri">Пт</span></label>
                        <label class="sched-wd-chip"><input type="checkbox" class="vis-wd" value="6" onchange="onVisualBuilderChange();" /><span data-i18n="wd_sat">Сб</span></label>
                        <label class="sched-wd-chip"><input type="checkbox" class="vis-wd" value="0" onchange="onVisualBuilderChange();" /><span data-i18n="wd_sun">Вс</span></label>
                    </div>
                </td>
            </tr>
            <tr id="row_visual_interval" style="display:none;">
                <th>
                    <a class="hintstyle" href="javascript:void(0);" data-hint="hint_modal_interval"><span id="lbl_interval_title" data-i18n="lbl_interval">Интервал (N)</span></a>
                </th>
                <td>
                    <select id="vis_interval" class="input_option" onchange="onVisualBuilderChange();" style="width:120px;"></select>
                    <span id="vis_interval_unit" class="sched-subtext" style="display:inline; margin-left:8px;"></span>
                </td>
            </tr>
            <tr id="row_visual_dom" style="display:none;">
                <th>
                    <a class="hintstyle" href="javascript:void(0);" data-hint="hint_modal_dom"><span data-i18n="lbl_dom">День месяца</span></a>
                </th>
                <td>
                    <select id="vis_dom" class="input_option" onchange="onVisualBuilderChange();" style="width:120px;"></select>
                </td>
            </tr>
            <tr id="row_visual_time">
                <th>
                    <a class="hintstyle" href="javascript:void(0);" data-hint="hint_modal_time"><span id="lbl_time_title" data-i18n="lbl_time">Время запуска</span></a>
                </th>
                <td>
                    <span id="wrap_vis_hour">
                        <select id="vis_hour" class="input_option" onchange="onVisualBuilderChange();" style="width:70px;"></select>
                        <span style="margin:0 4px;">:</span>
                    </span>
                    <select id="vis_minute" class="input_option" onchange="onVisualBuilderChange();" style="width:70px;"></select>
                    <span id="lbl_minute_hint" class="sched-subtext" style="display:inline; margin-left:6px;"></span>
                </td>
            </tr>

            <!-- Raw Cron Block -->
            <tr id="row_raw_cron" style="display:none;">
                <th>
                    <a class="hintstyle" href="javascript:void(0);" data-hint="hint_modal_raw_cron"><span data-i18n="lbl_raw_cron">Выражение Cron</span></a>
                </th>
                <td>
                    <div class="sched-raw-grid">
                        <div class="sched-raw-col"><label data-i18n="cron_f_min">Мин (0-59)</label><input type="text" id="raw_min" class="input_6_table" value="30" oninput="onRawCronChange();" autocorrect="off" autocapitalize="off" /></div>
                        <div class="sched-raw-col"><label data-i18n="cron_f_hour">Час (0-23)</label><input type="text" id="raw_hour" class="input_6_table" value="4" oninput="onRawCronChange();" autocorrect="off" autocapitalize="off" /></div>
                        <div class="sched-raw-col"><label data-i18n="cron_f_dom">День (1-31)</label><input type="text" id="raw_dom" class="input_6_table" value="*" oninput="onRawCronChange();" autocorrect="off" autocapitalize="off" /></div>
                        <div class="sched-raw-col"><label data-i18n="cron_f_mon">Мес (1-12)</label><input type="text" id="raw_mon" class="input_6_table" value="*" oninput="onRawCronChange();" autocorrect="off" autocapitalize="off" /></div>
                        <div class="sched-raw-col"><label data-i18n="cron_f_dow">Д.нед (0-7)</label><input type="text" id="raw_dow" class="input_6_table" value="*" oninput="onRawCronChange();" autocorrect="off" autocapitalize="off" /></div>
                    </div>
                    <div class="sched-preset-bar" style="margin-top:8px;">
                        <span class="sched-preset-label" data-i18n="lbl_quick_sched">Шаблоны:</span>
                        <input type="button" class="button_gen sched-btn-sm" value="04:30" onclick="applyQuickCron('30 4 * * *');" />
                        <input type="button" class="button_gen sched-btn-sm" data-i18n-val="qsched_hourly" value="Каждый час" onclick="applyQuickCron('0 * * * *');" />
                        <input type="button" class="button_gen sched-btn-sm" data-i18n-val="qsched_5min" value="Каждые 5 мин" onclick="applyQuickCron('*/5 * * * *');" />
                        <input type="button" class="button_gen sched-btn-sm" data-i18n-val="qsched_sun" value="Вс 03:00" onclick="applyQuickCron('0 3 * * 0');" />
                    </div>
                </td>
            </tr>

            <!-- Live Schedule Preview -->
            <tr>
                <th>
                    <a class="hintstyle" href="javascript:void(0);" data-hint="hint_modal_preview"><span data-i18n="lbl_sched_preview">Расшифровка и прогноз</span></a>
                </th>
                <td>
                    <div class="sched-preview-box">
                        <div><strong data-i18n="lbl_cron_expr">Cron:</strong> <span id="preview_cron_expr" class="sched-cron-pill">30 4 * * *</span></div>
                        <div id="preview_cron_human" style="margin-top:4px; color:#FFFFFF;"></div>
                        <div id="preview_next_runs" class="sched-subtext" style="margin-top:4px;"></div>
                    </div>
                </td>
            </tr>

            <!-- Discovered Scripts, .sh File Upload & Quick Command Presets -->
            <tr>
                <th>
                    <a class="hintstyle" href="javascript:void(0);" data-hint="hint_modal_scripts"><span data-i18n="lbl_jffs_scripts">Скрипты /jffs/scripts/</span></a>
                </th>
                <td>
                    <select id="modal_discovered_script" class="input_option" onchange="onDiscoveredScriptSelect();" style="width:96%;">
                        <option value="" data-i18n="opt_select_script">-- Выбрать найденный скрипт (опционально) --</option>
                    </select>
                </td>
            </tr>
            <tr>
                <th>
                    <a class="hintstyle" href="javascript:void(0);" data-hint="hint_modal_upload"><span data-i18n="lbl_upload_script">Загрузить скрипт (.sh)</span></a>
                </th>
                <td>
                    <input type="file" id="modal_script_file" accept=".sh,text/x-shellscript,text/plain" style="display:none;" onchange="onModalScriptFileChange();" />
                    <div class="sched-upload-row">
                        <input type="button" class="button_gen sched-btn-sm" id="btn_choose_script_file" data-i18n-val="btn_choose_sh" value="Выбрать .sh файл..." onclick="triggerScriptFilePicker();" />
                        <span class="sched-subtext" style="display:inline; margin-top:0;" data-i18n="upload_defer_note">&#8804; 16 КБ; запишется в /jffs/scripts/ при сохранении</span>
                    </div>
                    <div id="modal_script_card" class="sched-upload-card" style="display:none;">
                        <div class="sched-upload-row">
                            <span style="font-family:Courier New, monospace; font-size:12px; color:#CCCCCC;">/jffs/scripts/</span>
                            <input type="text" id="modal_script_filename" class="input_15_table" maxlength="64" style="width:185px; font-family:Courier New, monospace;" oninput="onStagedFilenameInput();" autocorrect="off" autocapitalize="off" />
                            <span id="modal_script_meta" class="sched-subtext" style="display:inline; margin-top:0;"></span>
                            <input type="button" class="button_gen sched-btn-sm" id="btn_toggle_script_preview" data-i18n-val="btn_show_code" value="Показать код" onclick="toggleStagedScriptPreview();" />
                            <input type="button" class="button_gen sched-btn-sm" id="btn_clear_script_file" data-i18n-val="btn_remove_file" value="Убрать файл" onclick="clearStagedScript();" />
                        </div>
                        <div style="margin-top:6px;">
                            <span id="modal_script_status_pill" class="sched-status-pill"></span>
                        </div>
                        <div id="modal_script_warnings" style="display:none;"></div>
                        <div id="modal_script_error_box" class="sched-upload-err" style="display:none;"></div>
                        <div id="modal_script_preview_wrap" style="display:none; margin-top:6px;">
                            <textarea id="modal_script_preview" rows="8" wrap="off" readonly="readonly" class="textarea_ssh_table"></textarea>
                        </div>
                    </div>
                </td>
            </tr>
            <tr>
                <th>
                    <a class="hintstyle" href="javascript:void(0);" data-hint="hint_modal_command"><span data-i18n="lbl_command">Команда / путь к скрипту</span></a>
                </th>
                <td>
                    <input type="text" id="modal_task_command" class="input_32_table" maxlength="512" placeholder="/jffs/scripts/my-script.sh" data-i18n-ph="ph_command" style="width:95%; font-family:Courier New, monospace;" autocorrect="off" autocapitalize="off" />
                    <div class="sched-preset-bar" style="margin-top:6px;">
                        <span class="sched-preset-label" data-i18n="lbl_cmd_presets">Пресеты:</span>
                        <input type="button" class="button_gen sched-btn-sm" data-i18n-val="pre_reboot" value="Reboot" onclick="fillCommandPreset('reboot', 'pre_reboot_name');" />
                        <input type="button" class="button_gen sched-btn-sm" data-i18n-val="pre_wan" value="Restart WAN" onclick="fillCommandPreset('service restart_wan', 'pre_wan_name');" />
                        <input type="button" class="button_gen sched-btn-sm" data-i18n-val="pre_dns" value="Restart DNS" onclick="fillCommandPreset('service restart_dnsmasq', 'pre_dns_name');" />
                        <input type="button" class="button_gen sched-btn-sm" data-i18n-val="pre_wifi" value="Restart Wi-Fi" onclick="fillCommandPreset('service restart_wireless', 'pre_wifi_name');" />
                        <input type="button" class="button_gen sched-btn-sm" data-i18n-val="pre_ram" value="Clear RAM" onclick="fillCommandPreset('sync; echo 3 > /proc/sys/vm/drop_caches', 'pre_ram_name');" />
                        <input type="button" class="button_gen sched-btn-sm" data-i18n-val="pre_wg" value="Restart WG" onclick="fillCommandPreset('service restart_wgc', 'pre_wg_name');" />
                        <input type="button" class="button_gen sched-btn-sm" data-i18n-val="pre_ovpn" value="Restart OVPN" onclick="fillCommandPreset('service restart_vpnclient1', 'pre_ovpn_name');" />
                    </div>
                </td>
            </tr>
        </tbody>
    </table>
    <div style="margin-top: 12px; text-align: right;">
        <input type="button" class="button_gen" value="Отменить" data-i18n-val="btn_cancel" onclick="closeTaskModal();" style="margin-right:8px;" />
        <input type="button" class="button_gen" id="btn_modal_save" value="Сохранить" data-i18n-val="btn_save" onclick="saveTaskFromModal();" />
    </div>
</div>

<!-- Modal background and dialog for Read-Only Script Viewer -->
<div id="script_view_modal_bg" class="popup_bg" style="display:none; z-index:10002;" onclick="closeScriptViewModal();"></div>
<div id="script_view_modal" class="sched-modal-box sched-modal-wide" style="display:none; z-index:10003;">
    <div class="sched-thead-bar" style="margin-bottom:8px;">
        <div class="formfonttitle" style="font-size:14px; margin:0;" data-i18n="modal_view_script_title">Просмотр скрипта</div>
        <span id="script_view_path" class="sched-cron-pill" style="margin-top:0;"></span>
    </div>
    <div class="sched-modal-divider"></div>
    <div class="sched-upload-row" style="justify-content:space-between; margin-bottom:8px;">
        <span id="script_view_status_pill" class="sched-status-pill"></span>
        <span id="script_view_meta" class="sched-subtext" style="display:inline; margin-top:0;"></span>
    </div>
    <div id="script_view_error" class="sched-upload-err" style="display:none; margin-bottom:8px;"></div>
    <textarea id="script_view_textarea" rows="18" wrap="off" readonly="readonly" class="textarea_ssh_table"></textarea>
    <div style="margin-top: 12px; text-align: right;">
        <span id="script_view_copy_msg" class="sched-subtext" style="display:inline; margin-right:10px; color:#98FB98;"></span>
        <input type="button" class="button_gen" id="btn_script_view_copy" value="Копировать" data-i18n-val="btn_copy_code" onclick="copyViewedScript();" style="margin-right:8px;" />
        <input type="button" class="button_gen" value="Закрыть" data-i18n-val="btn_close" onclick="closeScriptViewModal();" />
    </div>
</div>

<iframe name="hidden_frame" id="hidden_frame" src="" width="0" height="0" frameborder="0"></iframe>

<form method="post" name="form" id="scheduler_form" action="/start_apply.htm" target="hidden_frame" onsubmit="return false;">
<input type="hidden" name="productid" id="nvram_productid" value="" />
<input type="hidden" name="current_page" value="user4.asp" />
<input type="hidden" name="next_page" value="user4.asp" />
<input type="hidden" name="modified" value="0" />
<input type="hidden" name="action_mode" value="apply" />
<input type="hidden" name="action_script" value="scheduler_apply" />
<input type="hidden" name="action_wait" value="2" />
<input type="hidden" name="flag" value="" />
<input type="hidden" name="preferred_lang" id="preferred_lang" value="" />
<input type="hidden" name="firmver" id="nvram_firmver" value="" />
<input type="hidden" name="amng_custom" id="amng_custom" value="" />

<table class="content" align="center" cellpadding="0" cellspacing="0">
    <tr>
        <td width="17">&nbsp;</td>
        <td valign="top" width="202">
            <div id="mainMenu"></div>
            <div id="subMenu"></div>
        </td>
        <td valign="top">
            <div id="tabMenu" class="submenuBlock"></div>

            <table width="98%" border="0" align="left" cellpadding="0" cellspacing="0">
                <tr>
                    <td align="left" valign="top">
                        <table width="760px" border="0" cellpadding="5" cellspacing="0" class="FormTitle" id="FormTitle">
                            <tbody>
                                <tr>
                                    <td bgcolor="#4D595D" valign="top">
                                        <div>&nbsp;</div>
                                        <div class="formfonttitle" id="ui_page_title" data-i18n="page_title">Администрирование - Планировщик</div>
                                        <div style="margin: 10px 0 10px 5px;" class="splitLine"></div>
                                        <div class="formfontdesc" id="ui_page_desc" data-i18n="page_desc">
                                            Планировщик позволяет создавать, редактировать и включать или отключать регулярные задачи роутера по расписанию прямо из веб-интерфейса — например, плановую перезагрузку, перезапуск сетевых служб и VPN или запуск пользовательских скриптов. Вы можете задавать расписание в визуальном конструкторе или формате Cron, проверять команды ручным запуском, а также видеть все активные системные и сторонние задачи роутера в одном месте.
                                        </div>

                                        <!-- Section 1: Status & General Settings -->
                                        <table width="100%" border="1" align="center" cellpadding="4" cellspacing="0" bordercolor="#6b8fa3" class="FormTable">
                                            <thead>
                                                <tr>
                                                    <td colspan="2" data-i18n="sec_main">Основные параметры и статус</td>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <tr>
                                                    <th width="35%">
                                                        <a class="hintstyle" href="javascript:void(0);" data-hint="hint_enable"><span data-i18n="lbl_enable">Включить Планировщик</span></a>
                                                    </th>
                                                    <td>
                                                        <label style="margin-right: 14px; cursor: pointer;">
                                                            <input type="radio" name="sched_enable_radio" id="sched_enable_1" class="input" value="1" checked="checked" onchange="onGlobalEnableChange();" />
                                                            <span data-i18n="opt_yes">Да</span>
                                                        </label>
                                                        <label style="cursor: pointer;">
                                                            <input type="radio" name="sched_enable_radio" id="sched_enable_0" class="input" value="0" onchange="onGlobalEnableChange();" />
                                                            <span data-i18n="opt_no">Нет</span>
                                                        </label>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <th>
                                                        <a class="hintstyle" href="javascript:void(0);" data-hint="hint_crond"><span data-i18n="lbl_crond_status">Служба crond</span></a>
                                                    </th>
                                                    <td>
                                                        <span id="ui_crond_badge" class="sched-status-pill sched-pill-ok">...</span>
                                                        <span id="ui_router_time" class="sched-subtext" style="display:inline; margin-left:10px;"></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <th>
                                                        <a class="hintstyle" href="javascript:void(0);" data-hint="hint_counters"><span data-i18n="lbl_counters">Задачи в cron (cru)</span></a>
                                                    </th>
                                                    <td>
                                                        <span id="ui_task_counters" style="color:#FFFFFF;">—</span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <th>
                                                        <a class="hintstyle" href="javascript:void(0);" data-hint="hint_version"><span data-i18n="lbl_version">Версия аддона</span></a>
                                                    </th>
                                                    <td>
                                                        <span id="ui_current_version" style="font-weight: bold; color: #FFFFFF;">v1.0.0</span>
                                                        <span id="ui_update_badge" class="sched-badge" style="display: none;"></span>
                                                        <input type="button" class="button_gen" id="btn_check_update" value="Проверить обновление" data-i18n-val="btn_check_update" onclick="checkAddonUpdate();" style="margin-left: 10px;" />
                                                        <input type="button" class="button_gen" id="btn_do_update" value="Обновить" data-i18n-val="btn_do_update" onclick="runAddonUpdate();" style="margin-left: 6px; display: none;" />
                                                        <div class="sched-subtext" id="ui_update_status_text"></div>
                                                    </td>
                                                </tr>
                                            </tbody>
                                        </table>

                                        <!-- Section 2: Managed Scheduled Tasks -->
                                        <table width="100%" border="1" align="center" cellpadding="4" cellspacing="0" class="FormTable_table" style="margin-top: 12px;">
                                            <thead>
                                                <tr>
                                                    <td colspan="6">
                                                        <div class="sched-thead-add-wrap">
                                                            <div class="sched-thead-add-left">
                                                                <span class="sched-thead-title" data-i18n="sec_task_list">Список задач</span>
                                                                <input type="button" class="add_btn sched-thead-add-btn" id="btn_open_add_task" value="" onclick="openTaskModal(-1);" title="Добавить задачу" />
                                                            </div>
                                                            <span id="ui_saving_indicator" class="sched-saving-indicator">
                                                                <img src="/images/InternetScan.gif" style="width:14px; height:14px; vertical-align:middle; margin-right:4px;" alt="" />
                                                                <span data-i18n="status_saving">Применение...</span>
                                                            </span>
                                                        </div>
                                                    </td>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <tr>
                                                    <th width="11%">
                                                        <a class="hintstyle" href="javascript:void(0);" data-hint="hint_col_enabled"><span data-i18n="col_enabled">Вкл</span></a>
                                                    </th>
                                                    <th width="20%">
                                                        <a class="hintstyle" href="javascript:void(0);" data-hint="hint_col_name"><span data-i18n="col_name">Название</span></a>
                                                    </th>
                                                    <th width="23%">
                                                        <a class="hintstyle" href="javascript:void(0);" data-hint="hint_col_schedule"><span data-i18n="col_schedule">Расписание</span></a>
                                                    </th>
                                                    <th width="22%">
                                                        <a class="hintstyle" href="javascript:void(0);" data-hint="hint_col_command"><span data-i18n="col_command">Команда</span></a>
                                                    </th>
                                                    <th width="12%">
                                                        <a class="hintstyle" href="javascript:void(0);" data-hint="hint_col_run"><span data-i18n="col_run">Запуск</span></a>
                                                    </th>
                                                    <th width="12%">
                                                        <a class="hintstyle" href="javascript:void(0);" data-hint="hint_col_actions"><span data-i18n="col_actions">Правка</span></a>
                                                    </th>
                                                </tr>
                                            </tbody>
                                        </table>
                                        <div id="managed_tasks_block">
                                            <table width="100%" cellspacing="0" cellpadding="4" align="center" class="list_table" id="managed_tasks_table">
                                                <tbody id="managed_tasks_tbody">
                                                    <tr>
                                                        <td colspan="6" style="color:#FFCC00; text-align:center;" data-i18n="tasks_empty">Пользовательские задачи не настроены.</td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                        </div>

                                        <!-- Inline Run Now Output Panel -->
                                        <div id="run_output_panel" style="margin-top: 12px; display: none;">
                                            <table width="100%" border="1" align="center" cellpadding="4" cellspacing="0" bordercolor="#6b8fa3" class="FormTable">
                                                <thead>
                                                    <tr>
                                                        <td colspan="2">
                                                            <div class="sched-thead-bar">
                                                                <div>
                                                                    <span class="sched-thead-title" data-i18n="sec_run_output">Результат ручного запуска</span>
                                                                    <span id="ui_run_status_pill" class="sched-status-pill" style="margin-left:8px;"></span>
                                                                    <span id="ui_run_meta" class="sched-subtext" style="display:inline; margin-left:8px;"></span>
                                                                </div>
                                                                <input type="button" class="button_gen sched-btn-sm" value="Очистить" data-i18n-val="btn_clear" onclick="clearRunOutput();" />
                                                            </div>
                                                        </td>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <tr>
                                                        <td colspan="2" style="padding:6px;">
                                                            <div id="ui_run_cmd_line" class="sched-subtext" style="margin-bottom:4px; font-family:Courier New, monospace; color:#FFCC00;"></div>
                                                            <textarea rows="7" wrap="off" readonly="readonly" id="run_output_textarea" class="textarea_ssh_table"></textarea>
                                                        </td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                        </div>

                                        <!-- Section 3: System & External cru Jobs (Read-Only) -->
                                        <table width="100%" border="1" align="center" cellpadding="4" cellspacing="0" class="FormTable_table" style="margin-top: 16px;">
                                            <thead>
                                                <tr>
                                                    <td colspan="3">
                                                        <div class="sched-thead-bar">
                                                            <span class="sched-thead-title" data-i18n="sec_external">Системные и сторонние задачи cru (только чтение)</span>
                                                            <input type="button" class="button_gen sched-btn-sm" id="btn_refresh_ext" value="Обновить" data-i18n-val="btn_refresh" onclick="refreshAllFromRouter();" />
                                                        </div>
                                                    </td>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <tr>
                                                    <th width="22%">
                                                        <a class="hintstyle" href="javascript:void(0);" data-hint="hint_ext_id"><span data-i18n="col_ext_id">ID в cru</span></a>
                                                    </th>
                                                    <th width="28%">
                                                        <a class="hintstyle" href="javascript:void(0);" data-hint="hint_ext_schedule"><span data-i18n="col_schedule">Расписание</span></a>
                                                    </th>
                                                    <th width="50%">
                                                        <a class="hintstyle" href="javascript:void(0);" data-hint="hint_ext_command"><span data-i18n="col_command">Команда</span></a>
                                                    </th>
                                                </tr>
                                            </tbody>
                                        </table>
                                        <div id="external_jobs_block">
                                            <table width="100%" cellspacing="0" cellpadding="4" align="center" class="list_table" id="external_jobs_table">
                                                <tbody id="external_jobs_tbody">
                                                    <tr>
                                                        <td colspan="3" style="color:#FFCC00; text-align:center;" data-i18n="ext_empty">Сторонних cron-задач не обнаружено.</td>
                                                    </tr>
                                                </tbody>
                                            </table>
                                        </div>

                                        <!-- Syslog crond & Script Events Panel -->
                                        <table width="100%" border="1" align="center" cellpadding="4" cellspacing="0" bordercolor="#6b8fa3" class="FormTable" style="margin-top: 14px;">
                                            <thead>
                                                <tr>
                                                    <td colspan="2">
                                                        <div class="sched-thead-bar">
                                                            <span class="sched-thead-title" data-i18n="sec_syslog">Журнал событий crond и скриптов (syslog)</span>
                                                            <input type="button" class="button_gen sched-btn-sm" id="btn_refresh_syslog" value="Обновить" data-i18n-val="btn_refresh" onclick="refreshAllFromRouter();" />
                                                        </div>
                                                    </td>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <tr>
                                                    <th width="25%">
                                                        <a class="hintstyle" href="javascript:void(0);" data-hint="hint_syslog_filter"><span data-i18n="lbl_syslog_filter">Фильтр журнала</span></a>
                                                    </th>
                                                    <td>
                                                        <input type="text" id="syslog_filter_input" class="input_25_table" placeholder="awg, scheduler, crond..." data-i18n-ph="ph_syslog_filter" oninput="renderSyslogOutput();" autocorrect="off" autocapitalize="off" />
                                                        <span id="ui_crond_quiet_note" class="sched-subtext" style="display:block; color:#FFCC00; margin-top:4px;"></span>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <td colspan="2" style="padding:6px;">
                                                        <textarea rows="16" wrap="off" readonly="readonly" id="syslog_textarea" class="textarea_ssh_table"></textarea>
                                                    </td>
                                                </tr>
                                            </tbody>
                                        </table>

                                        <!-- Section 4: Backup / Restore / Factory Default -->
                                        <table width="100%" border="1" align="center" cellpadding="4" cellspacing="0" bordercolor="#6b8fa3" class="FormTable" style="margin-top: 14px;">
                                            <thead>
                                                <tr>
                                                    <td colspan="2" data-i18n="sec_backup">Управление настройками аддона</td>
                                                </tr>
                                            </thead>
                                            <tbody>
                                                <tr>
                                                    <th width="35%" align="right">
                                                        <a class="hintstyle" href="javascript:void(0);" data-hint="hint_reset"><span data-i18n="lbl_factory_reset">Заводские настройки</span></a>
                                                    </th>
                                                    <td>
                                                        <input class="button_gen" onclick="confirmSurgicalReset();" type="button" value="Восстановить" id="btn_reset_settings" data-i18n-val="btn_factory_restore" />
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <th align="right">
                                                        <a class="hintstyle" href="javascript:void(0);" data-hint="hint_export"><span data-i18n="lbl_save_settings">Сохранение настроек</span></a>
                                                    </th>
                                                    <td>
                                                        <input class="button_gen" onclick="exportBackupJson();" type="button" value="Сохранение настроек" id="btn_export_backup" data-i18n-val="btn_save_settings" />
                                                        <label style="margin-left:10px; cursor:pointer; vertical-align:middle;">
                                                            <input type="checkbox" id="chk_export_include_scripts" checked="checked" class="input" style="vertical-align:middle;" />
                                                            <span data-i18n="lbl_export_include_scripts">Включить пользовательские скрипты (.sh)</span>
                                                        </label>
                                                        <div id="ui_backup_export_status" class="sched-subtext" style="display:none; margin-top:4px;"></div>
                                                    </td>
                                                </tr>
                                                <tr>
                                                    <th align="right">
                                                        <a class="hintstyle" href="javascript:void(0);" data-hint="hint_import"><span data-i18n="lbl_restore_settings">Восстановление настроек</span></a>
                                                    </th>
                                                    <td>
                                                        <input class="button_gen" onclick="uploadRestoreFile();" type="button" value="Загрузить" id="btn_import_backup" data-i18n-val="btn_upload_restore" />
                                                        <input type="file" name="file" class="input" style="color:#FFCC00;" id="backup_restore_file" accept=".json,application/json" />
                                                        <div id="ui_backup_import_status" class="sched-subtext" style="display:none; margin-top:4px;"></div>
                                                    </td>
                                                </tr>
                                            </tbody>
                                        </table>

                                        <!-- Footer Copyright & GitHub project link -->
                                        <div style="text-align:center; margin: 18px 0 10px 0; font-size: 11px; color: #93A9B5;">
                                            <span>&#169; 2026 normannskald. Released under the </span>
                                            <a href="https://github.com/normannskald/asuswrt-merlin-scheduler/blob/main/LICENSE" target="_blank" style="color: #FFCC00; text-decoration: underline;">MIT License</a>
                                            <span>. GitHub: </span>
                                            <a href="https://github.com/normannskald/asuswrt-merlin-scheduler" target="_blank" style="color: #FFCC00; text-decoration: underline;">asuswrt-merlin-scheduler</a>
                                        </div>

                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </td>
                </tr>
            </table>
        </td>
        <td width="10" align="center" valign="top">&nbsp;</td>
    </tr>
</table>
</form>

<div id="footer"></div>

<script type="text/javascript">
/* <![CDATA[ */

/* ============================================================================
 * 1. Localization Dictionaries (Symmetric RU / EN)
 * ============================================================================ */
var SCHEDULER_LANG = {
    ru: {
        page_title: "Администрирование - Планировщик",
        page_desc: "Планировщик позволяет создавать, редактировать и включать или отключать регулярные задачи роутера по расписанию прямо из веб-интерфейса — например, плановую перезагрузку, перезапуск сетевых служб и VPN или запуск пользовательских скриптов. Вы можете задавать расписание в визуальном конструкторе или формате Cron, проверять команды ручным запуском, а также видеть все активные системные и сторонние задачи роутера в одном месте.",
        sec_main: "Основные параметры и статус",
        lbl_enable: "Включить Планировщик",
        opt_yes: "Да",
        opt_no: "Нет",
        lbl_crond_status: "Служба crond",
        lbl_counters: "Задачи в cron (cru)",
        lbl_version: "Версия аддона",
        btn_check_update: "Проверить обновление",
        btn_do_update: "Обновить",
        update_checking: "Проверка обновлений на GitHub...",
        update_available_fmt: "Доступна новая версия: v",
        update_up_to_date: "Установлена актуальная версия",
        update_check_failed: "Не удалось проверить обновления (репозиторий недоступен или нет соединения с GitHub)",
        update_in_progress: "Выполняется обновление...",
        confirm_update: "Обновить аддон Планировщик до новой версии с GitHub? Ваши задачи и настройки будут сохранены.",
        crond_running_fmt: "Активна (PID: {pid})",
        crond_stopped: "Остановлена",
        router_time_fmt: "Время роутера: {time}",
        counters_fmt: "Ваших задач: {m_active} активных из {m_total} | Сторонних задач: {ext}",
        status_saving: "Применение...",

        col_enabled: "Вкл",
        col_name: "Название",
        col_schedule: "Расписание",
        col_command: "Команда",
        col_run: "Запуск",
        col_actions: "Правка",
        btn_run_now: "Запуск",
        tasks_empty: "Пользовательские задачи не настроены.",
        sec_task_list: "Список задач",
        btn_add_task: "Добавить задачу",
        btn_save: "Сохранить",
        btn_cancel: "Отменить",
        btn_clear: "Очистить",
        btn_refresh: "Обновить",

        modal_add_title: "Добавление задачи",
        modal_edit_title: "Редактирование задачи",
        lbl_modal_name: "Название задачи",
        ph_task_name: "Например: Ночной рестарт VPN",
        lbl_modal_enabled: "Состояние задачи",
        lbl_task_active_chk: "Задача активна (добавлять в cru)",
        lbl_sched_mode: "Режим расписания",
        opt_mode_visual: "Визуальный конструктор",
        opt_mode_raw: "Ручной ввод Cron (5 полей)",
        lbl_freq: "Периодичность",
        freq_daily: "Ежедневно",
        freq_weekly: "По дням недели",
        freq_every_n_days: "Каждые N дней",
        freq_monthly: "Ежемесячно (число месяца)",
        freq_every_n_hours: "Каждые N часов",
        freq_every_n_minutes: "Каждые N минут",
        lbl_weekdays: "Дни недели",
        wd_mon: "Пн",
        wd_tue: "Вт",
        wd_wed: "Ср",
        wd_thu: "Чт",
        wd_fri: "Пт",
        wd_sat: "Сб",
        wd_sun: "Вс",
        lbl_interval: "Интервал (N)",
        lbl_dom: "День месяца",
        lbl_time: "Время запуска",
        lbl_minute_only: "Минута часа",
        lbl_raw_cron: "Выражение Cron",
        cron_f_min: "Мин (0-59)",
        cron_f_hour: "Час (0-23)",
        cron_f_dom: "День (1-31)",
        cron_f_mon: "Мес (1-12)",
        cron_f_dow: "Д.нед (0-7)",
        lbl_quick_sched: "Шаблоны:",
        qsched_hourly: "Каждый час",
        qsched_5min: "Каждые 5 мин",
        qsched_sun: "Вс 03:00",
        lbl_sched_preview: "Расшифровка и прогноз",
        lbl_cron_expr: "Cron:",
        lbl_jffs_scripts: "Скрипты /jffs/scripts/",
        opt_select_script: "-- Выбрать найденный скрипт (опционально) --",
        lbl_command: "Команда / путь к скрипту",
        ph_command: "/jffs/scripts/my-script.sh",
        lbl_cmd_presets: "Пресеты:",
        pre_reboot: "Reboot",
        pre_reboot_name: "Плановая перезагрузка роутера",
        pre_wan: "Restart WAN",
        pre_wan_name: "Переподключение WAN",
        pre_dns: "Restart DNS",
        pre_dns_name: "Перезапуск dnsmasq",
        pre_wifi: "Restart Wi-Fi",
        pre_wifi_name: "Перезапуск Wi-Fi",
        pre_ram: "Clear RAM",
        pre_ram_name: "Очистка кэша памяти (RAM)",
        pre_wg: "Restart WG",
        pre_wg_name: "Перезапуск WireGuard клиента",
        pre_ovpn: "Restart OVPN",
        pre_ovpn_name: "Перезапуск OpenVPN клиента 1",

        unit_days: "дн.",
        unit_hours: "ч.",
        unit_minutes: "мин.",
        minute_of_hour_fmt: "минута каждого выбранного часа",
        desc_every_min: "Каждую минуту",
        desc_every_n_min: "Каждые {n} мин.",
        desc_hourly: "Каждый час в :{m}",
        desc_every_n_hours: "Каждые {n} ч. в :{m}",
        desc_daily: "Ежедневно в {h}:{m}",
        desc_every_n_days: "Каждые {n} дн. в {h}:{m}",
        desc_monthly: "Ежемесячно {d}-го числа в {h}:{m}",
        desc_weekly: "По дням ({days}) в {h}:{m}",
        desc_custom: "Пользовательское cron-выражение: {expr}",
        desc_invalid: "Некорректное выражение cron",
        next_runs_lbl: "Ближайшие запуски: ",
        next_runs_none: "Нет запланированных запусков в ближайший год",

        sec_run_output: "Результат ручного запуска",
        run_status_running: "Выполняется...",
        run_status_ok: "УСПЕХ (rc=0)",
        run_status_err: "ОШИБКА (rc={rc})",
        run_status_timeout: "ТАЙМАУТ (>30с)",
        run_empty_out: "(команда завершилась без вывода в stdout/stderr)",
        confirm_dangerous_run: "Внимание! Выбранная команда может перезагрузить роутер или удалить данные:\n\n{cmd}\n\nВыполнить её прямо сейчас?",
        confirm_delete_task: "Удалить задачу «{name}»?",

        sec_external: "Системные и сторонние задачи cru (только чтение)",
        col_ext_id: "ID в cru",
        ext_empty: "Сторонних cron-задач не обнаружено.",

        sec_syslog: "Журнал событий crond и скриптов (syslog)",
        lbl_syslog_filter: "Фильтр журнала",
        ph_syslog_filter: "awg, scheduler, crond...",
        syslog_empty: "Подходящих записей в системном журнале пока нет.",
        crond_quiet_note: "Примечание: системный crond запущен с флагом тихого режима (-l 9), поэтому в syslog попадают только сообщения самих скриптов (через logger) и события планировщика.",

        sec_backup: "Управление настройками аддона",
        lbl_factory_reset: "Заводские настройки",
        btn_factory_restore: "Восстановить",
        lbl_save_settings: "Сохранение настроек",
        btn_save_settings: "Сохранение настроек",
        lbl_restore_settings: "Восстановление настроек",
        btn_upload_restore: "Загрузить",
        confirm_reset: "Вы уверены, что хотите сбросить все задачи и настройки аддона Планировщик? Сторонние задачи cron (например, AmneziaWG) и настройки роутера не пострадают.",
        err_empty_cmd: "Пожалуйста, введите команду или выберите скрипт.",
        err_invalid_cron: "Некорректное выражение cron (требуется 5 валидных полей без спецсимволов shell).",
        err_select_wd: "Выберите хотя бы один день недели.",
        err_select_file: "Выберите JSON-файл резервной копии.",
        import_invalid_json: "Ошибка: выбранный файл не является корректной резервной копией Планировщика.",
        import_success: "Задачи и настройки загружены из файла и сразу применены к расписанию.",
        act_run_title: "Запустить сейчас",
        act_edit_title: "Редактировать",
        act_del_title: "Удалить",
        status_synced: "Активна в cru",
        status_unsynced: "Отключена",

        // Hints (click on field labels; hover on task enable/disable toggle)
        hint_enable: "Главный переключатель Планировщика. Изменение применяется мгновенно: при выборе «Нет» все задачи, созданные этим аддоном, временно удаляются из активного расписания без потери их настроек и не затрагивая сторонние задачи.",
        hint_crond: "Статус системного демона crond, который запускает задачи по расписанию каждую минуту, а также текущее системное время роутера, по которому срабатывают задачи.",
        hint_counters: "Количество активных задач этого аддона в расписании роутера (cru) и число сторонних задач (например, других аддонов и сервисов).",
        hint_version: "Текущая установленная версия аддона. Нажмите «Проверить обновление», чтобы свериться с репозиторием GitHub и при наличии новой версии установить её с сохранением ваших задач.",
        hint_col_enabled: "Мгновенное включение или отключение задачи в расписании (значок состояния) и изменение порядка задач перетаскиванием за значок ⋮⋮.",
        hint_col_name: "Понятное название задачи для удобства. Зелёная точка означает, что задача сейчас активна в расписании cru.",
        hint_col_schedule: "Человекочитаемое расписание и точное 5-польное выражение cron.",
        hint_col_command: "Точная команда shell или путь к скрипту, которые будут выполнены по расписанию.",
        hint_col_run: "Немедленный ручной запуск команды с выводом результата, кода возврата и длительности в консоль под таблицей (таймаут 30 с).",
        hint_col_actions: "Редактирование параметров задачи (иконка карандаша) и удаление задачи (иконка корзины). Все изменения сохраняются и применяются сразу.",
        hint_row_toggle: "Нажмите, чтобы сразу включить или отключить эту задачу в активном расписании.",
        hint_modal_name: "Произвольное название задачи (до 64 символов) для отображения в таблице.",
        hint_modal_enabled: "Если флажок снят, задача сохранится в списке, но не будет выполняться по расписанию до повторного включения.",
        hint_modal_sched_mode: "Переключение между простым визуальным конструктором и прямым вводом 5 полей cron.",
        hint_modal_freq: "Выберите, как часто должна запускаться задача (ежедневно, по дням недели, каждые N дней/часов/минут или ежемесячно).",
        hint_modal_weekdays: "Отметьте один или несколько дней недели для запуска задачи.",
        hint_modal_interval: "Шаг повторения N (например, каждые 2 дня, каждые 4 часа или каждые 15 минут).",
        hint_modal_dom: "Число месяца (1–31), в которое будет выполняться задача.",
        hint_modal_time: "Часы и минуты запуска задачи по системному времени роутера.",
        hint_modal_raw_cron: "Классический формат cron из 5 полей: Минута (0-59), Час (0-23), День месяца (1-31), Месяц (1-12), День недели (0-7, где 0 и 7 — Вс). Ниже доступны быстрые кнопки-шаблоны.",
        hint_modal_preview: "Автоматическая проверка итоговой строки cron, человекочитаемая расшифровка и прогноз 3 ближайших запусков.",
        hint_modal_scripts: "Список пользовательских скриптов, автоматически найденных в каталоге /jffs/scripts/ (системные хуки прошивки скрыты).",
        hint_modal_command: "Однострочная команда shell или абсолютный путь к скрипту. Кнопки пресетов ниже позволяют быстро подставить типовые команды (перезагрузка, WAN, DNS, Wi-Fi, очистка ОЗУ, WireGuard, OpenVPN).",
        hint_ext_id: "Уникальный идентификатор задачи #id#, заданный сторонним аддоном или прошивкой (только для просмотра).",
        hint_ext_schedule: "Расписание запуска сторонней задачи и его автоматическая расшифровка.",
        hint_ext_command: "Команда, выполняемая сторонней задачей в расписании cru.",
        hint_syslog_filter: "Фильтр по подстроке (без учёта регистра) для поиска записей crond, планировщика и скриптов в системном журнале /tmp/syslog.log. Кнопка «Обновить» заново считывает журнал и список задач cru.",
        hint_reset: "Удалить все задачи Планировщика и отключить аддон, не затрагивая сторонние задачи и настройки роутера.",
        hint_export: "Скачать резервную копию всех ваших задач и настроек в локальный JSON-файл. Если отмечен флажок «Включить пользовательские скрипты (.sh)», в файл также сохраняется код .sh-скриптов из /jffs/scripts/, используемых в задачах Планировщика.",
        hint_import: "Выберите ранее сохранённый JSON-файл и нажмите «Загрузить», чтобы восстановить задачи и настройки. Если резервная копия содержит пользовательские скрипты, Планировщик предложит восстановить их в /jffs/scripts/ (с проверкой sh -n и подтверждением перезаписи существующих файлов).",
        lbl_export_include_scripts: "Включить пользовательские скрипты (.sh)",
        backup_export_reading: "Чтение скриптов для резервной копии ({cur}/{total}): {name}...",
        backup_export_done: "Резервная копия сохранена: задач {tasks}, скриптов {scripts}.",
        backup_export_skipped_alert: "Резервная копия сохранена (скриптов включено: {included}).\n\nПропущены скрипты:\n- {skipped}",
        backup_err_non_sh: "поддерживаются только файлы с расширением .sh",
        backup_err_invalid_entry: "некорректная запись скрипта в файле бэкапа",
        backup_err_duplicate: "дублирующееся имя скрипта",
        backup_import_checking: "Проверка существующих скриптов в /jffs/scripts/...",
        backup_import_writing: "Восстановление скрипта ({cur}/{total}): {name}...",
        confirm_import_scripts: "Резервная копия содержит пользовательские скрипты ({count}):\n{list}\n\nВосстановить их в /jffs/scripts/?\n(Нажмите «Отмена», чтобы восстановить только настройки и список задач.)",
        confirm_import_overwrite: "На роутере уже существуют следующие файлы скриптов ({count}):\n{list}\n\nПерезаписать существующие файлы из резервной копии?\n(Нажмите «Отмена», чтобы пропустить существующие и записать только отсутствующие.)",
        import_report_header: "Задачи и настройки загружены и применены к расписанию.",
        import_report_restored: "Восстановлены скрипты ({count}):\n- {list}",
        import_report_skipped_existing: "Пропущены существующие скрипты ({count}):\n- {list}",
        import_report_failed: "Не удалось восстановить ({count}):\n- {list}",
        import_status_summary: "Применено: задач {tasks}, восстановлено скриптов {restored}, пропущено {skipped}.",

        lbl_upload_script: "Загрузить скрипт (.sh)",
        btn_choose_sh: "Выбрать .sh файл...",
        upload_defer_note: "≤ 16 КБ; запишется в /jffs/scripts/ при сохранении",
        btn_show_code: "Показать код",
        btn_hide_code: "Скрыть код",
        btn_remove_file: "Убрать файл",
        btn_view_script: "Код",
        btn_copy_code: "Копировать",
        btn_close: "Закрыть",
        modal_view_script_title: "Просмотр скрипта",
        upload_checking_router: "Проверка sh -n в /tmp...",
        upload_valid_ok: "Синтаксис проверен (sh -n: OK)",
        upload_valid_err: "Ошибка проверки скрипта",
        upload_saving_script: "Сохранение скрипта...",
        upload_warn_crlf: "Обнаружены переносы строк Windows (CRLF) — при сохранении будут автоматически преобразованы в Unix (LF).",
        upload_warn_bash: "Обнаружен заголовок #!/bin/bash: на роутерах Asuswrt-Merlin по умолчанию используется BusyBox ash (/bin/sh). Убедитесь, что скрипт не использует bash-специфичный синтаксис.",
        upload_warn_no_shebang: "В первой строке отсутствует заголовок #!/bin/sh — рекомендуется добавить его для корректного запуска через crond.",
        upload_warn_exists: "Файл /jffs/scripts/{name} уже существует на роутере. Переименуйте файл или подтвердите перезапись при сохранении.",
        upload_err_ext: "Поддерживаются только файлы сценариев с расширением .sh.",
        upload_err_empty: "Выбранный файл пуст.",
        upload_err_too_large: "Размер файла ({size}) превышает лимит {max}.",
        upload_err_binary: "Обнаружен бинарный файл или недопустимые управляющие байты. Загрузите текстовый shell-скрипт.",
        upload_err_encoding: "Файл не является корректным текстом UTF-8.",
        upload_err_invalid_name: "Недопустимое имя файла. Используйте латинские буквы, цифры, точки, дефисы или подчёркивания с расширением .sh (без путей и ..).",
        upload_err_reserved: "Имя «{name}» зарезервировано системным хуком прошивки Asuswrt-Merlin и запрещено к перезаписи.",
        upload_err_router_timeout: "Не удалось получить ответ от роутера при проверке скрипта (таймаут).",
        upload_err_wait_check: "Дождитесь завершения проверки синтаксиса скрипта на роутере.",
        confirm_script_overwrite: "Файл {path} уже существует на роутере.\n\nПерезаписать его новым загруженным скриптом?",
        confirm_delete_script_file: "Скрипт {path} больше не используется ни в одной задаче.\n\nУдалить также сам файл скрипта с роутера?",
        script_view_loading: "Загрузка содержимого скрипта с роутера...",
        script_view_truncated: "Файл слишком большой — показаны первые 32 КБ.",
        script_view_exec: "Исполняемый (chmod +x)",
        script_view_nonexec: "Нет прав +x (неисполняемый)",
        script_view_copied: "Скопировано в буфер обмена",
        script_view_copy_fail: "Не удалось скопировать автоматически — выделите текст вручную",
        script_view_err_timeout: "Таймаут загрузки содержимого скрипта с роутера.",
        script_view_lines_fmt: "{lines} строк | {size}",
        hint_modal_upload: "Позволяет выбрать локальный .sh-файл с вашего компьютера. После выбора файл сразу проверяется в браузере и на роутере (sh -n в /tmp без записи на флеш JFFS). Фактическая запись в /jffs/scripts/ (с chmod 755 и LF) происходит только после нажатия «Сохранить»."
    },
    en: {
        page_title: "Administration - Scheduler",
        page_desc: "Scheduler lets you create, edit, enable, or disable recurring router tasks directly from the Web UI — such as scheduled reboots, restarting network or VPN services, and running custom scripts. Configure schedules with the visual builder or standard Cron syntax, test commands on demand, and view all active system and third-party scheduled jobs in one place.",
        sec_main: "General Settings & Status",
        lbl_enable: "Enable Scheduler",
        opt_yes: "Yes",
        opt_no: "No",
        lbl_crond_status: "crond Service",
        lbl_counters: "Cron Jobs (cru)",
        lbl_version: "Addon Version",
        btn_check_update: "Check Update",
        btn_do_update: "Update",
        update_checking: "Checking GitHub for updates...",
        update_available_fmt: "New version available: v",
        update_up_to_date: "Up to date",
        update_check_failed: "Failed to check for updates (repository unavailable or GitHub unreachable)",
        update_in_progress: "Updating addon...",
        confirm_update: "Update Scheduler addon to the latest release from GitHub? Your tasks and settings will be preserved.",
        crond_running_fmt: "Running (PID: {pid})",
        crond_stopped: "Stopped",
        router_time_fmt: "Router time: {time}",
        counters_fmt: "Managed: {m_active} active of {m_total} | External: {ext}",
        status_saving: "Saving...",

        col_enabled: "On",
        col_name: "Name",
        col_schedule: "Schedule",
        col_command: "Command",
        col_run: "Run",
        col_actions: "Edit",
        btn_run_now: "Run",
        tasks_empty: "No scheduled tasks configured.",
        sec_task_list: "Task List",
        btn_add_task: "Add Task",
        btn_save: "Save",
        btn_cancel: "Cancel",
        btn_clear: "Clear",
        btn_refresh: "Refresh",

        modal_add_title: "Add Scheduled Task",
        modal_edit_title: "Edit Scheduled Task",
        lbl_modal_name: "Task Name",
        ph_task_name: "e.g., Nightly VPN Restart",
        lbl_modal_enabled: "Task State",
        lbl_task_active_chk: "Task enabled (register in cru)",
        lbl_sched_mode: "Schedule Mode",
        opt_mode_visual: "Visual Builder",
        opt_mode_raw: "Raw Cron (5 fields)",
        lbl_freq: "Frequency",
        freq_daily: "Daily",
        freq_weekly: "Weekly (days of week)",
        freq_every_n_days: "Every N days",
        freq_monthly: "Monthly (day of month)",
        freq_every_n_hours: "Every N hours",
        freq_every_n_minutes: "Every N minutes",
        lbl_weekdays: "Days of Week",
        wd_mon: "Mon",
        wd_tue: "Tue",
        wd_wed: "Wed",
        wd_thu: "Thu",
        wd_fri: "Fri",
        wd_sat: "Sat",
        wd_sun: "Sun",
        lbl_interval: "Interval (N)",
        lbl_dom: "Day of Month",
        lbl_time: "Run Time",
        lbl_minute_only: "Minute of Hour",
        lbl_raw_cron: "Cron Expression",
        cron_f_min: "Min (0-59)",
        cron_f_hour: "Hour (0-23)",
        cron_f_dom: "Day (1-31)",
        cron_f_mon: "Mon (1-12)",
        cron_f_dow: "DoW (0-7)",
        lbl_quick_sched: "Quick:",
        qsched_hourly: "Hourly",
        qsched_5min: "Every 5 min",
        qsched_sun: "Sun 03:00",
        lbl_sched_preview: "Preview & Next Runs",
        lbl_cron_expr: "Cron:",
        lbl_jffs_scripts: "/jffs/scripts/ List",
        opt_select_script: "-- Select discovered script (optional) --",
        lbl_command: "Command / Script Path",
        ph_command: "/jffs/scripts/my-script.sh",
        lbl_cmd_presets: "Presets:",
        pre_reboot: "Reboot",
        pre_reboot_name: "Scheduled Router Reboot",
        pre_wan: "Restart WAN",
        pre_wan_name: "Reconnect WAN",
        pre_dns: "Restart DNS",
        pre_dns_name: "Restart dnsmasq",
        pre_wifi: "Restart Wi-Fi",
        pre_wifi_name: "Restart Wireless",
        pre_ram: "Clear RAM",
        pre_ram_name: "Drop RAM Page Caches",
        pre_wg: "Restart WG",
        pre_wg_name: "Restart WireGuard Client",
        pre_ovpn: "Restart OVPN",
        pre_ovpn_name: "Restart OpenVPN Client 1",

        unit_days: "day(s)",
        unit_hours: "hour(s)",
        unit_minutes: "min",
        minute_of_hour_fmt: "minute of each matching hour",
        desc_every_min: "Every minute",
        desc_every_n_min: "Every {n} min",
        desc_hourly: "Every hour at :{m}",
        desc_every_n_hours: "Every {n} hour(s) at :{m}",
        desc_daily: "Daily at {h}:{m}",
        desc_every_n_days: "Every {n} day(s) at {h}:{m}",
        desc_monthly: "Monthly on day {d} at {h}:{m}",
        desc_weekly: "Weekly ({days}) at {h}:{m}",
        desc_custom: "Custom cron expression: {expr}",
        desc_invalid: "Invalid cron expression",
        next_runs_lbl: "Next runs: ",
        next_runs_none: "No upcoming runs within the next year",

        sec_run_output: "Manual Run Output",
        run_status_running: "Running...",
        run_status_ok: "OK (rc=0)",
        run_status_err: "ERROR (rc={rc})",
        run_status_timeout: "TIMEOUT (>30s)",
        run_empty_out: "(command completed with no stdout/stderr output)",
        confirm_dangerous_run: "Warning! This command may reboot the router or modify critical state:\n\n{cmd}\n\nExecute it right now?",
        confirm_delete_task: "Delete task \"{name}\"?",

        sec_external: "System & Third-Party cru Jobs (Read-Only)",
        col_ext_id: "cru ID",
        ext_empty: "No external cron jobs detected.",

        sec_syslog: "crond & Script Syslog Events",
        lbl_syslog_filter: "Log Filter",
        ph_syslog_filter: "awg, scheduler, crond...",
        syslog_empty: "No matching entries found in syslog yet.",
        crond_quiet_note: "Note: crond is running in quiet mode (-l 9), so syslog shows messages logged by scripts (via logger) and scheduler events rather than every minute tick.",

        sec_backup: "Addon Settings Management",
        lbl_factory_reset: "Factory default",
        btn_factory_restore: "Restore",
        lbl_save_settings: "Save setting",
        btn_save_settings: "Save setting",
        lbl_restore_settings: "Restore setting",
        btn_upload_restore: "Upload",
        confirm_reset: "Are you sure you want to reset all Scheduler tasks and settings? Third-party cron jobs (e.g., AmneziaWG) and router settings remain untouched.",
        err_empty_cmd: "Please enter a shell command or select a script.",
        err_invalid_cron: "Invalid cron expression (5 valid fields required, no shell metacharacters).",
        err_select_wd: "Please select at least one day of the week.",
        err_select_file: "Please select a JSON backup file.",
        import_invalid_json: "Error: The selected file is not a valid Scheduler backup.",
        import_success: "Backup loaded and applied immediately to the active schedule.",
        act_run_title: "Run Now",
        act_edit_title: "Edit",
        act_del_title: "Delete",
        status_synced: "Active in cru",
        status_unsynced: "Disabled",

        // Hints (click on field labels; hover on task enable/disable toggle)
        hint_enable: "Master switch for Scheduler. Changes apply immediately: selecting \"No\" temporarily removes tasks managed by this addon from the active schedule while keeping your task list saved and leaving third-party jobs untouched.",
        hint_crond: "Status of the system crond daemon that executes scheduled tasks every minute, along with the current router system time.",
        hint_counters: "Count of active Scheduler tasks vs external/third-party cron jobs currently registered in cru.",
        hint_version: "Installed Scheduler addon version. Click \"Check Update\" to query GitHub and, if a newer release is available, install it while preserving your tasks.",
        hint_col_enabled: "Immediately enable or disable a task in the active schedule (status icon) and reorder tasks by dragging the ⋮⋮ handle.",
        hint_col_name: "Friendly task label. A green dot indicates the task is currently active in cru.",
        hint_col_schedule: "Human-readable schedule summary and the exact 5-field cron expression.",
        hint_col_command: "Exact shell command or script path executed on schedule.",
        hint_col_run: "Run the task command immediately and show its output, exit code, and duration in the console below (30s timeout).",
        hint_col_actions: "Edit task settings (pencil icon) or delete task (trash icon). Changes are saved and applied immediately.",
        hint_row_toggle: "Click to immediately enable or disable this task in the active schedule.",
        hint_modal_name: "Descriptive task name (up to 64 characters) shown in the table.",
        hint_modal_enabled: "When unchecked, the task remains saved in the list but will not run on schedule until re-enabled.",
        hint_modal_sched_mode: "Switch between the guided Visual Builder and raw 5-field Cron entry.",
        hint_modal_freq: "Choose how frequently this task should run (daily, weekly, every N days/hours/minutes, or monthly).",
        hint_modal_weekdays: "Select one or more weekdays for task execution.",
        hint_modal_interval: "Repeat interval N (e.g., every 2 days, every 4 hours, or every 15 minutes).",
        hint_modal_dom: "Day of the month (1–31) when the task should run.",
        hint_modal_time: "Hour and minute of execution in the router's local time.",
        hint_modal_raw_cron: "Standard 5-field cron format: Minute (0-59), Hour (0-23), Day of Month (1-31), Month (1-12), Day of Week (0-7, where 0 and 7 = Sun). Quick schedule templates are available below.",
        hint_modal_preview: "Live verification of the resulting cron string, plain-language explanation, and next 3 run times.",
        hint_modal_scripts: "Custom scripts automatically discovered inside /jffs/scripts/ (firmware hook scripts are filtered out).",
        hint_modal_command: "Single-line shell command or absolute script path. Use the preset buttons below to quickly fill common router actions (reboot, WAN, DNS, Wi-Fi, RAM cache drop, WireGuard, OpenVPN).",
        hint_ext_id: "Unique #id# tag assigned in cru by firmware or third-party addons (read-only).",
        hint_ext_schedule: "Cron schedule of the external job and its human-readable translation.",
        hint_ext_command: "Command executed by the external cru job.",
        hint_syslog_filter: "Case-insensitive substring filter for crond, scheduler, and script entries in /tmp/syslog.log. Click \"Refresh\" to reload syslog and cru jobs.",
        hint_reset: "Remove all Scheduler tasks and disable the addon while keeping third-party cron jobs and router settings intact.",
        hint_export: "Download a local JSON backup of all Scheduler tasks and settings. When \"Include custom scripts (.sh)\" is checked, custom .sh scripts from /jffs/scripts/ referenced by your tasks are also bundled into the backup.",
        hint_import: "Choose a previously saved JSON backup file and click \"Upload\" to restore tasks and settings. If the backup includes custom scripts, Scheduler will offer to restore them to /jffs/scripts/ (with sh -n validation and overwrite confirmation).",
        lbl_export_include_scripts: "Include custom scripts (.sh)",
        backup_export_reading: "Reading scripts for backup ({cur}/{total}): {name}...",
        backup_export_done: "Backup saved: {tasks} task(s), {scripts} script(s).",
        backup_export_skipped_alert: "Backup saved ({included} script(s) included).\n\nSkipped scripts:\n- {skipped}",
        backup_err_non_sh: "only .sh files are supported",
        backup_err_invalid_entry: "invalid script entry in backup file",
        backup_err_duplicate: "duplicate script name",
        backup_import_checking: "Checking existing scripts in /jffs/scripts/...",
        backup_import_writing: "Restoring script ({cur}/{total}): {name}...",
        confirm_import_scripts: "The backup contains custom scripts ({count}):\n{list}\n\nRestore them to /jffs/scripts/?\n(Click Cancel to restore only settings and the task list.)",
        confirm_import_overwrite: "The following script files already exist on the router ({count}):\n{list}\n\nOverwrite existing files from the backup?\n(Click Cancel to skip existing files and write only missing ones.)",
        import_report_header: "Backup loaded and applied immediately to the active schedule.",
        import_report_restored: "Restored scripts ({count}):\n- {list}",
        import_report_skipped_existing: "Skipped existing scripts ({count}):\n- {list}",
        import_report_failed: "Failed / skipped scripts ({count}):\n- {list}",
        import_status_summary: "Applied: {tasks} task(s), {restored} script(s) restored, {skipped} skipped.",

        lbl_upload_script: "Upload Script (.sh)",
        btn_choose_sh: "Choose .sh file...",
        upload_defer_note: "≤ 16 KB; written to /jffs/scripts/ on Save",
        btn_show_code: "Show code",
        btn_hide_code: "Hide code",
        btn_remove_file: "Remove file",
        btn_view_script: "Code",
        btn_copy_code: "Copy",
        btn_close: "Close",
        modal_view_script_title: "Script Viewer",
        upload_checking_router: "Checking sh -n in /tmp...",
        upload_valid_ok: "Syntax OK (sh -n passed)",
        upload_valid_err: "Script validation error",
        upload_saving_script: "Saving script...",
        upload_warn_crlf: "Windows line endings (CRLF) detected — they will be converted to Unix (LF) on Save.",
        upload_warn_bash: "#!/bin/bash detected: Asuswrt-Merlin uses BusyBox ash (/bin/sh) by default. Make sure no bash-only syntax is used.",
        upload_warn_no_shebang: "Missing #!/bin/sh on the first line — recommended for reliable execution under crond.",
        upload_warn_exists: "File /jffs/scripts/{name} already exists on the router. Rename it or confirm overwrite when saving.",
        upload_err_ext: "Only .sh shell script files are supported.",
        upload_err_empty: "Selected file is empty.",
        upload_err_too_large: "File size ({size}) exceeds the {max} limit.",
        upload_err_binary: "Binary file or invalid control bytes detected. Please upload a plain-text shell script.",
        upload_err_encoding: "File is not valid UTF-8 text.",
        upload_err_invalid_name: "Invalid filename. Use letters, digits, dots, hyphens, or underscores ending in .sh (no paths or ..).",
        upload_err_reserved: "Filename \"{name}\" is a reserved Asuswrt-Merlin firmware hook and cannot be overwritten.",
        upload_err_router_timeout: "Timed out waiting for router script syntax check.",
        upload_err_wait_check: "Please wait for the router syntax check to finish.",
        confirm_script_overwrite: "File {path} already exists on the router.\n\nOverwrite it with the uploaded script?",
        confirm_delete_script_file: "Script {path} is no longer used by any task.\n\nDelete the script file from the router as well?",
        script_view_loading: "Loading script content from router...",
        script_view_truncated: "File is large — showing the first 32 KB.",
        script_view_exec: "Executable (chmod +x)",
        script_view_nonexec: "Not executable (-x)",
        script_view_copied: "Copied to clipboard",
        script_view_copy_fail: "Could not copy automatically — please copy manually",
        script_view_err_timeout: "Timed out loading script content from router.",
        script_view_lines_fmt: "{lines} lines | {size}",
        hint_modal_upload: "Select a local .sh script from your computer. It is checked immediately in the browser and on the router (sh -n in /tmp RAM without touching JFFS). The file is written to /jffs/scripts/ (with chmod 755 and LF endings) only when you click Save."
    }
};

/* ============================================================================
 * 2. Runtime State & Initialization Variables
 * ============================================================================ */
var NVRAM_PRODUCTID = '<% nvram_get("productid"); %>';
var NVRAM_PREFERRED_LANG = '<% nvram_get("preferred_lang"); %>';
var NVRAM_FIRMVER = '<% nvram_get("firmver"); %>';
var NVRAM_HTTP_AUTOLOGOUT = '<% nvram_get("http_autologout"); %>';

var currentLang = "ru";
var managedTasks = [];
var externalJobs = [];
var discoveredScripts = [];
var activeManagedIds = {};
var syslogData = { crond_running: true, crond_pid: 0, crond_quiet: false, lines: [] };
var editingTaskIndex = -1;
var currentSchedMode = "visual";
var dragSrcIndex = null;
var isSavingNow = false;
var saveQueued = false;
var togglingRowIndex = -1;
var authStartTs = Date.now();
var autologoutMinutes = 0;
var ADDON_VERSION = "1.2.1";
var statusVersionSynced = false;
var isBackupBusy = false;

var SCRIPT_MAX_BYTES = 16384;
var SCRIPT_CHUNK_SIZE = 1800;
var RESERVED_JFFS_SCRIPTS = {
    "init-start": true, "services-start": true, "services-stop": true,
    "wan-start": true, "wan-event": true, "firewall-start": true, "nat-start": true,
    "dnsmasq.postconf": true, "post-mount": true, "pre-mount": true, "unmount": true,
    "service-event": true, "service-event-end": true, "ddns-start": true,
    "openvpn-event": true, "wgclient-start": true, "wgclient-stop": true,
    "wgserver-start": true, "wgserver-stop": true, "smb.postconf": true,
    "smb.conf.add": true, "update-notification": true, "ledsoff": true,
    "ledson": true, "cru-script": true
};
var stagedScript = null;
var isModalSaving = false;
var viewedScriptRaw = "";
var viewedScriptReqId = "";

var routerStatus = {
    version: "1.2.1",
    enabled: 1,
    service_status: "running",
    crond_running: true,
    crond_pid: 0,
    slot: "user4.asp",
    managed_count: 0,
    managed_active_count: 0,
    external_count: 0,
    router_time: "",
    active_managed_ids: [],
    tasks: [],
    external_jobs: [],
    discovered_scripts: []
};

/* ============================================================================
 * 3. Localization, Universal Hover Tooltips & Session Autologout
 * ============================================================================ */
function t(key, vars) {
    var dict = SCHEDULER_LANG[currentLang] || SCHEDULER_LANG.ru;
    var str = dict[key] !== undefined ? dict[key] : (SCHEDULER_LANG.ru[key] || key);
    if (vars) {
        var k;
        for (k in vars) {
            if (Object.prototype.hasOwnProperty.call(vars, k)) {
                str = str.split("{" + k + "}").join(String(vars[k]));
            }
        }
    }
    return str;
}

function detectFirmwareLanguage() {
    var pref = "";
    if (NVRAM_PREFERRED_LANG && NVRAM_PREFERRED_LANG.indexOf("<" + "%") === -1) {
        pref = NVRAM_PREFERRED_LANG.toUpperCase();
    }
    var el = document.getElementById("preferred_lang");
    if (!pref && el && el.value && el.value.indexOf("<" + "%") === -1) {
        pref = el.value.toUpperCase();
    }
    if (!pref && typeof window.preferred_lang === "string") {
        pref = window.preferred_lang.toUpperCase();
    }
    if (pref === "RU") return "ru";
    if (pref && pref !== "RU") return "en";
    var nav = (navigator.language || navigator.userLanguage || "ru").toLowerCase();
    return nav.indexOf("ru") === 0 ? "ru" : "en";
}

function applyLanguage() {
    currentLang = detectFirmwareLanguage();
    var nodes = document.querySelectorAll("[data-i18n]");
    for (var i = 0; i < nodes.length; i++) {
        var key = nodes[i].getAttribute("data-i18n");
        if (key) nodes[i].textContent = t(key);
    }
    var valNodes = document.querySelectorAll("[data-i18n-val]");
    for (var j = 0; j < valNodes.length; j++) {
        var vKey = valNodes[j].getAttribute("data-i18n-val");
        if (vKey) valNodes[j].value = t(vKey);
    }
    var phNodes = document.querySelectorAll("[data-i18n-ph]");
    for (var k = 0; k < phNodes.length; k++) {
        var pKey = phNodes[k].getAttribute("data-i18n-ph");
        if (pKey) phNodes[k].setAttribute("placeholder", t(pKey));
    }
    var btnAdd = document.getElementById("btn_open_add_task");
    if (btnAdd) btnAdd.title = t("btn_add_task");
    renderStatusHeader();
    renderManagedTasksTable();
    renderExternalJobsTable();
    renderSyslogOutput();
    updateSchedulePreview();
    if (stagedScript) {
        renderStagedScriptCard();
    }
}

function showHint(hintKey) {
    if (!hintKey) return false;
    var caption = t(hintKey);
    if (typeof overlib === "function") {
        var ret = overlib(caption, HAUTO, VAUTO);
        var od = document.getElementById("overDiv");
        if (od) {
            od.style.zIndex = "20002";
        }
        return ret;
    }
    return false;
}

function hideHint() {
    if (typeof nd === "function") {
        try { nd(); } catch (e) {}
    }
}

function findHintAncestor(node) {
    var el = node;
    while (el && el.nodeType === 1) {
        if (el.getAttribute && el.getAttribute("data-hint")) {
            return el;
        }
        el = el.parentNode;
    }
    return null;
}

function schedHorizontalPlacement(browserWidth, horizontalScrollAmount, widthFix) {
    var placeX, iwidth = browserWidth, winoffset = horizontalScrollAmount;
    var od = document.getElementById("overDiv");
    var parsedWidth = (od && od.offsetWidth > 0) ? od.offsetWidth : (parseInt(o3_width, 10) || 200);
    if (o3_fixx > -1 || o3_relx != null) {
        placeX = (o3_relx != null ? (o3_relx < 0 ? winoffset + o3_relx + iwidth - parsedWidth - widthFix : winoffset + o3_relx) : o3_fixx);
    } else {
        if (o3_hauto == 1) {
            o3_hpos = ((o3_x - winoffset) > (iwidth / 2)) ? LEFT : RIGHT;
        }
        if (o3_hpos == CENTER) {
            placeX = o3_x + o3_offsetx - (parsedWidth / 2);
            if (placeX < winoffset) placeX = winoffset;
        } else if (o3_hpos == RIGHT) {
            placeX = o3_x + o3_offsetx;
            if ((placeX + parsedWidth) > (winoffset + iwidth - widthFix)) {
                placeX = iwidth + winoffset - parsedWidth - widthFix;
                if (placeX < 0) placeX = 0;
            }
        } else if (o3_hpos == LEFT) {
            placeX = o3_x - o3_offsetx - parsedWidth;
            if (placeX < winoffset) placeX = winoffset;
        }
    }
    return placeX;
}

function initHoverHints() {
    if (typeof registerHook === "function" && typeof FCHAIN !== "undefined") {
        registerHook("horizontalPlacement", schedHorizontalPlacement, FCHAIN);
    }
    var activeHoverHintEl = null;

    // Hover-triggered tooltips ONLY for controls marked data-hint-trigger="hover" (e.g. task toggle)
    document.addEventListener("mouseover", function(ev) {
        var target = ev.target || ev.srcElement;
        var hintEl = findHintAncestor(target);
        if (hintEl && hintEl.getAttribute("data-hint-trigger") === "hover") {
            if (hintEl !== activeHoverHintEl) {
                activeHoverHintEl = hintEl;
                showHint(hintEl.getAttribute("data-hint"));
            }
        }
    }, false);

    // Dismiss tooltip (both click-hints on .hintstyle and hover-hints) when mouse leaves element
    document.addEventListener("mouseout", function(ev) {
        var target = ev.target || ev.srcElement;
        var hintEl = findHintAncestor(target);
        if (!hintEl) return;
        var rel = ev.relatedTarget || ev.toElement;
        var relHint = rel ? findHintAncestor(rel) : null;
        if (relHint !== hintEl) {
            if (hintEl === activeHoverHintEl) {
                activeHoverHintEl = null;
            }
            hideHint();
        }
    }, false);

    // Click-triggered tooltips on standard .hintstyle field labels (where cursor turns into ?)
    document.addEventListener("click", function(ev) {
        var target = ev.target || ev.srcElement;
        var hintEl = findHintAncestor(target);
        if (hintEl && hintEl.tagName === "A" && hintEl.className.indexOf("hintstyle") !== -1) {
            showHint(hintEl.getAttribute("data-hint"));
        }
    }, false);
}

function initSessionAutologoutWatcher() {
    var rawTimeout = NVRAM_HTTP_AUTOLOGOUT;
    var parsed = parseInt(rawTimeout, 10);
    if (!isNaN(parsed) && parsed >= 0) {
        autologoutMinutes = parsed;
    } else if (typeof AUTOLOGOUT_MAX_MINUTE !== "undefined" && AUTOLOGOUT_MAX_MINUTE > 0) {
        autologoutMinutes = Math.floor(AUTOLOGOUT_MAX_MINUTE / 20);
    } else {
        autologoutMinutes = 0;
    }
    authStartTs = Date.now();
    setInterval(checkSessionTimeout, 1000);
    window.addEventListener("focus", checkSessionTimeout, false);
    document.addEventListener("visibilitychange", checkSessionTimeout, false);
}

function checkSessionTimeout() {
    if (autologoutMinutes <= 0) return;
    var elapsedMs = Date.now() - authStartTs;
    if (elapsedMs >= autologoutMinutes * 60000) {
        if (typeof AUTOLOGOUT_MAX_MINUTE !== "undefined") {
            AUTOLOGOUT_MAX_MINUTE = 1;
        }
        try {
            var xhr = new XMLHttpRequest();
            xhr.open("GET", "/Logout.asp?_=" + Date.now(), true);
            xhr.onreadystatechange = function() {
                if (xhr.readyState === 4) {
                    top.location.href = "/Main_Login.asp";
                }
            };
            xhr.send(null);
            setTimeout(function() { top.location.href = "/Main_Login.asp"; }, 400);
        } catch (e) {
            top.location.href = "/Main_Login.asp";
        }
    }
}

/* ============================================================================
 * 4. Utilities, Cron Validator, Human-Readable Translator & Next-Runs
 * ============================================================================ */
function escapeHtml(str) {
    return String(str || "")
        .replace(/&/g, "&amp;")
        .replace(/</g, "&lt;")
        .replace(/>/g, "&gt;")
        .replace(/"/g, "&quot;")
        .replace(/'/g, "&#39;");
}

function pad2(n) {
    var v = parseInt(n, 10);
    return (v < 10 ? "0" : "") + String(v);
}

function utf8ToBase64(str) {
    return window.btoa(unescape(encodeURIComponent(str)));
}

function validateCronPart(part, minV, maxV) {
    if (!part || /[^0-9*,/-]/.test(part)) return false;
    var items = part.split(",");
    for (var i = 0; i < items.length; i++) {
        var tok = items[i];
        if (!tok) return false;
        var base = tok;
        if (tok.indexOf("/") !== -1) {
            var sp = tok.split("/");
            if (sp.length !== 2) return false;
            base = sp[0];
            if (!/^[0-9]+$/.test(sp[1]) || parseInt(sp[1], 10) < 1) return false;
        }
        if (base === "*") continue;
        if (base.indexOf("-") !== -1) {
            var rg = base.split("-");
            if (rg.length !== 2) return false;
            if (!/^[0-9]+$/.test(rg[0]) || !/^[0-9]+$/.test(rg[1])) return false;
            var a = parseInt(rg[0], 10);
            var b = parseInt(rg[1], 10);
            if (a < minV || b > maxV || a > b) return false;
        } else {
            if (!/^[0-9]+$/.test(base)) return false;
            var v = parseInt(base, 10);
            if (v < minV || v > maxV) return false;
        }
    }
    return true;
}

function isValidCronExpr(expr) {
    var cleaned = String(expr || "").replace(/\s+/g, " ").trim();
    var f = cleaned.split(" ");
    if (f.length !== 5) return false;
    return validateCronPart(f[0], 0, 59) &&
           validateCronPart(f[1], 0, 23) &&
           validateCronPart(f[2], 1, 31) &&
           validateCronPart(f[3], 1, 12) &&
           validateCronPart(f[4], 0, 7);
}

function expandCronField(part, minV, maxV, mapSevenToZero) {
    var set = {};
    var items = part.split(",");
    for (var i = 0; i < items.length; i++) {
        var tok = items[i];
        var step = 1;
        var base = tok;
        if (tok.indexOf("/") !== -1) {
            var sp = tok.split("/");
            base = sp[0];
            step = parseInt(sp[1], 10) || 1;
        }
        var start = minV, end = maxV;
        if (base !== "*") {
            if (base.indexOf("-") !== -1) {
                var rg = base.split("-");
                start = parseInt(rg[0], 10);
                end = parseInt(rg[1], 10);
            } else {
                start = parseInt(base, 10);
                end = start;
            }
        }
        for (var v = start; v <= end; v += step) {
            var mv = (mapSevenToZero && v === 7) ? 0 : v;
            set[mv] = true;
        }
    }
    return set;
}

function formatWeekdaysList(dowField) {
    var names = currentLang === "ru"
        ? { 1: "Пн", 2: "Вт", 3: "Ср", 4: "Чт", 5: "Пт", 6: "Сб", 0: "Вс" }
        : { 1: "Mon", 2: "Tue", 3: "Wed", 4: "Thu", 5: "Fri", 6: "Sat", 0: "Sun" };
    var order = [1, 2, 3, 4, 5, 6, 0];
    var set = expandCronField(dowField, 0, 7, true);
    var out = [];
    for (var i = 0; i < order.length; i++) {
        if (set[order[i]]) out.push(names[order[i]]);
    }
    return out.join(", ");
}

function describeCron(expr) {
    var cleaned = String(expr || "").replace(/\s+/g, " ").trim();
    if (!isValidCronExpr(cleaned)) return t("desc_invalid");
    var f = cleaned.split(" ");
    var m = f[0], h = f[1], dom = f[2], mon = f[3], dow = f[4];

    if (m === "*" && h === "*" && dom === "*" && mon === "*" && dow === "*") {
        return t("desc_every_min");
    }
    if (/^\*\/[0-9]+$/.test(m) && h === "*" && dom === "*" && mon === "*" && dow === "*") {
        return t("desc_every_n_min", { n: m.slice(2) });
    }
    if (/^[0-9]+$/.test(m) && h === "*" && dom === "*" && mon === "*" && dow === "*") {
        return t("desc_hourly", { m: pad2(m) });
    }
    if (/^[0-9]+$/.test(m) && /^\*\/[0-9]+$/.test(h) && dom === "*" && mon === "*" && dow === "*") {
        return t("desc_every_n_hours", { n: h.slice(2), m: pad2(m) });
    }
    if (/^[0-9]+$/.test(m) && /^[0-9]+$/.test(h) && mon === "*") {
        if (dom === "*" && dow === "*") {
            return t("desc_daily", { h: pad2(h), m: pad2(m) });
        }
        if (/^\*\/[0-9]+$/.test(dom) && dow === "*") {
            return t("desc_every_n_days", { n: dom.slice(2), h: pad2(h), m: pad2(m) });
        }
        if (/^[0-9]+$/.test(dom) && dow === "*") {
            return t("desc_monthly", { d: dom, h: pad2(h), m: pad2(m) });
        }
        if (dom === "*" && dow !== "*") {
            return t("desc_weekly", { days: formatWeekdaysList(dow), h: pad2(h), m: pad2(m) });
        }
    }
    return t("desc_custom", { expr: cleaned });
}

function getNextRunTimes(expr, count) {
    var cleaned = String(expr || "").replace(/\s+/g, " ").trim();
    if (!isValidCronExpr(cleaned)) return [];
    var f = cleaned.split(" ");
    var minSet = expandCronField(f[0], 0, 59, false);
    var hourSet = expandCronField(f[1], 0, 23, false);
    var domSet = expandCronField(f[2], 1, 31, false);
    var monSet = expandCronField(f[3], 1, 12, false);
    var dowSet = expandCronField(f[4], 0, 7, true);
    var domWild = (f[2] === "*");
    var dowWild = (f[4] === "*");

    var now = new Date();
    var cursor = new Date(now.getFullYear(), now.getMonth(), now.getDate(), now.getHours(), now.getMinutes() + 1, 0, 0);
    var results = [];
    var startDay = new Date(cursor.getFullYear(), cursor.getMonth(), cursor.getDate());

    for (var dayOffset = 0; dayOffset < 366 && results.length < count; dayOffset++) {
        var dayDt = new Date(startDay.getTime() + dayOffset * 86400000);
        var mon = dayDt.getMonth() + 1;
        var dom = dayDt.getDate();
        var dow = dayDt.getDay();

        if (!monSet[mon]) continue;
        var dayMatch = (!domWild && !dowWild) ? (domSet[dom] || dowSet[dow]) : (domSet[dom] && dowSet[dow]);
        if (!dayMatch) continue;

        var startHour = (dayOffset === 0) ? cursor.getHours() : 0;
        for (var hr = startHour; hr <= 23 && results.length < count; hr++) {
            if (!hourSet[hr]) continue;
            var startMin = (dayOffset === 0 && hr === cursor.getHours()) ? cursor.getMinutes() : 0;
            for (var mn = startMin; mn <= 59 && results.length < count; mn++) {
                if (!minSet[mn]) continue;
                results.push(
                    dayDt.getFullYear() + "-" + pad2(mon) + "-" + pad2(dom) +
                    " " + pad2(hr) + ":" + pad2(mn)
                );
            }
        }
    }
    return results;
}

/* ============================================================================
 * 5. Hybrid Schedule Builder Controls
 * ============================================================================ */
function populateBuilderSelects() {
    var hrEl = document.getElementById("vis_hour");
    var mnEl = document.getElementById("vis_minute");
    var domEl = document.getElementById("vis_dom");
    if (hrEl && hrEl.options.length === 0) {
        for (var h = 0; h < 24; h++) {
            var optH = document.createElement("option");
            optH.value = String(h);
            optH.textContent = pad2(h);
            hrEl.appendChild(optH);
        }
    }
    if (mnEl && mnEl.options.length === 0) {
        for (var m = 0; m < 60; m++) {
            var optM = document.createElement("option");
            optM.value = String(m);
            optM.textContent = pad2(m);
            mnEl.appendChild(optM);
        }
    }
    if (domEl && domEl.options.length === 0) {
        for (var d = 1; d <= 31; d++) {
            var optD = document.createElement("option");
            optD.value = String(d);
            optD.textContent = String(d);
            domEl.appendChild(optD);
        }
    }
}

function populateIntervalOptions(freq, selectedVal) {
    var sel = document.getElementById("vis_interval");
    var unitEl = document.getElementById("vis_interval_unit");
    if (!sel) return;
    sel.innerHTML = "";

    var maxN = 15;
    var minN = 2;
    if (freq === "every_n_hours") {
        maxN = 12;
        if (unitEl) unitEl.textContent = t("unit_hours");
    } else if (freq === "every_n_minutes") {
        minN = 1;
        maxN = 30;
        if (unitEl) unitEl.textContent = t("unit_minutes");
    } else {
        if (unitEl) unitEl.textContent = t("unit_days");
    }

    var opts = (freq === "every_n_minutes") ? [1, 2, 3, 5, 10, 15, 20, 30] : null;
    if (opts) {
        for (var i = 0; i < opts.length; i++) {
            var o = document.createElement("option");
            o.value = String(opts[i]);
            o.textContent = String(opts[i]);
            sel.appendChild(o);
        }
    } else {
        for (var n = minN; n <= maxN; n++) {
            var o2 = document.createElement("option");
            o2.value = String(n);
            o2.textContent = String(n);
            sel.appendChild(o2);
        }
    }
    if (selectedVal !== undefined) {
        sel.value = String(selectedVal);
        if (sel.selectedIndex < 0 && sel.options.length > 0) sel.selectedIndex = 0;
    }
}

function updateVisualVisibility() {
    var freq = document.getElementById("vis_freq").value;
    var isVis = (currentSchedMode === "visual");
    document.getElementById("row_visual_freq").style.display = isVis ? "" : "none";
    document.getElementById("row_visual_weekdays").style.display = (isVis && freq === "weekly") ? "" : "none";
    document.getElementById("row_visual_interval").style.display = (isVis && (freq === "every_n_days" || freq === "every_n_hours" || freq === "every_n_minutes")) ? "" : "none";
    document.getElementById("row_visual_dom").style.display = (isVis && freq === "monthly") ? "" : "none";
    document.getElementById("row_visual_time").style.display = (isVis && freq !== "every_n_minutes") ? "" : "none";
    document.getElementById("row_raw_cron").style.display = isVis ? "none" : "";

    var wrapHr = document.getElementById("wrap_vis_hour");
    var lblTime = document.getElementById("lbl_time_title");
    var lblMinHint = document.getElementById("lbl_minute_hint");
    if (freq === "every_n_hours") {
        if (wrapHr) wrapHr.style.display = "none";
        if (lblTime) lblTime.textContent = t("lbl_minute_only");
        if (lblMinHint) lblMinHint.textContent = t("minute_of_hour_fmt");
    } else {
        if (wrapHr) wrapHr.style.display = "";
        if (lblTime) lblTime.textContent = t("lbl_time");
        if (lblMinHint) lblMinHint.textContent = "";
    }
}

function buildCronFromVisual() {
    var freq = document.getElementById("vis_freq").value;
    var hr = document.getElementById("vis_hour").value || "4";
    var mn = document.getElementById("vis_minute").value || "30";
    var dom = document.getElementById("vis_dom").value || "1";
    var intv = document.getElementById("vis_interval").value || "2";

    if (freq === "daily") return mn + " " + hr + " * * *";
    if (freq === "every_n_days") return mn + " " + hr + " */" + intv + " * *";
    if (freq === "monthly") return mn + " " + hr + " " + dom + " * *";
    if (freq === "every_n_hours") return mn + " */" + intv + " * * *";
    if (freq === "every_n_minutes") return (intv === "1" ? "*" : "*/" + intv) + " * * * *";
    if (freq === "weekly") {
        var chks = document.querySelectorAll(".vis-wd");
        var days = [];
        for (var i = 0; i < chks.length; i++) {
            if (chks[i].checked) days.push(chks[i].value);
        }
        return mn + " " + hr + " * * " + (days.length > 0 ? days.join(",") : "*");
    }
    return "30 4 * * *";
}

function setRawFieldsFromExpr(expr) {
    var f = String(expr || "30 4 * * *").replace(/\s+/g, " ").trim().split(" ");
    if (f.length === 5) {
        document.getElementById("raw_min").value = f[0];
        document.getElementById("raw_hour").value = f[1];
        document.getElementById("raw_dom").value = f[2];
        document.getElementById("raw_mon").value = f[3];
        document.getElementById("raw_dow").value = f[4];
    }
}

function getRawExprFromFields() {
    return [
        document.getElementById("raw_min").value.trim(),
        document.getElementById("raw_hour").value.trim(),
        document.getElementById("raw_dom").value.trim(),
        document.getElementById("raw_mon").value.trim(),
        document.getElementById("raw_dow").value.trim()
    ].join(" ");
}

function tryLoadCronIntoVisual(expr) {
    var f = String(expr || "").replace(/\s+/g, " ").trim().split(" ");
    if (f.length !== 5) return false;
    var m = f[0], h = f[1], dom = f[2], mon = f[3], dow = f[4];
    if (mon !== "*") return false;

    if (m === "*" && h === "*" && dom === "*" && dow === "*") {
        document.getElementById("vis_freq").value = "every_n_minutes";
        populateIntervalOptions("every_n_minutes", 1);
        return true;
    }
    if (/^\*\/(2|3|5|10|15|20|30)$/.test(m) && h === "*" && dom === "*" && dow === "*") {
        document.getElementById("vis_freq").value = "every_n_minutes";
        populateIntervalOptions("every_n_minutes", m.slice(2));
        return true;
    }
    if (/^[0-9]+$/.test(m) && /^\*\/([2-9]|1[0-2])$/.test(h) && dom === "*" && dow === "*") {
        document.getElementById("vis_freq").value = "every_n_hours";
        populateIntervalOptions("every_n_hours", h.slice(2));
        document.getElementById("vis_minute").value = String(parseInt(m, 10));
        return true;
    }
    if (!/^[0-9]+$/.test(m) || !/^[0-9]+$/.test(h)) return false;

    document.getElementById("vis_hour").value = String(parseInt(h, 10));
    document.getElementById("vis_minute").value = String(parseInt(m, 10));

    if (dom === "*" && dow === "*") {
        document.getElementById("vis_freq").value = "daily";
        return true;
    }
    if (/^\*\/([2-9]|1[0-5])$/.test(dom) && dow === "*") {
        document.getElementById("vis_freq").value = "every_n_days";
        populateIntervalOptions("every_n_days", dom.slice(2));
        return true;
    }
    if (/^[0-9]+$/.test(dom) && dow === "*") {
        document.getElementById("vis_freq").value = "monthly";
        document.getElementById("vis_dom").value = String(parseInt(dom, 10));
        return true;
    }
    if (dom === "*" && /^[0-7,-]+$/.test(dow)) {
        document.getElementById("vis_freq").value = "weekly";
        var set = expandCronField(dow, 0, 7, true);
        var chks = document.querySelectorAll(".vis-wd");
        for (var i = 0; i < chks.length; i++) {
            chks[i].checked = !!set[parseInt(chks[i].value, 10)];
        }
        return true;
    }
    return false;
}

function switchScheduleMode(mode) {
    currentSchedMode = mode;
    document.getElementById("sched_mode_visual").checked = (mode === "visual");
    document.getElementById("sched_mode_raw").checked = (mode === "raw");
    if (mode === "visual") {
        var rawExpr = getRawExprFromFields();
        tryLoadCronIntoVisual(rawExpr);
    } else {
        setRawFieldsFromExpr(buildCronFromVisual());
    }
    updateVisualVisibility();
    updateSchedulePreview();
}

function onVisualBuilderChange() {
    var freq = document.getElementById("vis_freq").value;
    if (freq === "every_n_days" || freq === "every_n_hours" || freq === "every_n_minutes") {
        var curInt = document.getElementById("vis_interval").value;
        populateIntervalOptions(freq, curInt);
    }
    updateVisualVisibility();
    setRawFieldsFromExpr(buildCronFromVisual());
    updateSchedulePreview();
}

function onRawCronChange() {
    updateSchedulePreview();
}

function applyQuickCron(expr) {
    setRawFieldsFromExpr(expr);
    updateSchedulePreview();
}

function getModalCronExpr() {
    return currentSchedMode === "visual" ? buildCronFromVisual() : getRawExprFromFields();
}

function updateSchedulePreview() {
    var exprEl = document.getElementById("preview_cron_expr");
    var humanEl = document.getElementById("preview_cron_human");
    var nextEl = document.getElementById("preview_next_runs");
    if (!exprEl || !humanEl || !nextEl) return;

    var expr = getModalCronExpr().replace(/\s+/g, " ").trim();
    exprEl.textContent = expr;
    if (!isValidCronExpr(expr)) {
        humanEl.textContent = t("desc_invalid");
        humanEl.style.color = "#FFB4B4";
        nextEl.textContent = "";
        return;
    }
    humanEl.style.color = "#FFFFFF";
    humanEl.textContent = describeCron(expr);
    var runs = getNextRunTimes(expr, 3);
    nextEl.textContent = runs.length > 0 ? (t("next_runs_lbl") + runs.join("  |  ")) : t("next_runs_none");
}

/* ============================================================================
 * 6. Task Modal, Script Upload/Validation, Viewer & Presets
 * ============================================================================ */
function formatBytesHuman(bytes) {
    var b = Number(bytes) || 0;
    if (b < 1024) return b + " B";
    return (b / 1024).toFixed(1) + " KB";
}

function formatCodeWithLineNumbers(text) {
    var lines = String(text || "").split("\n");
    if (lines.length > 1 && lines[lines.length - 1] === "") {
        lines.pop();
    }
    var width = String(Math.max(1, lines.length)).length;
    var out = [];
    for (var i = 0; i < lines.length; i++) {
        var num = String(i + 1);
        while (num.length < width) num = " " + num;
        out.push(num + " | " + lines[i]);
    }
    return out.join("\n");
}

function isReservedScriptName(name) {
    var n = String(name || "");
    if (!n || n.charAt(0) === "." || /\.(bak|tmp)$/i.test(n)) return true;
    var stem = n.replace(/\.sh$/i, "");
    return !!RESERVED_JFFS_SCRIPTS[n] || !!RESERVED_JFFS_SCRIPTS[stem];
}

function validateScriptFilename(name) {
    var n = String(name || "").trim();
    if (!n || n.length > 64 || n.indexOf("/") !== -1 || n.indexOf("\\") !== -1 || n.indexOf("..") !== -1) {
        return { ok: false, code: "invalid_name", error: t("upload_err_invalid_name") };
    }
    if (isReservedScriptName(n)) {
        return { ok: false, code: "reserved", error: t("upload_err_reserved", { name: n }) };
    }
    if (!/^[a-zA-Z0-9][a-zA-Z0-9._-]*\.sh$/.test(n)) {
        return { ok: false, code: "invalid_name", error: t("upload_err_invalid_name") };
    }
    return { ok: true, code: "ok", error: "" };
}

function isDiscoveredScriptName(name) {
    for (var i = 0; i < discoveredScripts.length; i++) {
        if (discoveredScripts[i] && discoveredScripts[i].name === name) return true;
    }
    return false;
}

function extractTaskJffsScriptName(command) {
    var cmd = String(command || "").trim();
    if (!cmd) return "";
    var m = cmd.match(/^(?:(?:\/bin\/|\/usr\/bin\/)?(?:sh|ash)\s+)?['"]?\/jffs\/scripts\/([a-zA-Z0-9][a-zA-Z0-9._-]*)['"]?(?:\s|$|;|&&|\|\|)/);
    if (!m || !m[1]) return "";
    var fname = m[1];
    if (fname.indexOf("..") !== -1 || isReservedScriptName(fname)) return "";
    return fname;
}

function cmdReferencesScriptPath(cmd, scriptPath) {
    var s = String(cmd || "");
    var idx = s.indexOf(scriptPath);
    while (idx !== -1) {
        var beforeOk = (idx === 0) || /[\s'"=;|&]/.test(s.charAt(idx - 1));
        var afterIdx = idx + scriptPath.length;
        var afterOk = (afterIdx >= s.length) || /[\s'"=;|&]/.test(s.charAt(afterIdx));
        if (beforeOk && afterOk) return true;
        idx = s.indexOf(scriptPath, idx + 1);
    }
    return false;
}

function isScriptUsedElsewhere(scriptPath, excludeTaskIdx) {
    for (var i = 0; i < managedTasks.length; i++) {
        if (i === excludeTaskIdx) continue;
        if (managedTasks[i] && cmdReferencesScriptPath(managedTasks[i].command, scriptPath)) {
            return true;
        }
    }
    for (var j = 0; j < externalJobs.length; j++) {
        if (externalJobs[j] && cmdReferencesScriptPath(externalJobs[j].command, scriptPath)) {
            return true;
        }
    }
    return false;
}

function buildScriptChunkKeys(reqId, name, contentLf, overwrite) {
    var b64 = utf8ToBase64(contentLf);
    var keys = {
        scheduler_scr_req_id: reqId,
        scheduler_scr_name: name,
        scheduler_scr_overwrite: overwrite ? "1" : "0"
    };
    var count = 0;
    for (var i = 0; i < b64.length; i += SCRIPT_CHUNK_SIZE) {
        keys["scheduler_scr_c" + count] = b64.slice(i, i + SCRIPT_CHUNK_SIZE);
        count++;
    }
    if (count === 0) {
        keys["scheduler_scr_c0"] = "";
        count = 1;
    }
    keys.scheduler_scr_cnt = String(count);
    return keys;
}

function pollScriptResult(reqId, maxAttempts, intervalMs, onMatch, onTimeout) {
    var attempts = 0;
    var done = false;
    var pollTimer = null;

    function tick() {
        if (done) return;
        attempts++;
        xhrGet("/user/scheduler_sh.htm", function(err, text) {
            if (done) return;
            if (!err && text) {
                try {
                    var parsed = JSON.parse(text);
                    if (parsed && typeof parsed === "object" && parsed.req_id === reqId) {
                        done = true;
                        if (pollTimer) clearInterval(pollTimer);
                        onMatch(parsed);
                        return;
                    }
                } catch (e) {}
            }
            if (attempts >= maxAttempts) {
                done = true;
                if (pollTimer) clearInterval(pollTimer);
                if (typeof onTimeout === "function") onTimeout();
            }
        });
    }

    pollTimer = setInterval(tick, intervalMs || 300);
    tick();
}

function setModalSaveBusy(busy) {
    isModalSaving = !!busy;
    var btn = document.getElementById("btn_modal_save");
    if (btn) {
        btn.disabled = isModalSaving;
        btn.value = isModalSaving ? t("upload_saving_script") : t("btn_save");
    }
}

function triggerScriptFilePicker() {
    var inp = document.getElementById("modal_script_file");
    if (!inp) return;
    inp.value = "";
    inp.click();
}

function clearStagedScript(keepCommand) {
    var prevTarget = stagedScript ? stagedScript.targetName : "";
    stagedScript = null;
    var inp = document.getElementById("modal_script_file");
    if (inp) inp.value = "";
    var card = document.getElementById("modal_script_card");
    if (card) card.style.display = "none";
    var wrap = document.getElementById("modal_script_preview_wrap");
    if (wrap) wrap.style.display = "none";
    var btnPrev = document.getElementById("btn_toggle_script_preview");
    if (btnPrev) btnPrev.value = t("btn_show_code");

    if (!keepCommand && prevTarget) {
        var cmdEl = document.getElementById("modal_task_command");
        var expectedPath = "/jffs/scripts/" + prevTarget;
        if (cmdEl && cmdEl.value.trim().indexOf(expectedPath) === 0) {
            cmdEl.value = "";
        }
    }
}

function toggleStagedScriptPreview() {
    if (!stagedScript) return;
    stagedScript.previewOpen = !stagedScript.previewOpen;
    renderStagedScriptCard();
}

function renderStagedScriptCard() {
    var card = document.getElementById("modal_script_card");
    var fnameEl = document.getElementById("modal_script_filename");
    var metaEl = document.getElementById("modal_script_meta");
    var pillEl = document.getElementById("modal_script_status_pill");
    var warnEl = document.getElementById("modal_script_warnings");
    var errEl = document.getElementById("modal_script_error_box");
    var prevWrap = document.getElementById("modal_script_preview_wrap");
    var prevArea = document.getElementById("modal_script_preview");
    var btnPrev = document.getElementById("btn_toggle_script_preview");

    if (!stagedScript) {
        if (card) card.style.display = "none";
        return;
    }
    if (card) card.style.display = "block";
    if (fnameEl && fnameEl.value !== stagedScript.targetName) {
        fnameEl.value = stagedScript.targetName;
    }
    if (metaEl) {
        metaEl.textContent = formatBytesHuman(stagedScript.sizeBytes);
    }

    var nameCheck = validateScriptFilename(stagedScript.targetName);
    var activeError = stagedScript.clientError || (!nameCheck.ok ? nameCheck.error : "") || stagedScript.routerError || "";

    if (pillEl) {
        if (activeError) {
            pillEl.className = "sched-status-pill sched-pill-err";
            pillEl.textContent = t("upload_valid_err");
        } else if (stagedScript.routerState === "checking") {
            pillEl.className = "sched-status-pill sched-pill-warn";
            pillEl.textContent = t("upload_checking_router");
        } else if (stagedScript.routerState === "ok") {
            pillEl.className = "sched-status-pill sched-pill-ok";
            pillEl.textContent = t("upload_valid_ok");
        } else {
            pillEl.className = "sched-status-pill sched-pill-warn";
            pillEl.textContent = t("upload_checking_router");
        }
    }

    var warnings = [];
    if (stagedScript.warnings && stagedScript.warnings.length > 0) {
        for (var i = 0; i < stagedScript.warnings.length; i++) {
            warnings.push(stagedScript.warnings[i]);
        }
    }
    if (nameCheck.ok && (isDiscoveredScriptName(stagedScript.targetName) || stagedScript.routerExists)) {
        warnings.push(t("upload_warn_exists", { name: stagedScript.targetName }));
    }

    if (warnEl) {
        if (warnings.length > 0) {
            warnEl.innerHTML = "";
            for (var w = 0; w < warnings.length; w++) {
                var divW = document.createElement("div");
                divW.className = "sched-upload-warn";
                divW.textContent = warnings[w];
                warnEl.appendChild(divW);
            }
            warnEl.style.display = "block";
        } else {
            warnEl.innerHTML = "";
            warnEl.style.display = "none";
        }
    }

    if (errEl) {
        if (activeError) {
            errEl.textContent = activeError;
            errEl.style.display = "block";
        } else {
            errEl.textContent = "";
            errEl.style.display = "none";
        }
    }

    if (btnPrev) {
        btnPrev.style.display = stagedScript.contentLf ? "inline-block" : "none";
        btnPrev.value = stagedScript.previewOpen ? t("btn_hide_code") : t("btn_show_code");
    }
    if (prevWrap && prevArea) {
        if (stagedScript.previewOpen && stagedScript.contentLf) {
            prevArea.value = formatCodeWithLineNumbers(stagedScript.contentLf);
            prevWrap.style.display = "block";
        } else {
            prevWrap.style.display = "none";
        }
    }
}

function checkStagedScriptOnRouter() {
    if (!stagedScript || stagedScript.clientError) return;
    var nameCheck = validateScriptFilename(stagedScript.targetName);
    if (!nameCheck.ok) {
        stagedScript.routerState = "idle";
        stagedScript.routerError = "";
        renderStagedScriptCard();
        return;
    }

    var reqId = "chk_" + Date.now() + "_" + (++xhrReqSeq);
    stagedScript.checkReqId = reqId;
    stagedScript.routerState = "checking";
    stagedScript.routerError = "";
    renderStagedScriptCard();

    var keys = buildScriptChunkKeys(reqId, stagedScript.targetName, stagedScript.contentLf, false);
    submitViaMerlinApi("scheduler_sh_check", 0, keys, function() {
        pollScriptResult(reqId, 35, 250, function(res) {
            if (!stagedScript || stagedScript.checkReqId !== reqId) return;
            stagedScript.routerExists = !!res.exists;
            if (res.ok) {
                stagedScript.routerState = "ok";
                stagedScript.routerError = "";
            } else {
                stagedScript.routerState = "error";
                stagedScript.routerError = res.error || t("upload_valid_err");
            }
            renderStagedScriptCard();
        }, function() {
            if (!stagedScript || stagedScript.checkReqId !== reqId) return;
            stagedScript.routerState = "error";
            stagedScript.routerError = t("upload_err_router_timeout");
            renderStagedScriptCard();
        });
    }, true);
}

function onStagedFilenameInput() {
    if (!stagedScript) return;
    var fnameEl = document.getElementById("modal_script_filename");
    var cmdEl = document.getElementById("modal_task_command");
    var prevName = stagedScript.targetName;
    var newName = fnameEl ? fnameEl.value.trim() : "";
    stagedScript.targetName = newName;
    stagedScript.routerExists = false;

    if (cmdEl && newName && newName.indexOf("/") === -1 && newName.indexOf("..") === -1) {
        var curCmd = cmdEl.value.trim();
        var prevPath = "/jffs/scripts/" + prevName;
        if (!curCmd) {
            cmdEl.value = "/jffs/scripts/" + newName;
        } else if (curCmd === prevPath || curCmd.indexOf(prevPath + " ") === 0) {
            cmdEl.value = "/jffs/scripts/" + newName + curCmd.slice(prevPath.length);
        }
    }

    var nc = validateScriptFilename(newName);
    if (!stagedScript.clientError && nc.ok && stagedScript.routerState === "idle") {
        checkStagedScriptOnRouter();
        return;
    }
    if (!nc.ok) {
        stagedScript.routerError = "";
    }
    renderStagedScriptCard();
}

function onModalScriptFileChange() {
    var inp = document.getElementById("modal_script_file");
    if (!inp || !inp.files || inp.files.length === 0) return;
    var file = inp.files[0];
    var origName = String(file.name || "script.sh");
    var safeSuggested = origName.replace(/[^a-zA-Z0-9._-]+/g, "_").replace(/^[._-]+/, "");
    if (!safeSuggested) safeSuggested = "custom_script.sh";
    if (!/\.sh$/i.test(safeSuggested) && /\.sh$/i.test(origName)) {
        safeSuggested = safeSuggested + ".sh";
    }

    var state = {
        origName: origName,
        targetName: /\.sh$/i.test(origName) ? safeSuggested : origName,
        sizeBytes: file.size || 0,
        contentLf: "",
        clientError: "",
        warnings: [],
        routerState: "idle",
        routerError: "",
        routerExists: false,
        checkReqId: "",
        previewOpen: false
    };

    if (!/\.sh$/i.test(origName)) {
        state.clientError = t("upload_err_ext");
        stagedScript = state;
        renderStagedScriptCard();
        return;
    }
    if (!file.size || file.size === 0) {
        state.clientError = t("upload_err_empty");
        stagedScript = state;
        renderStagedScriptCard();
        return;
    }
    if (file.size > SCRIPT_MAX_BYTES) {
        state.clientError = t("upload_err_too_large", {
            size: formatBytesHuman(file.size),
            max: formatBytesHuman(SCRIPT_MAX_BYTES)
        });
        stagedScript = state;
        renderStagedScriptCard();
        return;
    }

    var reader = new FileReader();
    reader.onload = function(ev) {
        var buf = ev.target.result;
        var bytes = new Uint8Array(buf);

        for (var i = 0; i < bytes.length; i++) {
            var b = bytes[i];
            if (b === 0 || (b < 32 && b !== 9 && b !== 10 && b !== 13)) {
                state.clientError = t("upload_err_binary");
                stagedScript = state;
                renderStagedScriptCard();
                return;
            }
        }

        var rawText = "";
        try {
            if (typeof TextDecoder !== "undefined") {
                rawText = new TextDecoder("utf-8", { fatal: true }).decode(bytes);
            } else {
                var binStr = "";
                for (var k = 0; k < bytes.length; k++) {
                    binStr += String.fromCharCode(bytes[k]);
                }
                rawText = decodeURIComponent(escape(binStr));
            }
        } catch (e) {
            state.clientError = t("upload_err_encoding");
            stagedScript = state;
            renderStagedScriptCard();
            return;
        }

        if (rawText.charCodeAt(0) === 0xFEFF) {
            rawText = rawText.slice(1);
        }

        var hadCrlf = rawText.indexOf("\r") !== -1;
        var contentLf = rawText.replace(/\r\n/g, "\n").replace(/\r/g, "\n");
        if (!contentLf.trim()) {
            state.clientError = t("upload_err_empty");
            stagedScript = state;
            renderStagedScriptCard();
            return;
        }

        state.contentLf = contentLf;
        if (hadCrlf) {
            state.warnings.push(t("upload_warn_crlf"));
        }
        var firstLine = contentLf.split("\n")[0].trim();
        if (/^#!.*\bbash\b/i.test(firstLine)) {
            state.warnings.push(t("upload_warn_bash"));
        } else if (firstLine.indexOf("#!") !== 0) {
            state.warnings.push(t("upload_warn_no_shebang"));
        }

        stagedScript = state;

        var cmdEl = document.getElementById("modal_task_command");
        var nameEl = document.getElementById("modal_task_name");
        var scrEl = document.getElementById("modal_discovered_script");
        if (scrEl) scrEl.value = "";
        if (cmdEl) cmdEl.value = "/jffs/scripts/" + state.targetName;
        if (nameEl && !nameEl.value.trim()) {
            nameEl.value = state.targetName.replace(/\.sh$/i, "").substring(0, 64);
        }

        var nc = validateScriptFilename(state.targetName);
        if (!nc.ok) {
            renderStagedScriptCard();
            return;
        }
        checkStagedScriptOnRouter();
    };
    reader.readAsArrayBuffer(file);
}

function saveStagedScriptToRouter(scriptState, overwrite, onOk, onErr) {
    var reqId = "sav_" + Date.now() + "_" + (++xhrReqSeq);
    var keys = buildScriptChunkKeys(reqId, scriptState.targetName, scriptState.contentLf, overwrite);
    submitViaMerlinApi("scheduler_sh_save", 0, keys, function() {
        pollScriptResult(reqId, 30, 300, function(res) {
            if (res.ok) {
                onOk(res);
            } else {
                onErr(res);
            }
        }, function() {
            onErr({ code: "timeout", error: t("upload_err_router_timeout") });
        });
    }, true);
}

function deleteScriptFromRouter(scriptName) {
    var reqId = "del_" + Date.now() + "_" + (++xhrReqSeq);
    submitViaMerlinApi("scheduler_sh_del", 0, {
        scheduler_scr_req_id: reqId,
        scheduler_scr_name: scriptName
    }, function() {
        pollScriptResult(reqId, 20, 250, function() {
            loadRouterStatus();
        }, function() {
            loadRouterStatus();
        });
    }, true);
}

function openScriptViewModal(scriptName) {
    var bg = document.getElementById("script_view_modal_bg");
    var box = document.getElementById("script_view_modal");
    var pathEl = document.getElementById("script_view_path");
    var pillEl = document.getElementById("script_view_status_pill");
    var metaEl = document.getElementById("script_view_meta");
    var errEl = document.getElementById("script_view_error");
    var areaEl = document.getElementById("script_view_textarea");
    var copyMsg = document.getElementById("script_view_copy_msg");

    viewedScriptRaw = "";
    var reqId = "rd_" + Date.now() + "_" + (++xhrReqSeq);
    viewedScriptReqId = reqId;

    if (pathEl) pathEl.textContent = "/jffs/scripts/" + scriptName;
    if (pillEl) {
        pillEl.className = "sched-status-pill sched-pill-warn";
        pillEl.textContent = t("script_view_loading");
    }
    if (metaEl) metaEl.textContent = "";
    if (errEl) { errEl.textContent = ""; errEl.style.display = "none"; }
    if (areaEl) areaEl.value = "";
    if (copyMsg) copyMsg.textContent = "";
    if (bg) bg.style.display = "block";
    if (box) box.style.display = "block";

    submitViaMerlinApi("scheduler_sh_read", 0, {
        scheduler_scr_req_id: reqId,
        scheduler_scr_name: scriptName
    }, function() {
        pollScriptResult(reqId, 35, 250, function(res) {
            if (viewedScriptReqId !== reqId) return;
            if (!res.ok) {
                if (pillEl) {
                    pillEl.className = "sched-status-pill sched-pill-err";
                    pillEl.textContent = t("upload_valid_err");
                }
                if (errEl) {
                    errEl.textContent = res.error || t("upload_valid_err");
                    errEl.style.display = "block";
                }
                return;
            }
            viewedScriptRaw = res.content || "";
            if (areaEl) areaEl.value = formatCodeWithLineNumbers(viewedScriptRaw);
            if (pillEl) {
                pillEl.className = res.executable ? "sched-status-pill sched-pill-ok" : "sched-status-pill sched-pill-warn";
                pillEl.textContent = res.executable ? t("script_view_exec") : t("script_view_nonexec");
            }
            var lineCount = viewedScriptRaw ? viewedScriptRaw.split("\n").length : 0;
            if (metaEl) {
                metaEl.textContent = t("script_view_lines_fmt", {
                    lines: lineCount,
                    size: formatBytesHuman(res.size || 0)
                });
            }
            if (res.truncated && errEl) {
                errEl.textContent = t("script_view_truncated");
                errEl.style.display = "block";
            }
        }, function() {
            if (viewedScriptReqId !== reqId) return;
            if (pillEl) {
                pillEl.className = "sched-status-pill sched-pill-err";
                pillEl.textContent = t("upload_valid_err");
            }
            if (errEl) {
                errEl.textContent = t("script_view_err_timeout");
                errEl.style.display = "block";
            }
        });
    }, true);
}

function closeScriptViewModal() {
    viewedScriptReqId = "";
    var bg = document.getElementById("script_view_modal_bg");
    var box = document.getElementById("script_view_modal");
    if (bg) bg.style.display = "none";
    if (box) box.style.display = "none";
}

function copyViewedScript() {
    var copyMsg = document.getElementById("script_view_copy_msg");
    var text = viewedScriptRaw || "";
    if (!text) return;

    function showCopied(ok) {
        if (!copyMsg) return;
        copyMsg.style.color = ok ? "#98FB98" : "#FFCC00";
        copyMsg.textContent = ok ? t("script_view_copied") : t("script_view_copy_fail");
        setTimeout(function() {
            if (copyMsg) copyMsg.textContent = "";
        }, 2500);
    }

    if (navigator.clipboard && navigator.clipboard.writeText) {
        navigator.clipboard.writeText(text).then(function() {
            showCopied(true);
        }, function() {
            showCopied(false);
        });
        return;
    }

    var tmp = document.createElement("textarea");
    tmp.value = text;
    tmp.style.position = "fixed";
    tmp.style.left = "-9999px";
    document.body.appendChild(tmp);
    tmp.select();
    var ok = false;
    try { ok = document.execCommand("copy"); } catch (e) { ok = false; }
    document.body.removeChild(tmp);
    showCopied(ok);
}

function populateDiscoveredScriptsSelect() {
    var sel = document.getElementById("modal_discovered_script");
    if (!sel) return;
    var firstOpt = sel.options[0];
    sel.innerHTML = "";
    if (firstOpt) {
        firstOpt.textContent = t("opt_select_script");
        sel.appendChild(firstOpt);
    }
    for (var i = 0; i < discoveredScripts.length; i++) {
        var s = discoveredScripts[i];
        var opt = document.createElement("option");
        opt.value = s.path;
        opt.textContent = s.path + (s.executable ? "" : " (non-exec)");
        sel.appendChild(opt);
    }
}

function onDiscoveredScriptSelect() {
    var sel = document.getElementById("modal_discovered_script");
    var cmdEl = document.getElementById("modal_task_command");
    var nameEl = document.getElementById("modal_task_name");
    if (!sel || !sel.value) return;
    clearStagedScript(true);
    if (cmdEl) cmdEl.value = sel.value;
    if (nameEl && !nameEl.value.trim()) {
        nameEl.value = sel.value.split("/").pop();
    }
}

function fillCommandPreset(cmd, nameKey) {
    var cmdEl = document.getElementById("modal_task_command");
    var nameEl = document.getElementById("modal_task_name");
    clearStagedScript(true);
    if (cmdEl) cmdEl.value = cmd;
    if (nameEl && !nameEl.value.trim() && nameKey) {
        nameEl.value = t(nameKey);
    }
}

function openTaskModal(idx) {
    populateBuilderSelects();
    populateDiscoveredScriptsSelect();
    setModalSaveBusy(false);
    clearStagedScript(true);
    editingTaskIndex = idx;

    var titleEl = document.getElementById("modal_task_title");
    var nameEl = document.getElementById("modal_task_name");
    var enEl = document.getElementById("modal_task_enabled");
    var cmdEl = document.getElementById("modal_task_command");
    var scrEl = document.getElementById("modal_discovered_script");
    if (scrEl) scrEl.value = "";

    var cronExpr = "30 4 * * *";
    if (idx >= 0 && idx < managedTasks.length) {
        var task = managedTasks[idx];
        if (titleEl) titleEl.textContent = t("modal_edit_title");
        if (nameEl) nameEl.value = task.name || "";
        if (enEl) enEl.checked = (Number(task.enabled) === 1 || task.enabled === true);
        if (cmdEl) cmdEl.value = task.command || "";
        cronExpr = task.cron || "30 4 * * *";
    } else {
        if (titleEl) titleEl.textContent = t("modal_add_title");
        if (nameEl) nameEl.value = "";
        if (enEl) enEl.checked = true;
        if (cmdEl) cmdEl.value = "";
    }

    setRawFieldsFromExpr(cronExpr);
    if (tryLoadCronIntoVisual(cronExpr)) {
        currentSchedMode = "visual";
    } else {
        currentSchedMode = "raw";
    }
    document.getElementById("sched_mode_visual").checked = (currentSchedMode === "visual");
    document.getElementById("sched_mode_raw").checked = (currentSchedMode === "raw");
    updateVisualVisibility();
    updateSchedulePreview();

    document.getElementById("task_modal_bg").style.display = "block";
    document.getElementById("task_modal").style.display = "block";
    if (nameEl) nameEl.focus();
}

function closeTaskModal() {
    if (isModalSaving) return;
    clearStagedScript(true);
    document.getElementById("task_modal_bg").style.display = "none";
    document.getElementById("task_modal").style.display = "none";
    hideHint();
}

function generateTaskId(name) {
    var base = String(name || "task").toLowerCase().replace(/[^a-z0-9_]+/g, "_").replace(/^_+|_+$/g, "");
    if (!base) base = "task";
    base = base.substring(0, 18);
    var candidate = base;
    var suffix = 1;
    var exists = function(id) {
        for (var i = 0; i < managedTasks.length; i++) {
            if (managedTasks[i].id === id) return true;
        }
        return false;
    };
    while (exists(candidate)) {
        suffix++;
        candidate = base + "_" + suffix;
    }
    return candidate;
}

function saveTaskFromModal() {
    if (isModalSaving) return;
    var nameEl = document.getElementById("modal_task_name");
    var enEl = document.getElementById("modal_task_enabled");
    var cmdEl = document.getElementById("modal_task_command");

    if (currentSchedMode === "visual" && document.getElementById("vis_freq").value === "weekly") {
        var chks = document.querySelectorAll(".vis-wd");
        var anyWd = false;
        for (var i = 0; i < chks.length; i++) {
            if (chks[i].checked) { anyWd = true; break; }
        }
        if (!anyWd) {
            alert(t("err_select_wd"));
            return;
        }
    }

    var cron = getModalCronExpr().replace(/\s+/g, " ").trim();
    if (!isValidCronExpr(cron)) {
        alert(t("err_invalid_cron"));
        return;
    }

    var cmd = cmdEl ? cmdEl.value.replace(/[\r\n]/g, " ").trim() : "";
    if (!cmd) {
        alert(t("err_empty_cmd"));
        if (cmdEl) cmdEl.focus();
        return;
    }

    var name = nameEl ? nameEl.value.replace(/[\r\n\t]/g, " ").trim().substring(0, 64) : "";
    if (!name) {
        name = cmd.split(" ")[0].split("/").pop().substring(0, 32) || "Task";
    }
    var enabled = (enEl && enEl.checked) ? 1 : 0;

    function commitTaskAndClose(finalCmd) {
        if (editingTaskIndex >= 0 && editingTaskIndex < managedTasks.length) {
            managedTasks[editingTaskIndex].name = name;
            managedTasks[editingTaskIndex].enabled = enabled;
            managedTasks[editingTaskIndex].cron = cron;
            managedTasks[editingTaskIndex].command = finalCmd;
        } else {
            managedTasks.push({
                id: generateTaskId(name),
                enabled: enabled,
                name: name,
                cron: cron,
                command: finalCmd
            });
        }

        setModalSaveBusy(false);
        stagedScript = null;
        document.getElementById("task_modal_bg").style.display = "none";
        document.getElementById("task_modal").style.display = "none";
        hideHint();
        renderManagedTasksTable();
        saveAndApplySilent();
    }

    if (stagedScript) {
        var nameCheck = validateScriptFilename(stagedScript.targetName);
        if (!nameCheck.ok) {
            alert(nameCheck.error);
            return;
        }
        if (stagedScript.clientError) {
            alert(stagedScript.clientError);
            return;
        }
        if (stagedScript.routerState === "checking") {
            alert(t("upload_err_wait_check"));
            return;
        }
        if (stagedScript.routerState === "error") {
            alert(stagedScript.routerError || t("upload_valid_err"));
            return;
        }

        var targetPath = "/jffs/scripts/" + stagedScript.targetName;
        var hasConflict = isDiscoveredScriptName(stagedScript.targetName) || stagedScript.routerExists;
        if (hasConflict) {
            if (!confirm(t("confirm_script_overwrite", { path: targetPath }))) {
                return;
            }
        }

        setModalSaveBusy(true);
        saveStagedScriptToRouter(stagedScript, hasConflict, function() {
            commitTaskAndClose(cmd);
        }, function(errRes) {
            setModalSaveBusy(false);
            if (stagedScript) {
                if (errRes && errRes.code === "exists") {
                    stagedScript.routerExists = true;
                }
                stagedScript.routerError = (errRes && errRes.error) ? errRes.error : t("upload_valid_err");
                renderStagedScriptCard();
            }
            alert((errRes && errRes.error) ? errRes.error : t("upload_valid_err"));
        });
        return;
    }

    commitTaskAndClose(cmd);
}

/* ============================================================================
 * 7. Table Rendering, Drag-and-Drop & Instant Silent Sync
 * ============================================================================ */
function setSavingIndicator(active) {
    var ind = document.getElementById("ui_saving_indicator");
    if (ind) ind.style.display = active ? "inline-block" : "none";
}

function onGlobalEnableChange() {
    saveAndApplySilent();
}

function onTaskToggleMouseOver(img, isEnabled) {
    if (!img) return;
    img.src = isEnabled ? "/images/New_ui/enable_hover.svg" : "/images/New_ui/disable_hover.svg";
}

function onTaskToggleMouseOut(img, isEnabled) {
    if (!img) return;
    img.src = isEnabled ? "/images/New_ui/enable.svg" : "/images/New_ui/disable.svg";
}

function onTaskDragStart(idx, ev) {
    dragSrcIndex = idx;
    if (ev && ev.dataTransfer) {
        ev.dataTransfer.effectAllowed = "move";
        try { ev.dataTransfer.setData("text/plain", String(idx)); } catch (e) {}
    }
    if (ev && ev.currentTarget && ev.currentTarget.classList) {
        ev.currentTarget.classList.add("dragging");
    }
}

function onTaskDragOver(idx, ev) {
    if (ev && ev.preventDefault) ev.preventDefault();
    if (ev && ev.dataTransfer) ev.dataTransfer.dropEffect = "move";
    if (dragSrcIndex !== null && dragSrcIndex !== idx && ev && ev.currentTarget && ev.currentTarget.classList) {
        ev.currentTarget.classList.add("drag-over");
    }
    return false;
}

function onTaskDragLeave(ev) {
    if (ev && ev.currentTarget && ev.currentTarget.classList) {
        ev.currentTarget.classList.remove("drag-over");
    }
}

function onTaskDrop(idx, ev) {
    if (ev && ev.stopPropagation) ev.stopPropagation();
    if (ev && ev.preventDefault) ev.preventDefault();
    if (dragSrcIndex !== null && dragSrcIndex !== idx && dragSrcIndex >= 0 && dragSrcIndex < managedTasks.length) {
        var moved = managedTasks.splice(dragSrcIndex, 1)[0];
        managedTasks.splice(idx, 0, moved);
        dragSrcIndex = null;
        renderManagedTasksTable();
        saveAndApplySilent();
        return false;
    }
    dragSrcIndex = null;
    return false;
}

function onTaskDragEnd() {
    dragSrcIndex = null;
    var rows = document.querySelectorAll(".sched-task-row");
    for (var i = 0; i < rows.length; i++) {
        rows[i].classList.remove("dragging");
        rows[i].classList.remove("drag-over");
    }
}

function renderStatusHeader() {
    var crondEl = document.getElementById("ui_crond_badge");
    if (crondEl) {
        if (routerStatus.crond_running) {
            crondEl.className = "sched-status-pill sched-pill-ok";
            crondEl.textContent = t("crond_running_fmt", { pid: routerStatus.crond_pid || "?" });
        } else {
            crondEl.className = "sched-status-pill sched-pill-err";
            crondEl.textContent = t("crond_stopped");
        }
    }

    var timeEl = document.getElementById("ui_router_time");
    if (timeEl) {
        timeEl.textContent = routerStatus.router_time ? t("router_time_fmt", { time: routerStatus.router_time }) : "";
    }

    var cntEl = document.getElementById("ui_task_counters");
    if (cntEl) {
        cntEl.textContent = t("counters_fmt", {
            m_active: routerStatus.managed_active_count || 0,
            m_total: routerStatus.managed_count || managedTasks.length,
            ext: routerStatus.external_count || externalJobs.length
        });
    }
}

function renderManagedTasksTable() {
    var tbody = document.getElementById("managed_tasks_tbody");
    if (!tbody) return;
    tbody.innerHTML = "";

    if (!managedTasks || managedTasks.length === 0) {
        var trE = document.createElement("tr");
        trE.innerHTML = '<td colspan="6" style="color:#FFCC00; text-align:center;">' + escapeHtml(t("tasks_empty")) + '</td>';
        tbody.appendChild(trE);
        return;
    }

    for (var i = 0; i < managedTasks.length; i++) {
        (function(idx) {
            var task = managedTasks[idx];
            var isEn = (Number(task.enabled) === 1 || task.enabled === true);
            var isSynced = !!activeManagedIds[task.id] && Number(routerStatus.enabled) === 1;
            var dotCls = isSynced ? "sched-dot sched-dot-on" : "sched-dot sched-dot-off";
            var dotTitle = isSynced ? t("status_synced") : t("status_unsynced");

            var tr = document.createElement("tr");
            tr.className = "sched-task-row";
            tr.setAttribute("draggable", "true");
            tr.ondragstart = function(ev) { onTaskDragStart(idx, ev); };
            tr.ondragover = function(ev) { return onTaskDragOver(idx, ev); };
            tr.ondragleave = function(ev) { onTaskDragLeave(ev); };
            tr.ondrop = function(ev) { return onTaskDrop(idx, ev); };
            tr.ondragend = function() { onTaskDragEnd(); };

            var tdEn = document.createElement("td");
            tdEn.style.width = "11%";
            tdEn.style.textAlign = "center";
            tdEn.style.whiteSpace = "nowrap";

            var dragSpan = document.createElement("span");
            dragSpan.className = "sched-drag-handle";
            dragSpan.innerHTML = "&#8942;&#8942;";
            tdEn.appendChild(dragSpan);

            var imgToggle = document.createElement("img");
            imgToggle.className = "sched-toggle-img";
            if (togglingRowIndex === idx) {
                imgToggle.src = "/images/InternetScan.gif";
            } else {
                imgToggle.src = isEn ? "/images/New_ui/enable.svg" : "/images/New_ui/disable.svg";
                imgToggle.setAttribute("data-hint", "hint_row_toggle");
                imgToggle.setAttribute("data-hint-trigger", "hover");
                imgToggle.onmouseover = function() { onTaskToggleMouseOver(this, isEn); };
                imgToggle.onmouseout = function() { onTaskToggleMouseOut(this, isEn); };
                imgToggle.onclick = function() { toggleTaskEnabled(idx); };
            }
            tdEn.appendChild(imgToggle);
            tr.appendChild(tdEn);

            var tdName = document.createElement("td");
            tdName.style.width = "20%";
            tdName.className = "sched-name-cell";
            tdName.innerHTML = '<span class="' + dotCls + '" title="' + escapeHtml(dotTitle) + '"></span><span>' + escapeHtml(task.name || task.id) + '</span>';
            tr.appendChild(tdName);

            var tdSched = document.createElement("td");
            tdSched.style.width = "23%";
            tdSched.className = "sched-sched-cell";
            tdSched.innerHTML = '<div>' + escapeHtml(describeCron(task.cron)) + '</div><div class="sched-cron-pill">' + escapeHtml(task.cron) + '</div>';
            tr.appendChild(tdSched);

            var tdCmd = document.createElement("td");
            tdCmd.style.width = "22%";
            tdCmd.className = "sched-cmd-cell";
            tdCmd.title = task.command || "";
            var cmdTextDiv = document.createElement("div");
            cmdTextDiv.textContent = task.command || "";
            tdCmd.appendChild(cmdTextDiv);
            var scriptName = extractTaskJffsScriptName(task.command);
            if (scriptName) {
                var btnView = document.createElement("input");
                btnView.type = "button";
                btnView.className = "button_gen sched-btn-sm sched-view-code-btn";
                btnView.value = t("btn_view_script");
                btnView.title = "/jffs/scripts/" + scriptName;
                btnView.onclick = (function(sn) {
                    return function() { openScriptViewModal(sn); };
                })(scriptName);
                tdCmd.appendChild(btnView);
            }
            tr.appendChild(tdCmd);

            var tdRun = document.createElement("td");
            tdRun.style.width = "12%";
            tdRun.style.textAlign = "center";
            var btnRun = document.createElement("input");
            btnRun.type = "button";
            btnRun.className = "button_gen sched-run-btn";
            btnRun.value = t("btn_run_now");
            btnRun.title = t("act_run_title");
            btnRun.onclick = function() { runTaskNow(idx); };
            tdRun.appendChild(btnRun);
            tr.appendChild(tdRun);

            var tdAct = document.createElement("td");
            tdAct.style.width = "12%";
            tdAct.style.textAlign = "center";
            tdAct.style.whiteSpace = "nowrap";

            var btnEdit = document.createElement("input");
            btnEdit.type = "button";
            btnEdit.className = "edit_btn sched-icon-btn";
            btnEdit.value = "";
            btnEdit.title = t("act_edit_title");
            btnEdit.onclick = function() { openTaskModal(idx); };
            tdAct.appendChild(btnEdit);

            var btnDel = document.createElement("input");
            btnDel.type = "button";
            btnDel.className = "remove_btn sched-icon-btn";
            btnDel.value = "";
            btnDel.title = t("act_del_title");
            btnDel.onclick = function() { deleteTask(idx); };
            tdAct.appendChild(btnDel);

            tr.appendChild(tdAct);
            tbody.appendChild(tr);
        })(i);
    }
}

function toggleTaskEnabled(idx) {
    if (idx < 0 || idx >= managedTasks.length) return;
    hideHint();
    managedTasks[idx].enabled = (Number(managedTasks[idx].enabled) === 1 || managedTasks[idx].enabled === true) ? 0 : 1;
    togglingRowIndex = idx;
    renderManagedTasksTable();
    saveAndApplySilent();
}

function deleteTask(idx) {
    if (idx < 0 || idx >= managedTasks.length) return;
    var task = managedTasks[idx];
    var name = task.name || task.id;
    if (!confirm(t("confirm_delete_task", { name: name }))) return;

    var scriptName = extractTaskJffsScriptName(task.command);
    var deleteScriptToo = false;
    if (scriptName && isDiscoveredScriptName(scriptName) && !isScriptUsedElsewhere("/jffs/scripts/" + scriptName, idx)) {
        deleteScriptToo = confirm(t("confirm_delete_script_file", { path: "/jffs/scripts/" + scriptName }));
    }

    managedTasks.splice(idx, 1);
    renderManagedTasksTable();
    saveAndApplySilent(function() {
        if (deleteScriptToo) {
            deleteScriptFromRouter(scriptName);
        }
    });
}

function renderExternalJobsTable() {
    var tbody = document.getElementById("external_jobs_tbody");
    if (!tbody) return;
    tbody.innerHTML = "";

    if (!externalJobs || externalJobs.length === 0) {
        var trE = document.createElement("tr");
        trE.innerHTML = '<td colspan="3" style="color:#FFCC00; text-align:center;">' + escapeHtml(t("ext_empty")) + '</td>';
        tbody.appendChild(trE);
        return;
    }

    for (var i = 0; i < externalJobs.length; i++) {
        var job = externalJobs[i];
        var tr = document.createElement("tr");
        tr.innerHTML =
            '<td width="22%" class="sched-name-cell">' +
                '<span class="sched-cron-pill">' + escapeHtml(job.id || "—") + '</span>' +
            '</td>' +
            '<td width="28%" class="sched-sched-cell">' +
                '<div>' + escapeHtml(describeCron(job.cron)) + '</div>' +
                '<div class="sched-cron-pill">' + escapeHtml(job.cron) + '</div>' +
            '</td>' +
            '<td width="50%" class="sched-cmd-cell">' + escapeHtml(job.command || "") + '</td>';
        tbody.appendChild(tr);
    }
}

function renderSyslogOutput() {
    var area = document.getElementById("syslog_textarea");
    var noteEl = document.getElementById("ui_crond_quiet_note");
    var filterEl = document.getElementById("syslog_filter_input");
    if (noteEl) {
        noteEl.textContent = syslogData.crond_quiet ? t("crond_quiet_note") : "";
        noteEl.style.display = syslogData.crond_quiet ? "block" : "none";
    }
    if (!area) return;

    var q = filterEl ? filterEl.value.trim().toLowerCase() : "";
    var rawLines = Array.isArray(syslogData.lines) ? syslogData.lines : [];
    var filtered = [];
    for (var i = 0; i < rawLines.length; i++) {
        if (!q || String(rawLines[i]).toLowerCase().indexOf(q) !== -1) {
            filtered.push(rawLines[i]);
        }
    }
    area.value = filtered.length > 0 ? filtered.join("\n") : t("syslog_empty");
    area.scrollTop = area.scrollHeight;
}

/* ============================================================================
 * 8. Asuswrt-Merlin RPC Engine (Silent vs Reloading)
 * ============================================================================ */
var xhrReqSeq = 0;

function xhrGet(url, callback) {
    try {
        var xhr = new XMLHttpRequest();
        xhr.open("GET", url + (url.indexOf("?") === -1 ? "?" : "&") + "_=" + Date.now() + "_" + (++xhrReqSeq), true);
        xhr.onreadystatechange = function() {
            if (xhr.readyState === 4) {
                if (xhr.responseText && xhr.responseText.indexOf("Main_Login.asp") !== -1) {
                    top.location.href = "/Main_Login.asp";
                    return;
                }
                if (xhr.status >= 200 && xhr.status < 300) {
                    callback(null, xhr.responseText);
                } else {
                    callback(new Error("HTTP " + xhr.status), null);
                }
            }
        };
        xhr.send(null);
    } catch (e) {
        callback(e, null);
    }
}

function fetchCustomSettingsBase(callback) {
    xhrGet("/user/scheduler_cs.htm", function(err, text) {
        if (!err && text) {
            var m = text.match(/SCHEDCS([\s\S]*?)SCHEDCS/);
            if (m && m[1]) {
                try {
                    var obj = JSON.parse(m[1]);
                    if (obj && typeof obj === "object") {
                        callback(obj);
                        return;
                    }
                } catch (e) {}
            }
        }
        callback({});
    });
}

function submitViaMerlinApi(actionScript, actionWait, transientKeys, onComplete, isSilent) {
    authStartTs = Date.now();
    fetchCustomSettingsBase(function(baseObj) {
        var keys = Object.keys(baseObj);
        for (var i = 0; i < keys.length; i++) {
            if (keys[i].indexOf("scheduler_") === 0) {
                delete baseObj[keys[i]];
            }
        }
        if (transientKeys) {
            var tKeys = Object.keys(transientKeys);
            for (var j = 0; j < tKeys.length; j++) {
                baseObj[tKeys[j]] = transientKeys[tKeys[j]];
            }
        }

        var form = document.getElementById("scheduler_form");
        var amngInput = document.getElementById("amng_custom");
        if (form && amngInput) {
            amngInput.value = JSON.stringify(baseObj);
            form.action = "/start_apply.htm";
            form.action_script.value = actionScript;

            if (isSilent) {
                if (form.flag) form.flag.value = "background";
                form.action_wait.value = "0";

                var fr = document.getElementById("hidden_frame");
                var finished = false;
                var fallbackTimer = null;
                function finishSilent(ok) {
                    if (finished) return;
                    finished = true;
                    if (fallbackTimer) clearTimeout(fallbackTimer);
                    if (fr) {
                        try { fr.removeEventListener("load", onFrameLoad); } catch (e) {}
                    }
                    if (typeof onComplete === "function") {
                        onComplete(ok);
                    }
                }
                function onFrameLoad() {
                    finishSilent(true);
                }
                if (fr) {
                    fr.addEventListener("load", onFrameLoad);
                }
                fallbackTimer = setTimeout(function() {
                    finishSilent(false);
                }, 5000);

                try { form.submit(); } catch (e) { finishSilent(false); }
                return;
            } else {
                if (form.flag) form.flag.value = "";
                form.action_wait.value = String(actionWait || 2);
                if (typeof showLoading === "function") {
                    try { showLoading(); } catch (e) {}
                }
                try { form.submit(); } catch (e) {}
            }
        }

        setTimeout(function() {
            if (typeof onComplete === "function") {
                onComplete();
            }
        }, (actionWait || 1) * 1000 + 350);
    });
}

function applyParsedStatus(parsed) {
    if (!parsed || typeof parsed !== "object") return;
    if (parsed.version && isNewerVersion(ADDON_VERSION, parsed.version)) {
        parsed.version = ADDON_VERSION;
        if (!statusVersionSynced) {
            statusVersionSynced = true;
            submitViaMerlinApi("scheduler_refresh", 0, {}, null, true);
        }
    }
    routerStatus = parsed;
    syncFormWithStatus();
}

function loadRouterStatus(callback) {
    xhrGet("/user/scheduler_status.htm", function(err, text) {
        if (!err && text) {
            try {
                var parsed = JSON.parse(text);
                applyParsedStatus(parsed);
            } catch (e) {}
        }
        if (typeof callback === "function") callback();
    });
}

function pollStatusForToken(expectedTok, maxAttempts, intervalMs, onMatch, onTimeout) {
    var attempts = 0;
    var done = false;
    var pollTimer = null;

    function tick() {
        if (done) return;
        attempts++;
        xhrGet("/user/scheduler_status.htm", function(err, text) {
            if (done) return;
            if (!err && text) {
                try {
                    var parsed = JSON.parse(text);
                    if (parsed && typeof parsed === "object" && parsed.save_tok === expectedTok) {
                        done = true;
                        if (pollTimer) clearInterval(pollTimer);
                        if (typeof onMatch === "function") {
                            onMatch(parsed);
                        } else {
                            applyParsedStatus(parsed);
                        }
                        return;
                    }
                } catch (e) {}
            }
            if (attempts >= maxAttempts) {
                done = true;
                if (pollTimer) clearInterval(pollTimer);
                if (typeof onTimeout === "function") onTimeout();
            }
        });
    }

    pollTimer = setInterval(tick, intervalMs || 300);
    tick();
}

function loadSyslogStatus(callback) {
    xhrGet("/user/scheduler_syslog.htm", function(err, text) {
        if (!err && text) {
            try {
                var parsed = JSON.parse(text);
                if (parsed && typeof parsed === "object") {
                    syslogData = parsed;
                    renderSyslogOutput();
                }
            } catch (e) {}
        }
        if (typeof callback === "function") callback();
    });
}

function refreshAllFromRouter() {
    var refTok = "r_" + Date.now() + "_" + (++xhrReqSeq);
    submitViaMerlinApi("scheduler_refresh", 0, {
        scheduler_save_tok: refTok
    }, function() {
        pollStatusForToken(refTok, 20, 300, function(parsed) {
            togglingRowIndex = -1;
            applyParsedStatus(parsed);
            loadSyslogStatus();
        }, function() {
            loadRouterStatus();
            loadSyslogStatus();
        });
    }, true);
}

function syncFormWithStatus() {
    var en1 = document.getElementById("sched_enable_1");
    var en0 = document.getElementById("sched_enable_0");
    if (en1 && en0) {
        if (Number(routerStatus.enabled) === 1) en1.checked = true;
        else en0.checked = true;
    }

    var verEl = document.getElementById("ui_current_version");
    if (verEl && routerStatus.version) {
        verEl.textContent = "v" + routerStatus.version;
    }

    activeManagedIds = {};
    if (Array.isArray(routerStatus.active_managed_ids)) {
        for (var a = 0; a < routerStatus.active_managed_ids.length; a++) {
            activeManagedIds[routerStatus.active_managed_ids[a]] = true;
        }
    }

    if (Array.isArray(routerStatus.tasks)) {
        managedTasks = [];
        for (var i = 0; i < routerStatus.tasks.length; i++) {
            var item = routerStatus.tasks[i];
            if (item && typeof item === "object" && item.command) {
                managedTasks.push({
                    id: String(item.id || ("t" + (i + 1))),
                    enabled: (item.enabled === 0 || item.enabled === false) ? 0 : 1,
                    name: String(item.name || item.id || ("Task " + (i + 1))),
                    cron: String(item.cron || "30 4 * * *"),
                    command: String(item.command)
                });
            }
        }
    }

    externalJobs = Array.isArray(routerStatus.external_jobs) ? routerStatus.external_jobs : [];
    discoveredScripts = Array.isArray(routerStatus.discovered_scripts) ? routerStatus.discovered_scripts : [];

    renderStatusHeader();
    renderManagedTasksTable();
    renderExternalJobsTable();
}

/* ============================================================================
 * 9. Instant Silent Apply, Run Now, Updates, Backup & Reset
 * ============================================================================ */
function saveAndApplySilent(onDone) {
    if (isSavingNow) {
        saveQueued = true;
        return;
    }
    isSavingNow = true;
    setSavingIndicator(true);

    var en1 = document.getElementById("sched_enable_1");
    var enabledVal = (en1 && en1.checked) ? "1" : "0";
    var tasksB64 = utf8ToBase64(JSON.stringify(managedTasks));
    var saveTok = "s_" + Date.now() + "_" + (++xhrReqSeq);

    submitViaMerlinApi("scheduler_apply", 0, {
        scheduler_enable: enabledVal,
        scheduler_tasks_b64: tasksB64,
        scheduler_save_tok: saveTok
    }, function() {
        pollStatusForToken(saveTok, 25, 300, function(parsed) {
            isSavingNow = false;
            togglingRowIndex = -1;
            if (saveQueued) {
                saveQueued = false;
                saveAndApplySilent(onDone);
                return;
            }
            applyParsedStatus(parsed);
            setSavingIndicator(false);
            loadSyslogStatus();
            if (typeof onDone === "function") onDone();
        }, function() {
            isSavingNow = false;
            togglingRowIndex = -1;
            if (saveQueued) {
                saveQueued = false;
                saveAndApplySilent(onDone);
                return;
            }
            renderManagedTasksTable();
            setSavingIndicator(false);
        });
    }, true);
}

function runTaskNow(idx) {
    if (idx < 0 || idx >= managedTasks.length) return;
    var cmd = String(managedTasks[idx].command || "").trim();
    if (!cmd) return;

    if (/\b(reboot|poweroff|halt|shutdown|init\s+[06]|rm\s+-rf\s+\/)\b/i.test(cmd)) {
        if (!confirm(t("confirm_dangerous_run", { cmd: cmd }))) return;
    }

    var reqId = "req_" + Date.now() + "_" + Math.floor(Math.random() * 1000);
    var panel = document.getElementById("run_output_panel");
    var pill = document.getElementById("ui_run_status_pill");
    var meta = document.getElementById("ui_run_meta");
    var cmdLine = document.getElementById("ui_run_cmd_line");
    var outArea = document.getElementById("run_output_textarea");

    if (panel) panel.style.display = "block";
    if (pill) {
        pill.className = "sched-status-pill sched-pill-warn";
        pill.textContent = t("run_status_running");
    }
    if (meta) meta.textContent = "";
    if (cmdLine) cmdLine.textContent = "$ " + cmd;
    if (outArea) outArea.value = t("run_status_running");

    submitViaMerlinApi("scheduler_run", 0, {
        scheduler_run_b64: utf8ToBase64(cmd),
        scheduler_run_req_id: reqId
    }, function() {
        var attempts = 0;
        var pollTimer = setInterval(function() {
            attempts++;
            xhrGet("/user/scheduler_run.htm", function(err, text) {
                if (!err && text) {
                    try {
                        var data = JSON.parse(text);
                        if (data && data.req_id === reqId) {
                            clearInterval(pollTimer);
                            if (data.timed_out) {
                                pill.className = "sched-status-pill sched-pill-warn";
                                pill.textContent = t("run_status_timeout");
                            } else if (Number(data.exit_code) === 0) {
                                pill.className = "sched-status-pill sched-pill-ok";
                                pill.textContent = t("run_status_ok");
                            } else {
                                pill.className = "sched-status-pill sched-pill-err";
                                pill.textContent = t("run_status_err", { rc: data.exit_code });
                            }
                            if (meta) {
                                meta.textContent = (data.timestamp || "") + " | " + (data.time_ms || 0) + " ms";
                            }
                            if (outArea) {
                                outArea.value = (data.output && data.output.length > 0) ? data.output : t("run_empty_out");
                            }
                            loadSyslogStatus();
                            return;
                        }
                    } catch (e) {}
                }
                if (attempts > 65) {
                    clearInterval(pollTimer);
                    if (pill) {
                        pill.className = "sched-status-pill sched-pill-warn";
                        pill.textContent = t("run_status_timeout");
                    }
                }
            });
        }, 500);
    }, true);
}

function clearRunOutput() {
    var panel = document.getElementById("run_output_panel");
    if (panel) panel.style.display = "none";
}

function confirmSurgicalReset() {
    if (!confirm(t("confirm_reset"))) return;
    submitViaMerlinApi("scheduler_reset", 2, {}, function() {
        routerStatus.enabled = 0;
        managedTasks = [];
        activeManagedIds = {};
        loadRouterStatus();
        loadSyslogStatus();
    }, false);
}

function isNewerVersion(remoteVer, localVer) {
    var r = String(remoteVer || "").split(".");
    var l = String(localVer || "").split(".");
    for (var i = 0; i < Math.max(r.length, l.length); i++) {
        var nr = parseInt(r[i] || "0", 10) || 0;
        var nl = parseInt(l[i] || "0", 10) || 0;
        if (nr > nl) return true;
        if (nr < nl) return false;
    }
    return false;
}

function checkAddonUpdate() {
    var statusTxt = document.getElementById("ui_update_status_text");
    var badge = document.getElementById("ui_update_badge");
    var btnUp = document.getElementById("btn_do_update");
    var current = routerStatus.version || "1.2.1";
    if (statusTxt) {
        statusTxt.style.color = "#CCCCCC";
        statusTxt.textContent = t("update_checking");
    }

    function applyCheckResult(latest, isOk) {
        if (isOk && latest) {
            if (isNewerVersion(latest, current)) {
                if (badge) { badge.textContent = "v" + latest; badge.style.display = "inline-block"; }
                if (btnUp) btnUp.style.display = "inline-block";
                if (statusTxt) {
                    statusTxt.style.color = "#98FB98";
                    statusTxt.textContent = t("update_available_fmt") + latest;
                }
            } else {
                if (badge) badge.style.display = "none";
                if (btnUp) btnUp.style.display = "none";
                if (statusTxt) {
                    statusTxt.style.color = "#CCCCCC";
                    statusTxt.textContent = t("update_up_to_date") + " (v" + current + ")";
                }
            }
        } else {
            if (badge) badge.style.display = "none";
            if (btnUp) btnUp.style.display = "none";
            if (statusTxt) {
                statusTxt.style.color = "#FFCC00";
                statusTxt.textContent = t("update_check_failed");
            }
        }
    }

    xhrGet("https://raw.githubusercontent.com/normannskald/asuswrt-merlin-scheduler/main/scheduler.sh", function(err, text) {
        if (!err && text) {
            var m = text.match(/^VERSION="([^"]+)"/m);
            if (m && m[1]) {
                applyCheckResult(m[1], true);
                return;
            }
        }
        submitViaMerlinApi("scheduler_check_update", 0, {}, function() {
            var attempts = 0;
            var pollTimer = setInterval(function() {
                attempts++;
                xhrGet("/user/scheduler_update.htm", function(uErr, uText) {
                    if (!uErr && uText) {
                        try {
                            var uObj = JSON.parse(uText);
                            if (uObj && uObj.status === "ok" && uObj.latest_version) {
                                clearInterval(pollTimer);
                                applyCheckResult(uObj.latest_version, true);
                                return;
                            }
                            if (uObj && uObj.status === "error") {
                                clearInterval(pollTimer);
                                applyCheckResult("", false);
                                return;
                            }
                        } catch (e) {}
                    }
                    if (attempts >= 6) {
                        clearInterval(pollTimer);
                        applyCheckResult("", false);
                    }
                });
            }, 600);
        }, true);
    });
}

function runAddonUpdate() {
    if (!confirm(t("confirm_update"))) return;
    var statusTxt = document.getElementById("ui_update_status_text");
    if (statusTxt) statusTxt.textContent = t("update_in_progress");
    submitViaMerlinApi("scheduler_update", 6, {}, function() {
        window.location.reload();
    }, false);
}

function utf8ByteLength(str) {
    return unescape(encodeURIComponent(String(str || ""))).length;
}

function hasBinaryControlChars(str) {
    var s = String(str || "");
    for (var i = 0; i < s.length; i++) {
        var c = s.charCodeAt(i);
        if (c === 0 || (c < 32 && c !== 9 && c !== 10 && c !== 13)) {
            return true;
        }
    }
    return false;
}

function extractAllTaskJffsScriptNames(tasks) {
    var result = [];
    var seen = {};
    if (!Array.isArray(tasks)) return result;
    var re = /(?:^|[\s'"=;|&])\/jffs\/scripts\/([a-zA-Z0-9][a-zA-Z0-9._-]*)(?=$|[\s'"=;|&])/g;
    for (var i = 0; i < tasks.length; i++) {
        var cmd = tasks[i] && tasks[i].command ? String(tasks[i].command) : "";
        if (!cmd) continue;
        re.lastIndex = 0;
        var m;
        while ((m = re.exec(cmd)) !== null) {
            var fname = m[1];
            if (!fname || fname.indexOf("..") !== -1 || isReservedScriptName(fname)) continue;
            if (!seen[fname]) {
                seen[fname] = true;
                result.push(fname);
            }
        }
    }
    return result;
}

function readScriptFromRouter(scriptName, onDone) {
    var reqId = "bkr_" + Date.now() + "_" + (++xhrReqSeq);
    submitViaMerlinApi("scheduler_sh_read", 0, {
        scheduler_scr_req_id: reqId,
        scheduler_scr_name: scriptName
    }, function() {
        pollScriptResult(reqId, 35, 250, onDone, function() {
            onDone({ ok: false, code: "timeout", error: t("script_view_err_timeout") });
        });
    }, true);
}

function refreshDiscoveredScriptsFromRouter(onDone) {
    var refTok = "bkrf_" + Date.now() + "_" + (++xhrReqSeq);
    submitViaMerlinApi("scheduler_refresh", 0, {
        scheduler_save_tok: refTok
    }, function() {
        pollStatusForToken(refTok, 20, 250, function(parsed) {
            if (parsed && Array.isArray(parsed.discovered_scripts)) {
                discoveredScripts = parsed.discovered_scripts;
            }
            if (typeof onDone === "function") onDone();
        }, function() {
            if (typeof onDone === "function") onDone();
        });
    }, true);
}

function setBackupBusy(mode, busy, statusText) {
    isBackupBusy = !!busy;
    var btnExp = document.getElementById("btn_export_backup");
    var btnImp = document.getElementById("btn_import_backup");
    if (btnExp) btnExp.disabled = isBackupBusy;
    if (btnImp) btnImp.disabled = isBackupBusy;

    var statusId = (mode === "import") ? "ui_backup_import_status" : "ui_backup_export_status";
    var statusEl = document.getElementById(statusId);
    if (statusEl) {
        if (statusText) {
            statusEl.textContent = statusText;
            statusEl.style.color = isBackupBusy ? "#FFCC00" : "#98FB98";
            statusEl.style.display = "block";
        } else {
            statusEl.textContent = "";
            statusEl.style.display = "none";
        }
    }
}

function triggerBackupDownload(backupPayload) {
    var jsonStr = JSON.stringify(backupPayload, null, 2);
    var blob = new Blob([jsonStr], { type: "application/json;charset=utf-8" });
    var url = URL.createObjectURL(blob);
    var a = document.createElement("a");
    var datePart = new Date().toISOString().slice(0, 10);
    a.href = url;
    a.download = "scheduler_backup_" + datePart + ".json";
    document.body.appendChild(a);
    a.click();
    document.body.removeChild(a);
    setTimeout(function() { URL.revokeObjectURL(url); }, 1000);
}

function exportBackupJson() {
    if (isBackupBusy) return;
    var en1 = document.getElementById("sched_enable_1");
    var incEl = document.getElementById("chk_export_include_scripts");
    var includeScripts = !!(incEl && incEl.checked);

    var backupPayload = {
        addon: "asuswrt-merlin-scheduler",
        version: routerStatus.version || "1.2.1",
        exported_at: new Date().toISOString(),
        settings: {
            enabled: (en1 && en1.checked) ? 1 : 0
        },
        tasks: managedTasks
    };

    if (!includeScripts) {
        setBackupBusy("export", false, t("backup_export_done", {
            tasks: managedTasks.length,
            scripts: 0
        }));
        triggerBackupDownload(backupPayload);
        return;
    }

    var candidateNames = extractAllTaskJffsScriptNames(managedTasks);
    var toRead = [];
    var skipped = [];
    for (var i = 0; i < candidateNames.length; i++) {
        var cname = candidateNames[i];
        if (!/\.sh$/i.test(cname)) {
            skipped.push(cname + " (" + t("backup_err_non_sh") + ")");
            continue;
        }
        var vc = validateScriptFilename(cname);
        if (!vc.ok) {
            skipped.push(cname + " (" + vc.error + ")");
            continue;
        }
        toRead.push(cname);
    }

    if (toRead.length === 0) {
        backupPayload.scripts = [];
        setBackupBusy("export", false, t("backup_export_done", {
            tasks: managedTasks.length,
            scripts: 0
        }));
        triggerBackupDownload(backupPayload);
        if (skipped.length > 0) {
            alert(t("backup_export_skipped_alert", {
                included: 0,
                skipped: skipped.join("\n- ")
            }));
        }
        return;
    }

    var exportedScripts = [];
    setBackupBusy("export", true, t("backup_export_reading", {
        cur: 1,
        total: toRead.length,
        name: toRead[0]
    }));

    function readNext(idx) {
        if (idx >= toRead.length) {
            backupPayload.scripts = exportedScripts;
            setBackupBusy("export", false, t("backup_export_done", {
                tasks: managedTasks.length,
                scripts: exportedScripts.length
            }));
            triggerBackupDownload(backupPayload);
            if (skipped.length > 0) {
                alert(t("backup_export_skipped_alert", {
                    included: exportedScripts.length,
                    skipped: skipped.join("\n- ")
                }));
            }
            return;
        }

        var fname = toRead[idx];
        setBackupBusy("export", true, t("backup_export_reading", {
            cur: idx + 1,
            total: toRead.length,
            name: fname
        }));

        readScriptFromRouter(fname, function(res) {
            if (!res || !res.ok) {
                skipped.push(fname + " (" + ((res && (res.error || res.code)) || t("upload_valid_err")) + ")");
                readNext(idx + 1);
                return;
            }
            if (res.truncated || Number(res.size || 0) > SCRIPT_MAX_BYTES) {
                skipped.push(fname + " (" + t("upload_err_too_large", {
                    size: formatBytesHuman(res.size || SCRIPT_MAX_BYTES),
                    max: formatBytesHuman(SCRIPT_MAX_BYTES)
                }) + ")");
                readNext(idx + 1);
                return;
            }
            var contentLf = String(res.content || "").replace(/\r\n/g, "\n").replace(/\r/g, "\n");
            if (!contentLf.trim()) {
                skipped.push(fname + " (" + t("upload_err_empty") + ")");
                readNext(idx + 1);
                return;
            }
            if (hasBinaryControlChars(contentLf)) {
                skipped.push(fname + " (" + t("upload_err_binary") + ")");
                readNext(idx + 1);
                return;
            }
            if (contentLf.slice(-1) !== "\n" && utf8ByteLength(contentLf + "\n") <= SCRIPT_MAX_BYTES) {
                contentLf = contentLf + "\n";
            }
            var byteLen = utf8ByteLength(contentLf);
            if (byteLen > SCRIPT_MAX_BYTES) {
                skipped.push(fname + " (" + t("upload_err_too_large", {
                    size: formatBytesHuman(byteLen),
                    max: formatBytesHuman(SCRIPT_MAX_BYTES)
                }) + ")");
                readNext(idx + 1);
                return;
            }
            exportedScripts.push({
                name: fname,
                content: contentLf
            });
            readNext(idx + 1);
        });
    }

    readNext(0);
}

function uploadRestoreFile() {
    if (isBackupBusy) return;
    var fileInput = document.getElementById("backup_restore_file");
    if (!fileInput || !fileInput.files || fileInput.files.length === 0) {
        alert(t("err_select_file"));
        return;
    }
    var file = fileInput.files[0];
    var reader = new FileReader();
    reader.onload = function(ev) {
        try {
            var data = JSON.parse(ev.target.result);
            validateAndApplyRestore(data);
        } catch (e) {
            alert(t("import_invalid_json"));
        }
        fileInput.value = "";
    };
    reader.readAsText(file, "UTF-8");
}

function validateAndApplyRestore(data) {
    if (isBackupBusy) return;
    if (!data || typeof data !== "object" || (data.addon !== "asuswrt-merlin-scheduler" && !Array.isArray(data.tasks))) {
        alert(t("import_invalid_json"));
        return;
    }
    var s = data.settings || {};
    var enVal = (s.enabled === 0 || s.enabled === false) ? 0 : 1;

    var rawTasks = Array.isArray(data.tasks) ? data.tasks : [];
    var restored = [];
    for (var i = 0; i < rawTasks.length && restored.length < 128; i++) {
        var r = rawTasks[i];
        if (!r || typeof r !== "object" || !r.command || !isValidCronExpr(r.cron)) continue;
        restored.push({
            id: String(r.id || ("t" + (restored.length + 1))).replace(/[^a-zA-Z0-9_]/g, "") || ("t" + (restored.length + 1)),
            enabled: (r.enabled === 0 || r.enabled === false) ? 0 : 1,
            name: String(r.name || r.id || ("Task " + (restored.length + 1))).substring(0, 64),
            cron: String(r.cron).replace(/\s+/g, " ").trim(),
            command: String(r.command).replace(/[\r\n]/g, " ").trim().substring(0, 512)
        });
    }

    function applySettingsAndTasks(callback) {
        var en1 = document.getElementById("sched_enable_1");
        var en0 = document.getElementById("sched_enable_0");
        if (en1 && en0) {
            en1.checked = (enVal === 1);
            en0.checked = (enVal === 0);
        }
        managedTasks = restored;
        renderManagedTasksTable();
        saveAndApplySilent(callback);
    }

    var rawScripts = Array.isArray(data.scripts) ? data.scripts : [];
    if (rawScripts.length === 0) {
        setBackupBusy("import", false, "");
        applySettingsAndTasks(function() {
            alert(t("import_success"));
        });
        return;
    }

    var validScripts = [];
    var failedReport = [];
    var seenNames = {};
    for (var j = 0; j < rawScripts.length && j < 64; j++) {
        var item = rawScripts[j];
        if (!item || typeof item !== "object" || typeof item.name !== "string" || typeof item.content !== "string") {
            failedReport.push("#" + (j + 1) + " (" + t("backup_err_invalid_entry") + ")");
            continue;
        }
        var sName = item.name.trim();
        var nc = validateScriptFilename(sName);
        if (!nc.ok) {
            failedReport.push((sName || ("#" + (j + 1))) + " (" + nc.error + ")");
            continue;
        }
        if (seenNames[sName]) {
            failedReport.push(sName + " (" + t("backup_err_duplicate") + ")");
            continue;
        }
        seenNames[sName] = true;

        var rawContent = item.content;
        if (rawContent.charCodeAt(0) === 0xFEFF) {
            rawContent = rawContent.slice(1);
        }
        var contentLf = rawContent.replace(/\r\n/g, "\n").replace(/\r/g, "\n");
        if (!contentLf.trim()) {
            failedReport.push(sName + " (" + t("upload_err_empty") + ")");
            continue;
        }
        if (hasBinaryControlChars(contentLf)) {
            failedReport.push(sName + " (" + t("upload_err_binary") + ")");
            continue;
        }
        if (contentLf.slice(-1) !== "\n" && utf8ByteLength(contentLf + "\n") <= SCRIPT_MAX_BYTES) {
            contentLf = contentLf + "\n";
        }
        var sBytes = utf8ByteLength(contentLf);
        if (sBytes > SCRIPT_MAX_BYTES) {
            failedReport.push(sName + " (" + t("upload_err_too_large", {
                size: formatBytesHuman(sBytes),
                max: formatBytesHuman(SCRIPT_MAX_BYTES)
            }) + ")");
            continue;
        }
        validScripts.push({
            name: sName,
            contentLf: contentLf
        });
    }

    function applyTasksAndFinish(restoredNames, skippedExistingNames, failedList) {
        var skippedTotal = skippedExistingNames.length + failedList.length;
        setBackupBusy("import", false, t("import_status_summary", {
            tasks: restored.length,
            restored: restoredNames.length,
            skipped: skippedTotal
        }));

        var parts = [t("import_report_header")];
        if (restoredNames.length > 0) {
            parts.push(t("import_report_restored", {
                count: restoredNames.length,
                list: restoredNames.join("\n- ")
            }));
        }
        if (skippedExistingNames.length > 0) {
            parts.push(t("import_report_skipped_existing", {
                count: skippedExistingNames.length,
                list: skippedExistingNames.join("\n- ")
            }));
        }
        if (failedList.length > 0) {
            parts.push(t("import_report_failed", {
                count: failedList.length,
                list: failedList.join("\n- ")
            }));
        }
        var reportText = parts.join("\n\n");

        applySettingsAndTasks(function() {
            alert(reportText);
        });
    }

    if (validScripts.length === 0) {
        applyTasksAndFinish([], [], failedReport);
        return;
    }

    var validNames = [];
    for (var v = 0; v < validScripts.length; v++) {
        validNames.push(validScripts[v].name);
    }

    if (!confirm(t("confirm_import_scripts", {
        count: validScripts.length,
        list: validNames.join(", ")
    }))) {
        setBackupBusy("import", false, "");
        applySettingsAndTasks(function() {
            alert(t("import_success"));
        });
        return;
    }

    setBackupBusy("import", true, t("backup_import_checking"));
    refreshDiscoveredScriptsFromRouter(function() {
        var conflicts = [];
        for (var c = 0; c < validScripts.length; c++) {
            if (isDiscoveredScriptName(validScripts[c].name)) {
                conflicts.push("/jffs/scripts/" + validScripts[c].name);
            }
        }

        var overwriteExisting = false;
        if (conflicts.length > 0) {
            overwriteExisting = confirm(t("confirm_import_overwrite", {
                count: conflicts.length,
                list: conflicts.join("\n")
            }));
        }

        var restoredNames = [];
        var skippedExistingNames = [];

        function writeNext(idx) {
            if (idx >= validScripts.length) {
                applyTasksAndFinish(restoredNames, skippedExistingNames, failedReport);
                return;
            }
            var sc = validScripts[idx];
            if (!overwriteExisting && isDiscoveredScriptName(sc.name)) {
                skippedExistingNames.push(sc.name);
                writeNext(idx + 1);
                return;
            }

            setBackupBusy("import", true, t("backup_import_writing", {
                cur: idx + 1,
                total: validScripts.length,
                name: sc.name
            }));

            saveStagedScriptToRouter({
                targetName: sc.name,
                contentLf: sc.contentLf
            }, overwriteExisting, function() {
                restoredNames.push(sc.name);
                writeNext(idx + 1);
            }, function(errRes) {
                if (errRes && errRes.code === "exists" && !overwriteExisting) {
                    skippedExistingNames.push(sc.name);
                } else {
                    failedReport.push(sc.name + " (" + ((errRes && (errRes.error || errRes.code)) || t("upload_valid_err")) + ")");
                }
                writeNext(idx + 1);
            });
        }

        writeNext(0);
    });
}

/* ============================================================================
 * 10. Page Initialization
 * ============================================================================ */
function initSchedulerPage() {
    var pageName = window.location.pathname.split("/").pop() || "user4.asp";
    if (document.form) {
        if (document.form.current_page) document.form.current_page.value = pageName;
        if (document.form.next_page) document.form.next_page.value = pageName;
        if (document.form.productid && NVRAM_PRODUCTID.indexOf("<" + "%") === -1) {
            document.form.productid.value = NVRAM_PRODUCTID;
        }
        if (document.form.preferred_lang && NVRAM_PREFERRED_LANG.indexOf("<" + "%") === -1) {
            document.form.preferred_lang.value = NVRAM_PREFERRED_LANG;
        }
        if (document.form.firmver && NVRAM_FIRMVER.indexOf("<" + "%") === -1) {
            document.form.firmver.value = NVRAM_FIRMVER;
        }
    }

    if (typeof show_menu === "function") {
        try { show_menu(); } catch (e) {}
    }

    initHoverHints();
    initSessionAutologoutWatcher();
    document.addEventListener("keydown", function(ev) {
        if ((ev.key === "Escape" || ev.keyCode === 27)) {
            var viewBox = document.getElementById("script_view_modal");
            if (viewBox && viewBox.style.display !== "none") {
                closeScriptViewModal();
                return;
            }
            var taskBox = document.getElementById("task_modal");
            if (taskBox && taskBox.style.display !== "none") {
                closeTaskModal();
            }
        }
    }, false);
    applyLanguage();
    loadRouterStatus();
    loadSyslogStatus();
}

/* ]]> */
</script>
</body>
</html>
