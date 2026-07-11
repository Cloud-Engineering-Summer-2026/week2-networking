# 🛠️ Network Troubleshooting & Diagnostics Cheatsheet

This cheatsheet provides a quick reference for the core networking commands used in your lab, complete with descriptions, expected output syntax, and real-world infrastructure use cases.

---

## 📋 Socket & Port Diagnostics

### 1. `ss -tn`
* **Description**: Displays active, established TCP network connections numerically without resolving hostnames.
* **Real-World Use**: Used to audit system connections for rogue or unexpected network traffic.
* **Syntax**: 
  ```bash
  ss -tn
  ```

### 2. `sudo ss -tlnp`
* **Description**: Shows all internal services actively listening for incoming TCP traffic, including their system Process ID (PID) and daemon name.
* **Real-World Use**: Essential for system hardening to ensure databases (e.g., MySQL, Postgres) are bound to `127.0.0.1` (local) instead of public interfaces (`0.0.0.0`).
* **Syntax**:
  ```bash
  sudo ss -tlnp
  ```

### 3. `watch -n 2 ss -tn`
* **Description**: Refreshes the active TCP connection state window dynamically every 2 seconds.
* **Real-World Use**: Used by developers to watch network sockets spin up and tear down in real time while interacting with web apps.
* **Syntax**:
  ```bash
  watch -n 2 ss -tn
  ```

### 4. `nc -zv <host> <port>`
* **Description**: Uses Netcat to quickly probe a target port or range of ports to see if they are open without sending data.
* **Real-World Use**: Used to verify if a cloud Security Group, hardware firewall, or local firewall rule is properly allowing or blocking specific network access.
* **Syntax**:
  ```bash
  nc -zv google.com 443
  nc -zv localhost 22
  ```

---

## 🔍 Path & Protocol Analysis

### 5. `curl -v <url> 2>&1 | head -30`
* **Description**: Initiates a verbose HTTP/S request, outputting the network socket connection, the TLS/SSL cryptographic handshake, security certificate valid dates, and server response headers.
* **Real-World Use**: Used by web engineers to debug broken SSL certificate chains and check API endpoint redirect routing logic (`301`/`302` headers).
* **Syntax**:
  ```bash
  curl -v https://google.com 2>&1 | head -30
  ```

### 6. `traceroute <host>`
* **Description**: Maps out the exact path a packet takes across Layer 3 routers to reach a destination, detailing round-trip time (RTT) latency values and pinpointing network timeouts (`* * *`).
* **Real-World Use**: Used to locate network breaks or congestion bottlenecks across ISPs. If latency jumps dramatically at a specific hop, that specific router is the bottleneck.
* **Syntax**:
  ```bash
  traceroute google.com
  ```

---

## 🌐 Domain Name System (DNS) Lookups

### 7. `nslookup <host>`
* **Description**: Queries local DNS resolvers to quickly check domain-to-IP address translations.
* **Real-World Use**: Serving as a cross-platform quick check on Windows, Mac, and Linux to verify if a machine can speak to the DNS infrastructure at all.
* **Syntax**:
  ```bash
  nslookup google.com
  ```

### 8. `dig <host>`
* **Description**: Performs a comprehensive DNS query, displaying the raw DNS answer packet, response status codes (`NOERROR`, `NXDOMAIN`), and record Time-to-Live (TTL) expiration counters.
* **Real-World Use**: Used during site migrations to watch record TTLs count down to zero, ensuring clients pull updated IP mappings.
* **Syntax**:
  ```bash
  dig google.com
  ```

### 9. `dig <host> <RECORD_TYPE>`
* **Description**: Targets precise DNS records like `MX` (Mail Exchange for email routing), `A` (IPv4 entries), or `AAAA` (IPv6 entries).
* **Real-World Use**: Used by system administrators to troubleshoot missing email delivery paths or verify corporate IPv6 readiness.
* **Syntax**:
  ```bash
  dig google.com MX
  dig google.com A
  dig google.com AAAA
  ```

### 10. `dig @<dns-server> <host>`
* **Description**: Bypasses the local operating system network configuration to query a specific public or private upstream DNS server directly.
* **Real-World Use**: Used to rule out local ISP DNS hijacking or to check if a freshly registered domain has successfully updated on authoritative servers (e.g., Google's `8.8.8.8` or Cloudflare's `1.1.1.1`).
* **Syntax**:
  ```bash
  dig @8.8.8.8 google.com
  ```
