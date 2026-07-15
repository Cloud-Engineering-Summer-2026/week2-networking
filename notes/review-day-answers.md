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
