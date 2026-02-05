#!/bin/bash

BASE_DIR="/home/cron"

DATE=$(date +"%m%d%Y")
HOUR=$(date +"%H.%M")

FILENAME="cron_${DATE}_${HOUR}.csv"

RESOURCE_URL="https://example.com/data.csv"

# check dir
mkdir -p $BASE_DIR

# collect data
curl -s $RESOURCE_URL -o "${BASE_DIR}/${FILENAME}"

# log
echo "$(date) - Data collected: ${FILENAME}" >> ${BASE_DIR}/cron.log