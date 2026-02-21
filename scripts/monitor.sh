#!/bin/bash

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
LOGFILE="$BASE_DIR/../logs/system_health.log"
REPORTFILE="$BASE_DIR/../reports/system_report.txt"
EMAIL="parassawale9421@gmail.com"

DATE=$(date)

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
MEM=$(free | awk '/Mem/{printf("%.2f"), $3/$2 * 100}')
DISK=$(df / | awk 'END{print $5}' | sed 's/%//')
LOAD=$(uptime | awk -F'load average:' '{print $2}')
UPTIME=$(uptime -p)

TOPCPU=$(ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4)
TOPMEM=$(ps -eo pid,comm,%mem --sort=-%mem | head -n 4)

echo "DATE:$DATE CPU:$CPU MEM:$MEM DISK:$DISK LOAD:$LOAD UPTIME:$UPTIME" >> "$LOGFILE"

{
echo "===== SYSTEM HEALTH REPORT ====="
echo "Date: $DATE"
echo "CPU Usage: $CPU%"
echo "Memory Usage: $MEM%"
echo "Disk Usage: $DISK%"
echo "Load Average: $LOAD"
echo "Uptime: $UPTIME"
echo ""
echo "Top CPU Processes:"
echo "$TOPCPU"
echo ""
echo "Top Memory Processes:"
echo "$TOPMEM"
echo "================================"
echo ""
} >> "$REPORTFILE"

ALERT=""

if (( $(echo "$CPU > 70" | bc -l) )); then
    ALERT+="High CPU usage: $CPU%\n"
fi

if (( $(echo "$MEM > 75" | bc -l) )); then
    ALERT+="High Memory usage: $MEM%\n"
fi

if [ "$DISK" -gt 80 ]; then
    ALERT+="Disk usage critical: $DISK%\n"
fi

if [ ! -z "$ALERT" ]; then
    echo -e "$ALERT" | mail -s "System Health Alert" $EMAIL
fi
HTMLFILE="$BASE_DIR/../reports/system_report.html"

cat <<EOF > "$HTMLFILE"
<html>
<head>
<title>System Health Report</title>
<style>
body { font-family: Arial; background:#111; color:#eee; }
h1 { color:#4CAF50; }
.box { border:1px solid #444; padding:10px; margin:10px; }
</style>
</head>
<body>

<h1>🚀 System Health Dashboard</h1>

<div class="box">
<h3>CPU Usage</h3>
<p>$CPU%</p>
</div>

<div class="box">
<h3>Memory Usage</h3>
<p>$MEM%</p>
</div>

<div class="box">
<h3>Disk Usage</h3>
<p>$DISK%</p>
</div>

<div class="box">
<h3>Load Average</h3>
<p>$LOAD</p>
</div>

<div class="box">
<h3>Uptime</h3>
<p>$UPTIME</p>
</div>

<div class="box">
<h3>Top CPU Processes</h3>
<pre>$TOPCPU</pre>
</div>

<div class="box">
<h3>Top Memory Processes</h3>
<pre>$TOPMEM</pre>
</div>

</body>
</html>
EOF
