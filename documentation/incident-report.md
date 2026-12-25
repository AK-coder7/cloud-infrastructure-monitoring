# Incident Report: Nginx Service Outage

**Date:** 25 December 2026  
**Server:** AWS EC2 Ubuntu Linux  
**Service:** Nginx Web Server  
**Incident Type:** Service Unavailability

## 1. Incident Summary

An Nginx web server outage was intentionally simulated on the AWS EC2 instance as part of this cloud infrastructure monitoring project.

The Nginx service was stopped, causing the local HTTP endpoint to become unavailable.

## 2. Incident Detection

Checked the service status:

```bash
sudo systemctl status nginx --no-pager
```

Result: Service was inactive (dead).

Tested the local endpoint:

```bash
curl -I --max-time 5 http://localhost
```

Result: Connection failed because Nginx was stopped.

## 3. Investigation

Reviewed the Nginx service logs:

```bash
sudo journalctl -u nginx -n 15 --no-pager
```

The logs confirmed that the service had been intentionally stopped.

## 4. Recovery

Restarted the Nginx service:

```bash
sudo systemctl start nginx
```

Verified the service status:

```bash
sudo systemctl status nginx --no-pager
```

Result: Service was active (running).

## 5. Final Verification

Executed:

```bash
curl -I http://localhost
```

Result:

```text
HTTP/1.1 200 OK
```

The Nginx service was successfully restored and the endpoint responded normally.

## 6. Conclusion

The incident response exercise demonstrated service monitoring, outage detection, Linux log investigation, service recovery, and post-recovery validation on an AWS EC2 Ubuntu server.