# 🛠️ Шпаргалка NOC-инженера (Cheat Sheet)

## 🐧 Linux (Базовые команды)
* `df -h` — показать свободное место на дисках (в ГБ/МБ).
* `du -sh /path/* | sort -rh | head -n 10` — найти 10 самых тяжелых папок в директории.
* `free -h` — показать использование оперативной памяти.
* `ps aux` — список всех запущенных процессов.
* `top` (или `htop`) — интерактивный монитор процессов.
* `chmod 600 file` — права: владелец (чтение/запись), остальные (ничего).
* `chown user:group file` — сменить владельца файла.

## ⚙️ Управление службами (systemd)
* `systemctl status <service>` — проверить статус службы (active/running).
* `systemctl start/stop/restart <service>` — запустить/остановить/перезапустить.
* `systemctl reload <service>` — перечитать конфиг без остановки (без даунтайма).
* `systemctl enable <service>` — добавить в автозагрузку.
* `systemctl daemon-reload` — перечитать *юнит-файлы* (после изменения `.service` файла).
* `journalctl -u <service>` — посмотреть логи службы.
* `journalctl -u <service> -f` — следить за логами в реальном времени.

## 🌐 Сеть и Диагностика
* `ip a` — показать IP-адреса интерфейсов.
* `ip route get 8.8.8.8` — показать, через какой интерфейс пойдет трафик (L3).
* `ping -c 4 8.8.8.8` — проверить связь (L3).
* `ss -tlnp` — показать слушающие TCP-порты и их процессы (L4).
* `nc -zv <IP> <port>` — проверить, открыт ли порт снаружи (L4).
* `curl -I http://...` — проверить HTTP-ответ (только заголовки) (L7).
* `tcpdump -i <interface> -n` — слушать трафик (например, `port 80` или `icmp`).

## 📡 DNS (Проблемы с резолвом)
* `resolvectl status` — посмотреть текущие DNS-серверы.
* `resolvectl dns <interface> 8.8.8.8` — задать DNS вручную.
* `cat /etc/resolv.conf` — посмотреть файл резолвера (часто symlink).
* `systemctl restart systemd-resolved` — перезапустить службу DNS.

## 🛡️ Файрвол (UFW)
* `sudo ufw status` — показать правила (какие порты открыты).
* `sudo ufw allow 8081/tcp` — открыть порт.
* `sudo ufw enable` — включить файрвол.
* `systemctl status ufw` — проверить, запущена ли служба (не путать с правилами).
* **Важно:** Docker при публикации портов (`-p`) обходит UFW. Чтобы закрыть порт, нужно использовать `-p 127.0.0.1:8081:80` или настраивать `DOCKER-USER` в iptables.

## 📜 Bash (Скрипты)
* `#!/bin/bash` — шебанг (первая строка скрипта).
* `VAR=$(command)` — выполнить команду и сохранить результат в переменную.
* `if [ -f "$FILE" ]; then ... fi` — проверить, существует ли файл.
* `>> file.log 2>&1` — перенаправить stdout и stderr в файл.
* `chmod +x script.sh` — сделать скрипт исполняемым.
* `crontab -e` — редактировать расписание (Cron).
* `* * * * * /path/script.sh` — запускать каждую минуту.
* **Ротация логов:** настраивается через `/etc/logrotate.d/` (опции `daily`, `rotate 7`, `size 10M`, `copytruncate`).

## 🐳 Docker
* `docker ps` — список запущенных контейнеров.
* `docker logs <container>` — логи контейнера.
* `docker stop/start/rm <container>` — остановить/запустить/удалить.
* `docker build -t my-image:v1 .` — собрать образ из `Dockerfile`.
* `docker run -d -p 8080:80 --name my-site my-image:v1` — запустить контейнер в фоне с пробросом порта.
* `docker compose up -d` (или `docker-compose up -d`) — запустить проект из `docker-compose.yml`.
* `docker compose ps` — статус контейнеров в проекте.
* `docker compose down` — остановить и удалить контейнеры проекта.

## 📊 Мониторинг (Prometheus + Grafana)
* `node_exporter` — слушает порт `9100`, отдает метрики ОС.
* `prometheus` — слушает порт `9090`, собирает метрики (scraping).
* `grafana` — слушает порт `3000`, визуализирует данные.
* **Проверка таргетов:** `http://<IP>:9090/targets` (должны быть UP).
