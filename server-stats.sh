#bin/bash
top -bn1 | grep '%Cpu' | tail -l | awk '{print "CPU Usage: " 100-$8 "%"}'
free | grep Mem | awk '{print "Used memory: " ($3/$2)*100 "%"}'
df -h --total | grep total | awk '{ print "Disk usage: " $5 "%"}'
echo "Top 5 CPU processes: "
top -o %CPU -b -n 1 | head -n 12  | tail -n 5
echo "Top 5 Memory processes: "
top -o %MEM -b -n 1 | head -n 12  | tail -n 5