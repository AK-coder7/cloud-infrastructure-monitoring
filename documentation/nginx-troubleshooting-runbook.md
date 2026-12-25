# Nginx Troubleshooting Runbook

## Purpose
This runbook provides basic steps to identify and recover an Nginx web server outage on an Ubuntu Linux server.

## 1. Check Service Status

```bash
sudo systemctl status nginx --no-pager
```

Expected result: `active (running)`.

## 2. Test HTTP Availability

```bash
curl -I http://localhost
```

Expected result: `HTTP/1.1 200 OK`.

## 3. Investigate Service Logs

```bash
sudo journalctl -u nginx -n 15 --no-pager
```

Review the logs for service start, stop, or failure events.

## 4. Recover the Service

If Nginx is stopped, start it:

```bash
sudo systemctl start nginx
```

## 5. Verify Recovery

Check the service again:

```bash
sudo systemctl status nginx --no-pager
```

Then test HTTP availability:

```bash
curl -I http://localhost
```

Expected result: `HTTP/1.1 200 OK`.

## 6. Troubleshooting Notes

- Check service status before restarting.
- Review logs to understand the cause.
- Restart only after investigating the issue.
- Verify that the service is responding after recovery.

## Project Environment

- Cloud platform: AWS
- Operating system: Ubuntu Linux
- Web server: Nginx
- Monitoring: AWS CloudWatch