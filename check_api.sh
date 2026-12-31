#!/bin/bash
URL="http://localhost:5000/health"
LOG_FILE="monitor.log"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" "$URL")

if [ "$HTTP_CODE" -eq 200 ]; then
    echo "[$TIMESTAMP] OK - API respondiendo (HTTP $HTTP_CODE)" | tee -a "$LOG_FILE"
else
    echo "[$TIMESTAMP] ERROR - API caída o sin respuesta (HTTP $HTTP_CODE)" | tee -a "$LOG_FILE"
fi