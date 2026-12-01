#! /bin/bash

for i in {1..10}
do
	echo "$(date +"%H:%M:%S") $(ps -ef | tail -n +2 | wc -l)"
	#sleep 5
done

cat /proc/cpuinfo > info_file

cat /etc/os-release | grep '^NAME=' >> info_file

cat /etc/os-release | grep '^NAME=' | cut -d '"' -f 2 >> info_file

for i in {50..100}
do
	touch $i.txt
done	
