#!/usr/bin/env bash

TARGET=$(date -d "2027-01-20" +%s)
NOW=$(date +%s)
DAYS=$(( (TARGET - NOW + 86399) / 86400 ))

printf '{"text":"%s D","tooltip":"JEE Main 2027"}\n' "$DAYS"
