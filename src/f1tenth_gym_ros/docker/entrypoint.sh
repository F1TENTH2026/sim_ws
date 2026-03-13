#!/usr/bin/env bash
set -euo pipefail

cd /sim_ws

source /opt/ros/foxy/setup.bash
source install/local_setup.bash

SESSION_NAME="gymros"

if tmux has-session -t "${SESSION_NAME}" 2>/dev/null; then
    exec tmux attach -t "${SESSION_NAME}"
fi

tmux new-session -d -s "${SESSION_NAME}" -n launch \
    "cd /sim_ws && source /opt/ros/foxy/setup.bash && source install/local_setup.bash && ros2 launch f1tenth_gym_ros budapest.launch.py"

tmux new-window -t "${SESSION_NAME}" -n shell
tmux send-keys -t "${SESSION_NAME}:shell" "cd /sim_ws && source /opt/ros/foxy/setup.bash && source install/local_setup.bash" C-m
tmux select-window -t "${SESSION_NAME}:shell"

exec tmux attach -t "${SESSION_NAME}"
