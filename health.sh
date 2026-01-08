#!/bin/bash
cat <<EOF > /usr/share/nginx/html/index.html
#cat  <<EOF > /tmp/index.html
<html>
<body>
<h2>Linux Server Health</h2>
<Pre>
Hostname: $(hostname)

Uptime:
$(uptime)

Memory:
$(free -h)

Disk:
$(df -h /)
</Pre>
</body>
</html>
EOF

#echo "Hostname: $(hostname)"
#echo "Uptime:" && $(uptime -p)"
#echo "CPU Load: $(top -bn1 | grep load | awk '{print $10 $11 $12}')"
#echo "Disk Usage:" 
#df -h /
#echo "Memory:"
#free -h

