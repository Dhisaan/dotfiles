#!/bin/bash

TARGET=$(date -d "2027-01-20" +%s)
NOW=$(date +%s)
DAYS=$(( (TARGET - NOW + 86399) / 86400 ))

echo "{\"text\":\"${DAYS} D\",\"tooltip\":\"JEE Main 2027\"}"
