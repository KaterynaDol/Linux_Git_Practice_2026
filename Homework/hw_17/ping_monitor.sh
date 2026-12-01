#!/bin/bash

read -p "Enter the address to ping: " ADDRESS

FAIL_TRY=0

while true
do
    RESULT=$(ping -c 1 -W 1 "$ADDRESS")

    if [ $? -ne 0 ]
    then
        ((FAIL_TRY +=1))
    else
        FAIL_TRY=0
        echo "$RESULT" | awk -F 'time=' '/time=/ {print $2}' | awk '{print $1}' | awk '$1 > 100 {print "Ping latency exceeds 100 ms!"}'
    fi

    if [ "$FAIL_TRY" -eq 3 ]
    then
        echo "Ping failed three times in a row!"
    fi

    sleep 1
done
