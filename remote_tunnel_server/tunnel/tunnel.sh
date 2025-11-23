#!/bin/bash

SSH_KEY="EDIT"
REMOTE_USER="EDIT"
REMOTE_HOST="EDIT"
REMOTE_PORT="9800"
LOCAL_PORT="80"

while true; do
    echo "$(date): Starting SSH tunnel..."
    
    ssh -N -T -i "$SSH_KEY" \
        -o ServerAliveInterval=60 \
        -o ServerAliveCountMax=3 \
        -o ExitOnForwardFailure=yes \
        -o StrictHostKeyChecking=no \
        -R 0.0.0.0:${REMOTE_PORT}:localhost:${LOCAL_PORT} \
        ${REMOTE_USER}@${REMOTE_HOST}
    
    echo "$(date): Tunnel disconnected. Reconnecting in 5 seconds..."
    sleep 5
done

