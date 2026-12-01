#!/bin/bash
USER=Kateryna
date
echo hello $USER!
pwd
ps -ef | grep -w "bioset" | grep -v grep |  wc -l
ls -l /etc/passwd | awk '{print $1}'
