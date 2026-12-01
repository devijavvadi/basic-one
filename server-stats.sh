#!/bin/bash
top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8"%"}'

free -m | awk 'NR==2{printf "Used: %sMB | Free: %sMB | Usage: %.2f%%\n", $3, $4, $3*100/$2 }'

df -h / | awk 'NR==2 {printf "Used: %s | Free: %s | Usage: %s\n", $3, $4, $5}'

ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6

ps -eo pid,comm,%mem --sort=-%mem | head -n 6