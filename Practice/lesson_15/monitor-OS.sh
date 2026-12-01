#!/bin/bash
# Display Linux system information and resource usage.

cat /etc/os-release

date +%Y-%m-%d
date +%H-%M-%S

uptime -p
uptime | awk -F"[a-z]," '{print $3}'

df / | awk '{print $5}'

ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%mem | head -n 5

ps -ef | tail -n +2 | wc -l

who | wc -l
