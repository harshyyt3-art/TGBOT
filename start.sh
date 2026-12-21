#!/usr/bin/env bash
# Run the bot in the background, logging to rexco.log
cd "$(dirname "$0")"
pkill -f "python.*rexco.py" 2>/dev/null
nohup python rexco.py > rexco.log 2>&1 &
sleep 3; tail -n 20 rexco.log
