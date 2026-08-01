#!/bin/bash

while true
do
	clear
	echo "==========================================="
echo "SYSTEM HEALTH MONITOR v1.0"
	echo "=================================================="
echo
echo "1.Live System Status"
echo "2. Generate Health Report"
echo "3. View History"
echo "4. View Health Summary"
echo "5. Exit"

echo "=================================================="
read -p "Enter your choice: " choice 
case $choice in
1)
clear
echo "==================================================="
echo "                Live System Status"
echo "======================================================"
echo

echo "Date      : $(date +%d-%m-%Y)"
echo "Time      : $(date +%H:%M:%S)"
echo "Hostname  : $(hostname)"
echo
CPU=$(top -bn1 | grep "Cpu" |sed 's/,//g' | awk ' {printf "%.1f",100 - $8}')
echo "CPU Usage : ${CPU}%"

MEM=$(free | awk '/Mem:/ {printf("%.2f"),$3/$2*100}')
echo "Memory   : ${MEM}%"

DISK=$(df -h / | awk 'NR==2 {print $5}')
echo "Disk Usage : $DISK"
echo "Uptime     : $(uptime -p)"

echo
echo "===================================================="

read -p "Press Enter to return to menu......."

;;
2) 
clear


DATE=$(date +%d-%m-%Y)
TIME=$(date +%H-%M-%S)

HOST=$(hostname)
CPU=$(top -bn1 | grep "Cpu" | sed 's/,//g' | awk '{printf "%.1f",100-$8}')
MEM=$(free | awk '/Mem:/ {printf "%.2f",$3/$2*100}')
DISK=$(df -h | awk 'NR==2 {print $5}')
UPTIME=$(uptime -p)
REPORT="reports/report_${DATE}_${TIME}.txt"

echo "=======================================" > "$REPORT"
echo "                    SYSTEM HEALTH REPORT"  >> "$REPORT"
echo "=======================================" >> "$REPORT"
echo  ""  >> "$REPORT"

echo "Date      : $Date" >> "$REPORT"
echo "Time      : $Time" >> "$REPORT"
echo "Hostname  : $HOST" >> "$REPORT"
echo "CPU Usage : $CPU%" >> "$REPORT"
echo "Memory    : $MEM%" >> "$REPORT"
echo "Disk Usage: $DISK" >> "$REPORT"
echo "Uptime    : $UPTIME" >> "$REPORT"
echo "$DATE,$TIME,$CPU,$MEM,$DISK,$UPTIME" >> reports/health_log.csv

echo
echo "Report Generated Succesfully!!"
echo
echo "Saved as:"
echo "$REPORT"

read -p "Press Enter to continue...."
;;
3)
clear

echo "====================================="
echo "             History of reports"
echo "====================================="
echo

if [ ! -f reports/health_log.csv ]; then
	echo "No history"
else
	cat  reports/health_log.csv
fi
echo
read -p "Press Enter to continue......."
;;
4)
clear

echo "============================================"
echo "                            HEALTH SUMMARY"
echo "============================================"
echo

if [ ! -f reports/health_log.csv ]; then
	echo "No history available."
else
TOTAL=$(tail -n +2 reports/health_log.csv | wc -l)
AVG_CPU=$(tail -n +2 reports/health_log.csv | awk -F',' '{sum+=$3} END {if(NR>0) printf "%.2f",sum/NR'})
AVG_MEM=$(tail -n +2 reports/health_log.csv | awk -F',' '{sum+=$4} END {if(NR>0) printf "%.2f",sum/NR}')
LAST=$(tail -1 reports/health_log.csv)

echo "Total Reports: $TOTAL"
echo "Average CPU Usage: $AVG_CPU%"
echo "Average Memory: $AVG_MEM%"
echo
echo "Latest Record"
echo "$LAST"
fi
echo
read -p "Press Enter to continue...."
;;
5)
echo "Thank you for using System Health Monitor"
exit 0
;;
*) 
echo "Invalid choice!! Please try again."
sleep 2
;;
esac
done


