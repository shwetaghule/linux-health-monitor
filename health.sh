#!/bin/sh

while true
do
cat <<EOF > /usr/share/nginx/html/index.html
<html>
<body>
<h2>Linux Server Health</h2>
<pre>
Hostname: $(hostname)

Uptime:
$(uptime -p)

Memory:
$(free -h)

Disk:
$(df -h /)

Last Updated: $(date)
</pre>
</body>
</html>
EOF

sleep 10
done

