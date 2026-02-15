#!/bin/bash
set -e

# Update system
apt update -y

# Install required packages
apt install -y openjdk-11-jre-headless net-tools wget tar

# Create nexus system user
if ! id nexus >/dev/null 2>&1; then
  adduser --system --no-create-home --group nexus
fi

# Download Nexus
cd /opt
wget -q https://download.sonatype.com/nexus/3/latest-unix.tar.gz

# Extract
tar -xzf latest-unix.tar.gz
rm -f latest-unix.tar.gz

# Rename for consistency
NEXUS_DIR=$(ls -d /opt/nexus-3*)
mv "$NEXUS_DIR" /opt/nexus
mkdir -p /opt/sonatype-work

# Set ownership
chown -R nexus:nexus /opt/nexus
chown -R nexus:nexus /opt/sonatype-work

# Configure Nexus to run as nexus user
sed -i 's/^#run_as_user=.*/run_as_user="nexus"/' /opt/nexus/bin/nexus.rc

# Create systemd service
cat <<EOF >/etc/systemd/system/nexus.service
[Unit]
Description=Nexus Repository Manager
After=network.target

[Service]
Type=forking
LimitNOFILE=65536
User=nexus
Group=nexus
ExecStart=/opt/nexus/bin/nexus start
ExecStop=/opt/nexus/bin/nexus stop
Restart=on-abort

[Install]
WantedBy=multi-user.target
EOF

# Enable and start Nexus
systemctl daemon-reload
systemctl enable nexus
systemctl start nexus

# Verify
sleep 10
systemctl status nexus --no-pager
