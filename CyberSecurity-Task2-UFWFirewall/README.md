# Task 2 · Basic Firewall Configuration with UFW

**Track:** Cyber Security (Beginner Level)
**Intern:** Ahmad [Last Name]
**Tools:** UFW, Kali Linux VM

## Objective
Set up and configure a basic firewall using UFW (Uncomplicated Firewall),
applying rules to allow and deny specific types of traffic.

## What a Firewall Does
A firewall controls which network traffic is allowed to enter or leave a system,
based on rules like port number, protocol, or source address. UFW is a
simplified front-end for Linux's iptables, making firewall management
straightforward without needing to write raw iptables rules.

## Rules Configured

| Rule | Command | Why |
|------|---------|-----|
| Allow SSH (22) | `sudo ufw allow ssh` | Preserve remote access to the VM |
| Deny HTTP (80) | `sudo ufw deny http` | Block unencrypted web traffic |
| Allow HTTPS (443) | `sudo ufw allow https` | Permit encrypted web traffic |
| Deny Telnet (23) | `sudo ufw deny 23` | Telnet transmits credentials in plaintext — no legitimate reason to allow it |

## Verification
Screenshot showing all 4 active rules: see `screenshots/ufw_status.png`

## Testing Denied Traffic
1. Started a temporary test web server on port 80 inside the VM (`sudo python3 -m http.server 80`)
2. From the Windows host machine, attempted to access `http://192.168.209.128` in a browser
3. Result: **Connection refused** (`ERR_CONNECTION_REFUSED`) — confirms UFW is actively
   blocking inbound HTTP traffic at the network interface
4. Note: accessing the same server from *within* the Kali VM itself (loopback) still worked,
   as expected — UFW filters traffic crossing the network interface, not local loopback traffic

Screenshot: see `screenshots/blocked_connection.png`

## Files in this repo
- `README.md` — this file
- `ufw_configuration.sh` — script applying all rules in sequence
- `screenshots/` — evidence of active rules and blocked connection test

## Demo Video
[Link to LinkedIn post]