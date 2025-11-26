#!/bin/bash

# Get the IP ranges for Panama
COUNTRY_ZONES=$(curl -s http://www.ipdeny.com/ipblocks/data/countries/pa.zone)

# Flush all existing rules
iptables -F

# Set default policies
iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT ACCEPT

# Allow loopback traffic
iptables -A INPUT -i lo -j ACCEPT

# Allow established and related connections
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# Allow SSH from Panama IP ranges
for ip in $COUNTRY_ZONES; do
    iptables -A INPUT -p tcp --dport 22 -s $ip -j ACCEPT
done

echo "Firewall rules for Panama (PA) have been applied."
