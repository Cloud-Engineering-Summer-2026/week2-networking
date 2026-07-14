# Subnetting Reference — Week 2

## CIDR Quick Reference

| CIDR | Subnet Mask | Hosts | Common Use |
|---|---|---|---|
| /8 | 255.0.0.0 | 16,777,214 | Very large networks |
| /16 | 255.255.0.0 | 65,534 | Large VPCs |
| /24 | 255.255.255.0 | 254 | Standard subnets |
| /25 | 255.255.255.128 | 126 | Split a /24 in half |
| /26 | 255.255.255.192 | 62 | Smaller subnets |
| /27 | 255.255.255.224 | 30 | Small subnets |
| /28 | 255.255.255.240 | 14 | Very small subnets |

## Formula
Hosts = 2^(32 - prefix) - 2

## Private IP Ranges
10.0.0.0/8        → large private networks
172.16.0.0/12     → medium private networks
192.168.0.0/16    → home/small office networks

## Reserved Addresses in Every Subnet
First IP → Network address (identifies the subnet)
Last IP  → Broadcast address (sends to all devices)

## Standard AWS VPC Design
VPC:              10.0.0.0/16
Public Subnet A:  10.0.1.0/24
Public Subnet B:  10.0.2.0/24
Private Subnet A: 10.0.3.0/24
Private Subnet B: 10.0.4.0/24

## Subnetting Steps
1. How many subnets needed? → find smallest 2^n >= that number
2. Borrow n bits → add n to current prefix
3. New block size = 256 - new subnet mask octet
4. List subnets by incrementing network address by block size

## Commands
ip addr          → view IP and CIDR prefix
ip route         → view routing table
ipcalc x.x.x.x/n → calculate subnet details
