#!/bin/bash

log="/var/log/checker/miner_checker.log"
date=$(date "+%Y-%m-%d %H:%M:%S")

miner=$(ps -eo comm= | grep miner | grep -v miner_checker | sort -u)
if [ -n "$miner" ]
then
    echo "[$date] ВНИМАНИЕ! Обнаружен майнер $miner!" >> "$log"
else
    echo "[$date] майнер не обнаружен" >> "$log"
fi

LC_ALL=C ps -eo comm,pcpu | awk -v d="$date" '
NR > 1 && $2 >= 50 {
    print "[" d "] ВНИМАНИЕ! Процесс " $1 " потребляет CPU: " $2 "%"
}' >> "$log"
