#!/bin/bash

echo "Starting CPU stress test..."

# Number of CPU cores
CORES=$(nproc)

# Start one busy loop per core
for i in $(seq 1 $CORES); do
    yes > /dev/null &
    CPU_PIDS="$CPU_PIDS $!"
done

echo "CPU stress running for 5 minutes..."
sleep 300

# Stop CPU stress
kill $CPU_PIDS

echo "CPU stress completed."

echo "Starting disk stress test..."

# Write ~1GB file repeatedly for 5 minutes
END_TIME=$((SECONDS + 300))

while [ $SECONDS -lt $END_TIME ]; do
    dd if=/dev/zero of=/tmp/stressfile bs=100M count=10 oflag=direct status=none
    sync
    rm -f /tmp/stressfile
done

echo "Disk stress completed."