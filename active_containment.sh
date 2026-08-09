#!/bin/bash
# Active Response & Automated Containment Script

LOG_FILE="/var/log/suricata/eve.json"

echo "[*] Initializing Active Response System..."
echo "[*] Monitoring $LOG_FILE for high-priority intrusion events..."

tail -F "$LOG_FILE" | grep --line-buffered '"event_type":"alert"' | while read -r line; do
    SRC_IP=$(echo "$line" | jq -r '.src_ip // empty')
    
    if [ -n "$SRC_IP" ] && [ "$SRC_IP" != "null" ]; then
        echo "[!] ALERT DETECTED from Source IP: $SRC_IP"
        iptables -C INPUT -s "$SRC_IP" -j DROP 2>/dev/null
        if [ $? -ne 0 ]; then
            echo "[+] Executing Containment Protocol: Blocking $SRC_IP via iptables..."
            iptables -A INPUT -s "$SRC_IP" -j DROP
            echo "[✓] Action Complete: Traffic from $SRC_IP has been isolated."
        else
            echo "[-] Notice: $SRC_IP is already contained in firewall drop rules."
        fi
    fi
done
