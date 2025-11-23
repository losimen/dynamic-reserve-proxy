# Main proxy server

- edit in `docker-compose.yml`:
```
your-domain.com
```

- generate traefic pass:
```
htpasswd -nbB admin yourpassword
```

This outputs something like:
```
admin:$2y$05$xyz...
```

In `docker-compose.yml`, double all `$` signs:
```yaml
- "traefik.http.middlewares.auth.basicauth.users=admin:$$2y$$05$$xyz..."
```

- In `traefik.yml`, change `{EMAIL_HERE}` to your actual email