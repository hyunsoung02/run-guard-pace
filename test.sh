#!/bin/sh
set -eu
url=http://127.0.0.1:8080/run-guard-pace/pace
curl -fsS -d 'distance=5&minutes=27&seconds=30' "$url" | grep -F '<strong>5:30</strong> /km'
error=$(curl -fsS -d 'distance=0&minutes=27&seconds=30' "$url")
for expected in '거리는 0보다' 'value="0"' 'value="27"' 'value="30"'; do
    echo "$error" | grep -F "$expected"
done
curl -fsS -d 'distance=2&minutes=11&seconds=59' "$url" | grep -F '<strong>6:00</strong> /km'
