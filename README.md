# Asuswrt-Merlin Scheduler (`asuswrt-merlin-scheduler`)

![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg) ![Platform: Asuswrt-Merlin](https://img.shields.io/badge/Platform-Asuswrt--Merlin%20386%2F388%2F3004-red.svg) [![Latest Release](https://img.shields.io/github/v/release/normannskald/asuswrt-merlin-scheduler?label=Release&color=orange)](https://github.com/normannskald/asuswrt-merlin-scheduler/releases/latest)

[**🇷🇺 Русская документация**](#-%D1%80%D1%83%D1%81%D1%81%D0%BA%D0%B0%D1%8F-%D0%B4%D0%BE%D0%BA%D1%83%D0%BC%D0%B5%D0%BD%D1%82%D0%B0%D1%86%D0%B8%D1%8F) **| [🇬🇧 English Documentation](#-english-documentation)**

<p align="center">
<img src="assets/scheduler_webui.png" alt="Scheduler Web UI on Asuswrt-Merlin" />
</p>

---

## 🇷🇺 Русская документация

**Планировщик (Scheduler) для Asuswrt-Merlin** — это аддон веб-интерфейса для роутеров ASUS на прошивке MerlinWRT, предназначенный для удобного создания, настройки и контроля регулярных задач по расписанию без необходимости каждый раз подключаться по SSH и править скрипты вручную.

### Какие задачи решает аддон

На роутерах с прошивкой Asuswrt-Merlin многие задачи автоматизации (плановая перезагрузка, периодический перезапуск сетевых служб или VPN-туннелей, очистка кэша, запуск пользовательских скриптов обслуживания) традиционно настраиваются через консоль командой `cru` и файлы в `/jffs/scripts/`. Со временем становится сложно помнить, какие задания уже работают на роутере, когда они запускаются и что именно выполняют.

**Планировщик** объединяет управление расписанием и обзор всех cron-задач в одном окне веб-интерфейса роутера:

- **Единый веб-интерфейс в разделе «Администрирование»**: вкладка **Планировщик** (или **Scheduler** при английском языке прошивки) встраивается в штатное меню роутера.
- **Гибкое управление своими задачами**: создавайте, редактируйте, меняйте порядок перетаскиванием, мгновенно включайте/отключайте и удаляйте задания; управляйте всем планировщиком одним переключателем без лишней кнопки «Применить».
- **Визуальный конструктор и ручной режим Cron**: настраивайте расписание в понятном мастере (ежедневно, по дням недели, каждые N дней/часов/минут, ежемесячно) либо в классическом 5-польном формате Cron с живой расшифровкой и прогнозом 3 ближайших запусков.
- **Пресеты команд и поиск ваших скриптов**: подставляйте готовые команды для частых действий (`reboot`, перезапуск WAN, `dnsmasq`, Wi-Fi, WireGuard, OpenVPN, очистка кэша памяти) или выбирайте собственные скрипты, автоматически найденные в `/jffs/scripts/`.
- **Загрузка `.sh`-скриптов и просмотр кода из UI**: загружайте локальные `.sh`-файлы (до 16 КБ) прямо в модалке задачи с мгновенной проверкой синтаксиса `sh -n` в RAM (`/tmp`), сворачиваемым предпросмотром, защитой системных хуков и отложенной записью в `/jffs/scripts/` только после нажатия **Сохранить**; просматривайте содержимое скрипта кнопкой **Код** напротив задачи и удаляйте неиспользуемые файлы при удалении задачи.
- **Тестовый запуск из браузера**: проверяйте работу любой команды кнопкой запуска прямо из строки задачи с выводом результата, кода возврата и времени выполнения.
- **Обзор сторонних задач и журнала**: отдельная таблица показывает все остальные задачи `cru`, созданные прошивкой или сторонними аддонами, с расшифровкой их расписания, а встроенный фильтр позволяет быстро просмотреть события `crond` и скриптов из `syslog`.
- **Резервное копирование и обновления**: сохраняйте и восстанавливайте настройки и задачи в JSON-файл с опциональным включением пользовательских `.sh`-скриптов из `/jffs/scripts/` (флажок рядом с **Сохранение настроек** включён по умолчанию; при импорте предлагается восстановить скрипты с проверкой `sh -n`, лимитом ≤ 16 КБ, защитой системных хуков и подтверждением перезаписи существующих файлов), сбрасывайте настройки аддона к исходным и проверяйте обновления на GitHub.
- **Двуязычный интерфейс (RU/EN) и нативные подсказки**: язык автоматически синхронизируется с системной настройкой прошивки, а подсказки оформлены по стандарту Asuswrt-Merlin (по клику на названия полей и при наведении на переключатель включения/выключения задачи).

---

### Установка в одну команду (SSH)

Подключитесь к роутеру по SSH под учётной записью администратора и выполните:

```sh
curl -fsSL https://raw.githubusercontent.com/normannskald/asuswrt-merlin-scheduler/main/install.sh | sh
```

> **Требования**: Прошивка Asuswrt-Merlin с включённым разделом JFFS (*Администрирование → Система → Enable JFFS custom scripts and configs = Yes*).

После установки в боковом меню роутера в разделе **Администрирование** появится вкладка **Планировщик** (или **Scheduler** для английского UI).

---

### Как добавить свой скрипт

Аддон автоматически сканирует каталог `/jffs/scripts/` и предлагает найденные пользовательские скрипты в выпадающем списке при создании задачи. Добавить свой скрипт можно двумя способами — прямо через веб-интерфейс или вручную по SSH.

#### Способ 1: Загрузить `.sh` прямо из веб-интерфейса (без SSH)

1. Откройте **Администрирование → Планировщик** и нажмите **«+»** в заголовке таблицы **Список задач**.
2. Нажмите **Выбрать .sh файл...** и укажите локальный скрипт с компьютера (до 16 КБ).
3. Сразу после выбора файла Планировщик проверит расширение `.sh`, размер, текстовую кодировку UTF-8, предупредит о `CRLF` или `#!/bin/bash` и выполнит проверку синтаксиса `sh -n` в оперативной памяти роутера (`/tmp`) — без записи на флеш-память JFFS.
4. При необходимости раскройте **Показать код** для предпросмотра с нумерацией строк или скорректируйте имя файла в `/jffs/scripts/` (зарезервированные системные хуки вроде `services-start` и `firewall-start` защищены от перезаписи, а при совпадении с существующим файлом появится предупреждение).
5. Настройте расписание и нажмите **Сохранить** — только в этот момент скрипт будет записан в `/jffs/scripts/` с окончаниями строк Unix (`LF`) и правами `chmod 755`, а задача добавится в `cru`.

> **Просмотр, уборка и резервное копирование**: напротив каждой задачи со скриптом из `/jffs/scripts/` отображается кнопка **Код**, открывающая окно просмотра содержимого с нумерацией строк и копированием в буфер обмена. При удалении задачи, если её скрипт больше нигде не используется, Планировщик предложит удалить и сам файл с роутера. При экспорте резервной копии JSON (с отмеченным флажком **Включить пользовательские скрипты (.sh)**) код всех `.sh`-скриптов, используемых в ваших задачах, сохраняется внутри файла бэкапа и может быть автоматически восстановлен на новом роутере при импорте.

#### Способ 2: Создать скрипт вручную на роутере (SSH)

1. Подключитесь к роутеру по SSH и создайте файл в `/jffs/scripts/` с произвольным именем (кроме зарезервированных системных хуков вроде `services-start`, `firewall-start`, `service-event` и файлов с расширениями `.bak`/`.tmp`):

```sh
cat << 'EOF' > /jffs/scripts/my-task.sh
#!/bin/sh
logger -t my-task "Запуск пользовательской задачи"
# Ваши команды здесь, например:
# service restart_dnsmasq
logger -t my-task "Задача завершена"
EOF
```

> **Совет по логированию**: используйте `logger -t <имя-файла-без-.sh> "..."` (в примере `my-task`). Планировщик автоматически добавляет имя скрипта в фильтр журнала, поэтому сообщения вашего скрипта будут сразу видны в блоке **Журнал событий crond и скриптов (syslog)** в веб-интерфейсе.

2. Выдайте права на выполнение:

```sh
chmod 755 /jffs/scripts/my-task.sh
```

> Если вы загружали готовый скрипт с Windows, убедитесь, что в файле используются переносы строк Unix (LF), а не Windows (CRLF):
> ```sh
> sed -i 's/\r$//' /jffs/scripts/my-task.sh
> ```

3. Добавьте задачу в веб-интерфейсе:
   - Откройте **Администрирование → Планировщик** (если страница уже была открыта до создания файла, обновите её или нажмите **Обновить**, чтобы пересканировать `/jffs/scripts/`).
   - Нажмите кнопку **«+»** в заголовке таблицы **Список задач**.
   - Укажите **Название задачи** и настройте расписание в **Визуальном конструкторе** или в режиме **Ручной ввод Cron**.
   - В выпадающем списке **Скрипты `/jffs/scripts/`** выберите `my-task.sh` — полный путь `/jffs/scripts/my-task.sh` подставится в поле **Команда / путь к скрипту** автоматически (при необходимости можно дописать аргументы или ввести любую однострочную shell-команду вручную).
   - Нажмите **Сохранить** — задача сразу добавится в активное расписание `cru`.

4. Проверьте выполнение: нажмите кнопку **Запуск** в строке новой задачи. Под таблицей откроется консоль ручного запуска с выводом скрипта (`stdout`/`stderr`), кодом возврата (`rc=0` при успехе) и временем выполнения (таймаут — 30 секунд).

---

### Безопасное удаление аддона без остатка

```sh
curl -fsSL https://raw.githubusercontent.com/normannskald/asuswrt-merlin-scheduler/main/install.sh | sh -s -- uninstall
```

Или напрямую через установленный скрипт:

```sh
/jffs/addons/scheduler/scheduler.sh uninstall
```

При удалении:
1. Размонтируется веб-страница `userX.asp` и удаляется вкладка из `menuTree.js` (соседние аддоны не затрагиваются).
2. Удаляются только задачи `#sched_*#` из `cru`; все сторонние задачи остаются нетронутыми.
3. Очищаются хуки из `/jffs/scripts/services-start`, `/jffs/scripts/service-event` и ключи `^scheduler_` из `/jffs/addons/custom_settings.txt`.
4. Удаляется каталог `/jffs/addons/scheduler/` и симлинк `/opt/bin/scheduler`.

---

### Управление через SSH (CLI)

| Команда | Описание |
| :--- | :--- |
| `/jffs/addons/scheduler/scheduler.sh status` | Показать статус аддона, активный слот `userX.asp` и количество задач |
| `/jffs/addons/scheduler/scheduler.sh start` | Смонтировать Web UI, зарегистрировать хуки и синхронизировать задачи в `cru` |
| `/jffs/addons/scheduler/scheduler.sh stop` | Временно удалить задачи `#sched_*#` из `cru` |
| `/jffs/addons/scheduler/scheduler.sh apply` | Применить конфигурацию и пересинхронизировать `cru` |
| `/jffs/addons/scheduler/scheduler.sh run_now <id>` | Вручную выполнить задачу с указанным ID и вывести JSON-результат |
| `/jffs/addons/scheduler/scheduler.sh reset` | Выполнить хирургический сброс задач и настроек аддона |
| `/jffs/addons/scheduler/scheduler.sh check_update` | Проверить наличие новой версии на GitHub |
| `/jffs/addons/scheduler/scheduler.sh update` | Обновить аддон с GitHub с сохранением задач |
| `/jffs/addons/scheduler/scheduler.sh uninstall` | Полностью удалить аддон с роутера |

---

### Как устроен аддон (Архитектура)

- **Прямая регистрация в `cru` без обёрток**: при сохранении настроек `scheduler.sh` напрямую регистрирует активные команды в системном `cru` с идентификатором `#sched_<id>#`. В момент срабатывания задачи `crond` запускает вашу команду напрямую — без промежуточных скриптов-обёрток и без записи на флеш-память `/jffs` (что полностью исключает дополнительный износ JFFS при частых или минутных задачах).
- **Изоляция от сторонних задач**: аддон управляет исключительно записями с префиксом `#sched_`; все системные задания и задания других аддонов читаются через `cru l` только для отображения и никогда не модифицируются.
- **Динамическое встраивание в Web UI**: слот `userX.asp` выделяется через штатную функцию `am_get_webui_page` (`/usr/sbin/helper.sh`), а пункт меню в разделе `menu_Setting` добавляется в копию `/tmp/menuTree.js` с блокировкой `flock` и bind-монтированием.
- **Передача данных из браузера**: веб-интерфейс передаёт настройки через штатный механизм `amng_custom` (`/start_apply.htm` с `flag=background` для фоновых операций) с префиксом ключей `scheduler_*`, предварительно считывая существующие настройки других аддонов, чтобы не перезаписать их.
- **Минимальные зависимости**: весь бэкенд написан на совместимом с BusyBox `ash` и `awk` без использования `jq` или GNU `timeout` (таймаут ручного запуска реализован средствами POSIX shell).

---

## 🇬🇧 English Documentation

**Scheduler for Asuswrt-Merlin** is a Web UI addon for ASUS routers running MerlinWRT firmware that lets you create, configure, test, and monitor recurring scheduled tasks right from your router's browser interface without SSH or manual crontab editing.

### What It Solves

On Asuswrt-Merlin routers, recurring maintenance tasks — such as scheduled reboots, periodic restarts of network or VPN services, cache clearing, and custom user scripts — are normally configured via SSH using `cru` and startup scripts under `/jffs/scripts/`. Over time it becomes hard to keep track of what tasks are active, when they run, and what commands they execute.

**Scheduler** brings full task management and router-wide cron visibility into one native Web UI page:

- **Native Administration Tab**: Integrates cleanly into **Administration (`menu_Setting`)** and automatically adapts its tab label (**Scheduler** / **Планировщик**) to the firmware language.
- **Full Task Management**: Create, edit, drag-and-drop reorder, instantly toggle, or delete tasks individually, or pause all managed tasks with the global Enable/Disable switch — changes save and apply automatically without a separate Apply button.
- **Visual Schedule Builder & Raw Cron Mode**: Build schedules with a guided configurator (daily, specific weekdays, every N days/hours/minutes, monthly) or edit raw 5-field Cron expressions with live validation, plain-language descriptions, and a preview of the next 3 run times.
- **Command Presets & Script Auto-Discovery**: Fill common Asuswrt-Merlin actions in one click (`reboot`, WAN/DNS/Wi-Fi/WireGuard/OpenVPN restarts, RAM cache drop) or pick custom scripts automatically discovered in `/jffs/scripts/`.
- **`.sh` Script Upload & Code Viewer Modal**: Upload local `.sh` files (up to 16 KB) directly inside the task modal with instant browser validation and router-side `sh -n` syntax checking in `/tmp` RAM, collapsible line-numbered preview, firmware hook protection, and deferred writing to `/jffs/scripts/` (`LF` + `chmod 755`) only on **Save**; inspect script contents anytime via the **Code** button on each task row and optionally delete unused scripts when removing a task.
- **On-Demand Execution Console**: Test any task command directly from the UI and inspect its `stdout`/`stderr` output, exit code, and execution duration.
- **Read-Only External Cron & Syslog Viewer**: Inspect all third-party and firmware `cru` jobs with human-readable schedule translations, and filter recent `crond` and script messages from `syslog`.
- **Backup, Restore & Updates**: Export/import settings and tasks as JSON files with optional bundling of referenced custom `/jffs/scripts/*.sh` scripts (checked by default next to **Save setting**; on import, Scheduler offers to restore bundled scripts with `sh -n` validation, ≤ 16 KB limit, reserved firmware hook protection, and conflict overwrite confirmation), perform a clean reset, and check GitHub for addon updates.
- **Bilingual RU/EN & Native Help**: Follows the firmware language selector automatically and displays contextual help using native Asuswrt-Merlin behavior (on label click, and on hover for the task enable/disable toggle).

### One-Line Installation (SSH)

```sh
curl -fsSL https://raw.githubusercontent.com/normannskald/asuswrt-merlin-scheduler/main/install.sh | sh
```

### How to Add Your Own Script

Scheduler automatically scans `/jffs/scripts/` and lists your custom scripts in the task editor dropdown (standard firmware hook scripts like `services-start`, `firewall-start`, `service-event`, and `.bak`/`.tmp` files are filtered out). You can add a script either directly from the Web UI or manually via SSH.

#### Option 1: Upload a `.sh` File Directly from the Web UI (No SSH)

1. Open **Administration → Scheduler** and click the **+** icon next to **Task List**.
2. Click **Choose .sh file...** and select a local `.sh` script (up to 16 KB).
3. Immediately after selection, Scheduler validates the `.sh` extension, size, non-binary UTF-8 content, warns about `CRLF` or `#!/bin/bash`, and runs `sh -n` syntax checking in router RAM (`/tmp`) — without touching JFFS flash storage.
4. Optionally expand **Show code** for a line-numbered preview or adjust the target filename under `/jffs/scripts/` (reserved firmware hooks are blocked, and existing files trigger a conflict warning).
5. Configure the schedule and click **Save** — only then is the script written to `/jffs/scripts/` with Unix (`LF`) line endings and `chmod 755`, and the task registered in `cru`.

> **Viewing, Cleanup & Backup**: Each task referencing a `/jffs/scripts/` script shows a **Code** button that opens a read-only viewer modal with line numbers and clipboard copy. When deleting a task whose script is no longer used by any other job, Scheduler asks whether to delete the script file from the router too. When exporting a JSON backup with **Include custom scripts (.sh)** checked, the contents of referenced `.sh` scripts are bundled in the backup file and can be restored automatically on import.

#### Option 2: Create Your Script Manually via SSH

1. **Create your script via SSH** in `/jffs/scripts/`:
   ```sh
   cat << 'EOF' > /jffs/scripts/my-task.sh
   #!/bin/sh
   logger -t my-task "Starting custom scheduled task"
   # Your commands here, for example:
   # service restart_dnsmasq
   logger -t my-task "Custom task completed"
   EOF
   ```
   > **Tip**: Log messages with `logger -t <script-basename-without-.sh> "..."` (e.g., `my-task`) so they automatically appear in Scheduler's **crond & Script Syslog Events** viewer.

2. **Make it executable** (and ensure Unix LF line endings if copied from Windows):
   ```sh
   chmod 755 /jffs/scripts/my-task.sh
   sed -i 's/\r$//' /jffs/scripts/my-task.sh
   ```

3. **Create a task in the Web UI**:
   - Open **Administration → Scheduler** (refresh the page or click **Refresh** if you created the file while the page was already open).
   - Click the **+** icon next to **Task List**.
   - Enter a **Task Name**, configure the schedule in **Visual Builder** or **Raw Cron**, and pick `my-task.sh` from the **`/jffs/scripts/` List** dropdown (or enter any custom path/arguments manually).
   - Click **Save** — the task is registered in `cru` immediately.

4. **Test it on demand**:
   - Click **Run** in the task's row to execute the script immediately and inspect its `stdout`/`stderr`, exit code, and duration in the inline console (30s timeout).

### Clean Uninstallation

```sh
curl -fsSL https://raw.githubusercontent.com/normannskald/asuswrt-merlin-scheduler/main/install.sh | sh -s -- uninstall
```

### How It Works (Architecture)

- **Direct `cru` Registration**: Managed tasks are written directly to `cru` under `#sched_<id>#` tags with no wrapper script overhead and zero JFFS flash writes when tasks execute.
- **Strict Isolation**: Only `#sched_*#` entries and `^scheduler_` keys in `custom_settings.txt` are managed; third-party cron jobs and other addons' settings remain untouched.
- **Pure BusyBox POSIX**: Implemented in BusyBox `ash` and `awk` with zero external dependencies such as `jq` or GNU `timeout`.
