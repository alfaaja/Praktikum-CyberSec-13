# GANTI IP_SERVER_WAZUH DAN NAMA_AGENT SESUAI NAMA MASING MASING

IP_SERVER_WAZUH="192.168.156.240"
NAMA_AGENT="nama"

sudo apt update
sudo apt install curl gnupg apt-transport-https netcat-openbsd -y

curl -s https://packages.wazuh.com/key/GPG-KEY-WAZUH | sudo gpg --no-default-keyring --keyring gnupg-ring:/usr/share/keyrings/wazuh.gpg --import
sudo chmod 644 /usr/share/keyrings/wazuh.gpg

echo "deb [signed-by=/usr/share/keyrings/wazuh.gpg] https://packages.wazuh.com/4.x/apt/ stable main" | sudo tee /etc/apt/sources.list.d/wazuh.list

sudo apt update

sudo WAZUH_MANAGER="$IP_SERVER_WAZUH" WAZUH_AGENT_NAME="$NAMA_AGENT" apt install wazuh-agent -y

sudo systemctl daemon-reload
sudo systemctl enable wazuh-agent
sudo systemctl start wazuh-agent

sudo grep ^status /var/ossec/var/run/wazuh-agentd.state
