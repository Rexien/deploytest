#!/bin/bash
# VPS Setup script to prepare for running the Node API and configuring Nginx

echo "Updating system..."
sudo apt update && sudo apt upgrade -y

echo "Installing Node.js 20.x..."
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt install -y nodejs

echo "Installing Nginx..."
sudo apt install -y nginx

echo "Installing PM2 for keeping the app running..."
sudo npm install -g pm2

echo "Configuring Nginx Reverse Proxy for zamij.duckdns.org..."
sudo tee /etc/nginx/sites-available/hng_api > /dev/null << 'EOF'
server {
    listen 80;
    server_name zamij.duckdns.org 129.151.185.129;

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}
EOF

sudo ln -sf /etc/nginx/sites-available/hng_api /etc/nginx/sites-enabled/
# Remove the default nginx config if it exists
if [ -f /etc/nginx/sites-enabled/default ]; then
    sudo rm /etc/nginx/sites-enabled/default
fi

echo "Testing and restarting Nginx..."
sudo nginx -t && sudo systemctl restart nginx

echo "=========================================================================="
echo "Setup is mostly done! Now, you should clone your GitHub Repo manually."
echo "Examples steps to run manually afterwards:"
echo "1. git clone https://github.com/Rexien/hng_stage1_api.git /home/ubuntu/api"
echo "2. cd /home/ubuntu/api && npm install"
echo "3. pm2 start index.js --name hng-api"
echo "4. pm2 save"
echo "5. pm2 startup"
echo "=========================================================================="
