#!/bin/bash

BASE_DIR="/home/cron"

# Remove file after 30 day
find $BASE_DIR -type f -name "cron_*.csv" -mtime +30 -exec rm -f {} \;

# Logging
echo "$(date) - Old data cleaned" >> ${BASE_DIR}/cleanup.log
