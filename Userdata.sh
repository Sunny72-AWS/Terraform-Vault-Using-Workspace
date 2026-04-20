#!/bin/bash

apt update -y
apt install -y unzip wget gpg

wget -O- https://apt.releases.hashicorp.com/gpg | \
gpg --dearmor | \
tee /usr/share/keyrings/hashicorp-archive-keyring.gpg

echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | \
tee /etc/apt/sources.list.d/hashicorp.list

apt update -y
apt install -y vault

cat <<EOF > /etc/systemd/system/vault.service
[Unit]
Description=Vault Dev Server
After=network.target

[Service]
User=root
ExecStart=/usr/bin/vault server -dev -dev-listen-address=0.0.0.0:8200
Restart=always
Environment=VAULT_DEV_ROOT_TOKEN_ID=root

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable vault
systemctl start vault