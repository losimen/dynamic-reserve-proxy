# SSH TUNNEL DAEMON

## edit in DAEMON
```
WorkingDirectory=WORKING_DIR
ExecStart=WORKING_DIR/tunnel.sh
```

## edit in tunnel.sh
```
SSH_KEY="EDIT"
REMOTE_USER="EDIT"
REMOTE_HOST="EDIT"
```

### DAEMON loc:
```
sudo nano /etc/systemd/system/ssh-tunnel.service
```


### DAEMON scr:
```
[Unit]
Description=SSH Reverse Tunnel to Main Server
After=network.target

[Service]
Type=simple
User={YOUR_USER}
WorkingDirectory=WORKING_DIR
ExecStart=WORKING_DIR/tunnel.sh
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
```

```
sudo systemctl daemon-reload
sudo systemctl enable ssh-tunnel
sudo systemctl start ssh-tunnel
```
