#!/bin/bash

for i in {1..10}
do
    touch /opt/practice/"${i}_$(date +"%d.%m.%y")"
done
