# Remot SSH tunnel server

- in `tunnel` you can find daemon to start tunnel
- in `nginx-server` you can find test nginx html page.

### ON MAIN SERVER:
- in the main_proxy_server in traefic folder `nano config/{SERVER_NAME}`.
```yaml
http:
  routers:
    {SERVER_NAME}:
      rule: "Host(`{SERVER_DOMAIN}.com`)"
      entryPoints:
        - websecure
      service: {SERVER_NAME}
      tls:
        certResolver: letsencrypt
      priority: 1
  services:
    {SERVER_NAME}:
      loadBalancer:
        servers:
          - url: "http://host.docker.internal:{REMOTE_PORT}"
```
replace `{SERVER_NAME}` with actual server name
replace `{SERVER_DOMAIN}` with actual domain name
replace `{REMOTE_PORT}` with value from `tunnel/tunnel.sh`

- test connection on **MAIN** server `http://localhost:{REMOTE_PORT}`
