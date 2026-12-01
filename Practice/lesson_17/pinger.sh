#!/bin/bash

# Measure the average ping response time.

read -p "Enter the address to ping: " address
read -p "Enter the number of packets: " count

ping_result=$(ping -c "$count" "$address")

avg_ping=$(echo "$ping_result" | tail -1 | awk -F "/" '{print $5}')

echo "Average ping response time: $avg_ping ms"
