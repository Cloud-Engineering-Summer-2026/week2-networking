# REVIEW DAY
**Topics:** OSI, TCP/IP and Subnetting
---

## OSI Model questions
1. List all 7 layers from memory, bottom to top
	7 - Application
	6 - Presentation
	5 - Session
	4 - Transport
	3 - Network
	2 - Data Link
	1 - Physical
2. Which layer do Security Groups in AWS operate at?
	3

3. Which layer does TLS/SSL encryption happen at? 6 - presentation

4. Which layer does SSH operate at? 7 - appplication

5. A server responds to ping but not on port 443. Which layer is the problem at? 3 - network

6. What is encapsulation? abstraction of fine details into a simpler interface

7. What protocol does ping use and which layer is it at? TCP layer 3

8. What is the difference between a router and a switch in terms of OSI layers? a switch works at layer 2 while a router works at layer 3

## TCP/IP questions
9. What are the three steps of the TCP handshake in order?
	- Syncronize
	- acknowledge
	- syn-ack

10. What is the difference between TCP and UDP — one sentence each? TCP is a connection-oriented protocol that ensures
but is slower than UDP while UDP is a connectionless protocol that is for rapid but uncertain transmission.

11. Name 5 ports and their protocols from memory? 22-> ssh, 
12. Why does AWS block ICMP by default and what does that mean practically? i dont even remember what ICMP is
13. A Flask app is running on EC2 port 5000 but you can't reach it. Walk through your Layer 3 → Layer 4 → Layer 7 diagnostic steps
`traceroute` to see identify an issue with hops be it any. Check the success of the TCP 3 way handshake using a command i forgot. Use `curl` pointing to a given port.
use ss -tuln to see what ports.

14. What are the three private IP ranges? not aware
15. What is the difference between ss -tuln and ss -tn? for the first one it shows UDP ports as well as listening ports in addition to what the second one shows - TCP and ports as numbers not names.
16. What does /24 mean in binary terms? The first 24 bits are fixed and costitute the network address of the ip address
17. How many usable hosts does a /24 give you and why not 256? 254, the first address is the Network ID and the last address is the broadcaster.
18. You need 6 subnets from 192.168.0.0/24 — what prefix do you use? `/27` 32 - 27 = 5 2^5 = 32 256 - 32 = 8
19. What is the network address of 10.0.3.45/24? `10.0.3.0` .
20. What is the broadcast address of 172.16.0.0/20? `172.16.15.255`
21. Your WSL IP is 172.21.196.185/20 — what is your network address? `172.21.0.0`
22. Design a VPC with 10.0.0.0/16 — give CIDR ranges for 2 public and 2 private subnets public `10.0.0.0/18`, `
# Week 2 Review — Answer Sheet
**Cloud Accelerator V3 | Micah Ade Cedar | SCT 211-0014/2024**
**Date:** June 26, 2026

---

## OSI Model Questions

### 1. List all 7 layers from memory, bottom to top

```
1 — Physical
2 — Data Link
3 — Network
4 — Transport
5 — Session
6 — Presentation
7 — Application
```

Memory device: **Please Do Not Throw Sausage Pizza Away** (bottom to top)

---

### 2. Which layer do Security Groups in AWS operate at?

**Layer 4 — Transport**

Security Groups filter traffic based on ports and protocols (TCP/UDP). Port numbers
are a Layer 4 concept — they exist in the TCP/UDP header, which lives at the
Transport layer. When you write a Security Group rule saying "allow TCP port 443",
you're writing a Layer 4 rule.

---

### 3. Which layer does TLS/SSL encryption happen at?

**Layer 6 — Presentation**

The Presentation layer handles data formatting, encoding, and encryption. TLS/SSL
encrypts the data before it goes into the network stack and decrypts it on the
receiving end. That's exactly what Layer 6 is responsible for — transforming data
between the application and the network.

---

### 4. Which layer does SSH operate at?

**Layers 4, 5, and 7 — all three**

SSH isn't confined to one layer:
- Layer 4 (Transport) — SSH uses TCP port 22
- Layer 5 (Session) — SSH manages the persistent session between client and server
- Layer 7 (Application) — SSH is the application protocol itself

This is a common interview trick question — the honest answer covers all three.

---

### 5. A server responds to ping but not on port 443. Which layer is the problem at?

**Layer 4 — Transport**

Ping uses ICMP which is Layer 3. If ping succeeds, Layers 1, 2, and 3 are all
confirmed working — physical connection exists, data link is good, and IP routing
is working. The failure is specifically on port 443 (TCP) — which is Layer 4.
The problem is either a Security Group blocking that port, a firewall rule, or
nothing listening on that port.

---

### 6. What is encapsulation?

The process of wrapping data with a header at each layer as it travels **down**
the OSI stack on the sender's side:

```
Application  → Data
Transport    → Segment (TCP/UDP header added)
Network      → Packet (IP header added)
Data Link    → Frame (MAC header added)
Physical     → Bits transmitted
```

On the receiver's side the process reverses — each layer strips its header as
data travels **up** the stack. This reverse process is called **decapsulation**.

---

### 7. What protocol does ping use and which layer is it at?

**ICMP — Layer 3 (Network)**

ICMP stands for Internet Control Message Protocol. It lives at Layer 3 alongside
IP. It's not used for data transfer — it's purely for diagnostics and network
control messages. `ping` sends an ICMP Echo Request and waits for an ICMP Echo
Reply.

---

### 8. What is the difference between a router and a switch in terms of OSI layers?

| Device | Layer | Uses | Does |
|---|---|---|---|
| Switch | Layer 2 | MAC addresses | Forwards frames within the same network |
| Router | Layer 3 | IP addresses | Routes packets between different networks |

A switch connects devices on the **same** network. A router connects **different**
networks together — including connecting your private network to the internet.
In AWS, your VPC route table is essentially the router.

---

## TCP/IP Questions

### 9. What are the three steps of the TCP handshake in order?

```
1. SYN      → client says "I want to connect"
2. SYN-ACK  → server says "OK, I'm ready"
3. ACK      → client says "Great, let's go"
```

After these three steps the connection is established and data transfer begins.

---

### 10. What is the difference between TCP and UDP — one sentence each

**TCP:** Reliable, ordered, connection-based — guarantees data arrives completely
and in order, at the cost of speed.

**UDP:** Fast, connectionless, no delivery guarantees — sends data without
confirming arrival, prioritizing speed over reliability.

---

### 11. Name 5 ports and their protocols from memory

| Port | Protocol | Transport |
|---|---|---|
| 22 | SSH | TCP |
| 80 | HTTP | TCP |
| 443 | HTTPS | TCP |
| 53 | DNS | UDP |
| 3306 | MySQL | TCP |

Bonus: 5432 (PostgreSQL), 6379 (Redis), 67/68 (DHCP), 8080 (HTTP alt)

---

### 12. Why does AWS block ICMP by default and what does that mean practically?

AWS Security Groups deny all inbound traffic by default unless explicitly allowed
— including ICMP. ICMP is the protocol `ping` uses.

**Practically:** if you SSH into an EC2 instance and try to ping another EC2
instance, it will fail — not because the server is down, but because ICMP is
blocked at the Security Group level. Always check Security Group rules before
concluding a server is unreachable. Add an inbound ICMP rule to allow ping
when you need it for testing.

---

### 13. A Flask app is running on EC2 port 5000 but you can't reach it. Walk through your diagnostic steps.

**Layer 3 — Network first:**
```bash
ping EC2_IP
```
If ping fails, routing or Security Group is blocking all traffic. Fix network
connectivity before checking anything else.

**Layer 4 — Transport next:**
```bash
# On the EC2 instance — is Flask actually listening?
ss -tlnp | grep 5000

# From your machine — is port 5000 reachable?
nc -zv EC2_IP 5000
```
Also check the EC2 Security Group — is inbound TCP port 5000 allowed?

**Layer 7 — Application last:**
```bash
curl http://EC2_IP:5000
```
If the port is open but curl fails, Flask might be bound to `127.0.0.1`
(localhost only) instead of `0.0.0.0` (all interfaces). Fix:
```bash
flask run --host=0.0.0.0
```

---

### 14. What are the three private IP ranges?

```
10.0.0.0/8        → large private networks (AWS VPCs typically use this)
172.16.0.0/12     → medium private networks
192.168.0.0/16    → home and small office networks
```

These ranges are defined by RFC 1918 and are never routed on the public internet.

---

### 15. What is the difference between `ss -tuln` and `ss -tn`?

**`ss -tuln`** — shows **listening** ports only:
- `-t` TCP
- `-u` UDP
- `-l` listening sockets only
- `-n` show numbers not names

Use this to see what services are waiting for incoming connections.

**`ss -tn`** — shows **active established connections**:
- `-t` TCP
- `-n` show numbers not names
- No `-l` flag — shows live connections not just listeners

Use this to see what connections are actually happening right now.

---

## Subnetting Questions

### 16. What does `/24` mean in binary terms?

The `/24` means **24 bits are fixed** for the network portion:

```
11111111.11111111.11111111.00000000
←——————— 24 ones ————————→←— 8 zeros —→
```

The remaining **8 bits are variable** — available for host addresses.
That's why `/24` always has a subnet mask of `255.255.255.0`.

---

### 17. How many usable hosts does a `/24` give you and why not 256?

**254 usable hosts**, not 256.

8 variable bits = 2^8 = 256 total addresses. But 2 are always reserved:
- **First address** (all host bits = 0) → network address
- **Last address** (all host bits = 1) → broadcast address

256 - 2 = **254 usable hosts**

---

### 18. You need 6 subnets from `192.168.0.0/24` — what prefix do you use?

**`/27`**

```
2^1 = 2  (not enough)
2^2 = 4  (not enough)
2^3 = 8  (enough — covers 6)
```

Borrow 3 bits: `/24 + 3 = /27`
Each `/27` has 2^5 - 2 = **30 usable hosts**

Your 6 subnets:
```
192.168.0.0/27
192.168.0.32/27
192.168.0.64/27
192.168.0.96/27
192.168.0.128/27
192.168.0.160/27
```

---

### 19. What is the network address of `10.0.3.45/24`?

**`10.0.3.0`**

`/24` — first 3 octets are fixed, last octet is variable.
Zero out the last octet:
```
10.0.3.45  →  10.0.3.0
```

---

### 20. What is the broadcast address of `172.16.0.0/20`?

**`172.16.15.255`**

`/20` — 20 bits fixed, 12 bits variable.
First 4 bits of third octet are fixed, last 4 are variable.
Set all variable bits to 1:
```
Third octet:  1100 1111 = 15
Fourth octet: 1111 1111 = 255
```

Broadcast: `172.16.15.255`

---

### 21. Your WSL IP is `172.21.196.185/20` — what is your network address?

**`172.21.192.0`**

`/20` — 20 bits fixed, 12 variable.
`196` in binary = `11000100`
First 4 bits fixed (`1100`), last 4 variable (`0100`).
Zero out variable bits:
```
1100 0000 = 192
```

Network address: `172.21.192.0`

---

### 22. Design a VPC with `10.0.0.0/16` — give CIDR ranges for 2 public and 2 private subnets

```
VPC:              10.0.0.0/16

Public Subnet A:  10.0.1.0/24  → 254 hosts, internet-facing (load balancer)
Public Subnet B:  10.0.2.0/24  → 254 hosts, internet-facing (NAT gateway)

Private Subnet A: 10.0.3.0/24  → 254 hosts, internal only (app servers)
Private Subnet B: 10.0.4.0/24  → 254 hosts, internal only (databases)
```

**Why /24 for each subnet?**
254 hosts is enough for most workloads and keeps the math clean and readable.
The rest of the /16 (10.0.5.0 onwards) remains available for future expansion.

**Why start at .1, .2, .3, .4?**
`10.0.0.0/24` is often reserved for VPC default infrastructure. Starting at
`.1` is a clean convention that leaves room for that.
