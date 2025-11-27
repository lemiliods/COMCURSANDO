apt update && apt upgrade -y
apt install -y curl wget git nano htop unzip build-essential software-properties-common ufw
ufw allow 22/tcp
ufw allow ssh
ufw allow 80/tcp
ufw allow 443/tcp
ufw --force enable
ufw status verbose
curl -fsSL https://deb.nodesource.com/setup_18.x | bash -
apt install -y nodejs
node --version
npm --version
npm install -g pm2
apt install -y mysql-server
systemctl start mysql
sudo systemctl start mysql
systemctl enable mysql
mysql_secure_installation
mysql -u root -p
mysql -u comcursando_user -p comcursando
ufw status verbose
npm --version
mysql -u root -p
mysql -u concursando_user -p concursando
mysql -u comcursando_user -p comcursando
apt install -y redis-server
systemctl start redis-server
systemctl enable redis-server
redis-cli ping
apt install -y nginx
systemctl start nginx
systemctl enable nginx
apt install -y certbot python3-certbot-nginx
certbot --version
mkdir -p /var/www/concursando
cd
mkdir -p /var/www/comcursando
cd /var/www/comcursando
mkdir -p logs
pwd
mkdir -p logs
cd
cat > package.json << 'EOF'
{
  "name": "concursando-backend",
  "version": "1.0.0",
  "description": "Sistema Concursando - Gestão de Provas",
  "main": "app.js",
  "scripts": {
    "start": "node app.js"
  },
  "dependencies": {
    "express": "^4.18.2",
    "cors": "^2.8.5",
    "helmet": "^7.0.0",
    "express-rate-limit": "^6.8.1",
    "jsonwebtoken": "^9.0.2",
    "bcryptjs": "^2.4.3",
    "nodemailer": "^6.9.4",
    "axios": "^1.5.0",
    "dotenv": "^16.3.1",
    "sequelize": "^6.32.1",
    "mysql2": "^3.6.0",
    "joi": "^17.9.2"
  }
}
EOF

cat package.json
nano package.json
cat package.json
npm install
ls -la
JWT_SECRET=$(openssl rand -base64 64)
REFRESH_SECRET=$(openssl rand -base64 64)
cat > .env << EOF
NODE_ENV=production
PORT=3000
cat > .env << EOF
NODE_ENV=production

PORT=3000
JWT_SECRET=$JWT_SECRET
cd
cd
cd
REFRESH_TOKEN_SECRET=$REFRESH_SECRET
q

cat > .env << EOF
NODE_ENV=production
PORT=3000
JWT_SECRET=$JWT_SECRET
REFRESH_TOKEN_SECRET=$REFRESH_SECRET

DB_HOST=localhost
DB_PORT=3306
DB_NAME=concursando
DB_USER=concursando_user
DB_PASS=SenhaBancoForte456!

SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=
SMTP_PASS=

WHATSAPP_API_URL=
WHATSAPP_TOKEN=
WHATSAPP_PHONE_NUMBER_ID=
WHATSAPP_VERIFY_TOKEN=webhook-verify-token

CLIENT_DOMAIN=https://concursando.com.br
ADMIN_DOMAIN=https://mngtconcursando.com.br
API_BASE_URL=https://apiconcursando.com.br
EOF

cat .env | head -10
nano .env

nano .env
cat .env | head -10

nano app.js
ls -la
cat > ecosystem.config.js << 'EOF'
module.exports = {
  apps: [{
    name: 'concursando',
    script: 'app.js',
    instances: 2,
    exec_mode: 'cluster',
    env_production: {
      NODE_ENV: 'production',
      PORT: 3000
    },
    log_file: './logs/combined.log',
    error_file: './logs/error.log',
    max_memory_restart: '1G',
    restart_delay: 4000,
    autorestart: true
  }]
};
EOF

node app.js
nano ecosystem.config.js
node app.js
nano app.js
ls -la
node app.js
nano app.js
node app.js
nano app.js
node app.js
systemctl status mysql
nano .env
mysql -u root -p
mysql -u comcursando_user -p -h 127.0.0.1 comcursando
nano .env
pm2 restart ecosystem.config.js
curl http://127.0.0.1:3000/api/health
cat .env | head -10
ls -la
node app.js
lsof -i :3000
pm2 list
pm2 logs comcursando
curl http://127.0.0.1:3000/api/health
pm2 status
node app.js
rm /etc/nginx/sites-enabled/default
systemctl status nginx
mkdir -p /var/www/cliente-frontend
mkdir -p /var/www/admin-frontend
ls -la /var/www/
pm2 list
rm -rf /var/www/concursando
DROP DATABASE concursando;
pm2 logs
pm2 flush
ls -la /var/www/
nano /var/www/cliente-frontend/index.html
chown -R www-data:www-data /var/www/cliente-frontend
chown -R www-data:www-data /var/www/admin-frontend
ls -la /var/www/cliente-frontend/
ls -la /var/www/admin-frontend/
curl http://localhost:3000/api/health
nano /var/www/cliente-frontend/index.html
nano /var/www/admin-frontend/index.html
chown -R www-data:www-data /var/www/cliente-frontend
chown -R www-data:www-data /var/www/admin-frontend
ls -la /var/www/cliente-frontend/
ls -la /var/www/admin-frontend/
cd /var/www/concursando
cd /var/www/comcursando
nano .env
pm2 restart concursando
pm2 restart comcursando
cd /var/www/comcursando-frontend
exit
nano .env
mkdir -p /var/www/comcursando-frontend
cd /var/www/comcursando-frontend
cat > index.html << 'HTMLEOF'
nano index,html

nano index.html
chown -R www-data:www-data /var/www/comcursando-frontend
cd
mkdir -p /var/www/mgmt-frontend
cd /var/www/mgmt-frontend
nano index.html
chown -R www-data:www-data /var/www/mgmt-frontend
cd
rm /etc/nginx/sites-enabled/default
cat > /etc/nginx/sites-available/comcursando.com.br << 'EOF'
server {
    listen 80;
    server_name comcursando.com.br www.comcursando.com.br;

    location / {
        root /var/www/comcursando-frontend;
        try_files $uri $uri/ /index.html;
    }

    location /api/ {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_cache_bypass $http_upgrade;
    }
}
EOF

[200~rm /etc/nginx/sites-enabled/default
cat > /etc/nginx/sites-available/mgmtcomcursando.com.br << 'EOF'
server {
    listen 80;
    server_name mgmtcomcursando.com.br;

    location / {
        root /var/www/mgmt-frontend;
        try_files $uri $uri/ /index.html;
    }

    location /api/ {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_cache_bypass $http_upgrade;
    }
}
EOF

cat > /etc/nginx/sites-available/apicomcursando.com.br << 'EOF'
server {
    listen 80;
    server_name apicomcursando.com.br;

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_cache_bypass $http_upgrade;
    }
}
EOF

ln -s /etc/nginx/sites-available/comcursando.com.br /etc/nginx/sites-enabled/
ln -s /etc/nginx/sites-available/mgmtcomcursando.com.br /etc/nginx/sites-enabled/
ln -s /etc/nginx/sites-available/apicomcursando.com.br /etc/nginx/sites-enabled/
nginx -t
systemctl reload nginx
nslookup comcursando.com.br
nslookup apicomcursando.com.br
nslookup mgmtcomcursando.com.br
Cliente: https://comcursando.com.br
nslookup comcursando.com.br
nslookup apicomcursando.com.br
nslookup comcursando.com.br
nslookup mgmtcomcursando.com.br
nslookup comcursando.com.br
certbot --nginx -d comcursando.com.br -d www.comcursando.com.br
dig +short comcursando.com.br
dig +short www.comcursando.com.br
certbot --nginx -d mgmtcomcursando.com.br
certbot --nginx -d apicomcursando.com.br
nslookup comcursando.com.br
dig +short comcursando.com.br
nslookup comcursando.com.br
nslookup mgmtcomcursando.com.br
nslookup apicomcursando.com.br
nslookup mgmtcomcursando.com.br
nslookup comcursando.com.br
certbot --nginx -d comcursando.com.br -d www.comcursando.com.br
certbot --nginx -d mgmtcomcursando.com.br
certbot --nginx -d apicomcursando.com.br
nslookup comcursando.com.br
nslookup mgmtcomcursando.com.br
nslookup apicomcursando.com.br
certbot --nginx -d apicomcursando.com.br
certbot --nginx -d mgmtcomcursando.com.br
(crontab -l 2>/dev/null; echo "0 12 * * * /usr/bin/certbot renew --quiet") | crontab -
curl https://apicomcursando.com.br/api/health
https://comcursando.com.br
/var/www/html/index.html
nano /var/www/cliente-frontend/index.html
nano /var/www/admin-frontend/index.html
ls -l /var/www/
[200~nano /var/www/mgmt-frontend/index.html
nano /var/www/mgmt-frontend/index.html
ls -l /var/www/admin-frontend/
nano /var/www/mgmt-frontend/index.html
chown -R www-data:www-data /var/www/cliente-frontend
chown -R www-data:www-data /var/www/admin-frontend
ls -la /var/www/cliente-frontend/
ls -la /var/www/admin-frontend/
ls -l /var/www/mgmt-frontend/painel/index.html 
mkdir -p /var/www/mgmt-frontend/painel
cat > /var/www/mgmt-frontend/painel/index.html << 'HTMLEOF'
nano /var/www/mgmt-frontend/painel/index.html
chown -R www-data:www-data /var/www/mgmt-frontend/painel
ls -l /var/www/mgmt-frontend/painel/
cat /var/www/mgmt-frontend/painel/index.html
nano /var/www/mgmt-frontend/painel/index.html
cat /var/www/mgmt-frontend/painel/index.html
nano app.js
node app.js
sudo lsof -i :3000
pm2 list
curl http://localhost:3000/api/auth/login
curl -X POST http://localhost:3000/api/auth/login      -H "Content-Type: application/json"      -d '{"username":"admin","password":"123456"}'
curl -X POST http://localhost:3000/api/auth/login      -H "Content-Type: application/json"      -d '{"username":"admin","password":"Comcursando2024!"}'
nano index.html
/var/www/mgmt-frontend/index.html
nano app.js
node app.js
lsof -i :3000
ps aux | grep node
pm2 stop all
pm2 delete all
kill -9 46805
kill -9 46834
lsof -i :3000
cd /root
pm2 start app.js --name "comcursando-api"
pm2 status
pm2 logs comcursando-api
pm2 save
pm2 startup
pm2 save
pm2 unstartup systemd
Init file disabled
curl http://localhost:3000/api/health
sudo apt update
sudo apt install certbot python3-certbot-nginx -y
sudo systemctl status nginx
sudo certbot --nginx -d mgmtcomcursando.com.br -d www.mgmtcomcursando.com.br
sudo nano /etc/nginx/sites-enabled/mgmtcomcursando.com.br
sudo nginx -t
ls -la /etc/nginx/sites-enabled/
grep -r "www.comcursando.com.br" /etc/nginx/sites-enabled/
sudo systemctl reload nginx
cat /etc/nginx/sites-available/comcursando.com.br
sudo certbot --nginx -d concursando.com.br -d www.concursando.com.br
sudo certbot --nginx -d comcursando.com.br -d www.concursando.com.br
sudo certbot --nginx -d comcursando.com.br -d www.comcursando.com.br
sudo certbot certificates
sudo nano /etc/nginx/sites-available/mgmtcomcursando.com.br
sudo nginx -t
sudo systemctl reload nginx
cat /etc/nginx/sites-available/mgmtcomcursando.com.br
ls -la /etc/nginx/sites-enabled/
sudo nano /etc/nginx/sites-available/mgmtcomcursando.com.br
/etc/nginx/sites-available/mgmtcomcursando.com.br
sudo nano /etc/nginx/sites-available/mgmtcomcursando.com.br
sudo nginx -t
sudo systemctl reload nginx
root /var/www/mgmt-frontend;
nano /var/www/mgmt-frontend;
cd /var/www/mgmt-frontend
ls -la
find . -type f -name "*.js"
ls -la
find . -type f -name "*.js"
cd painel
cd
cd painel
ls -la
find . -type f -name "*.js"
cd /var/www/mgmt-frontend
ls -la
cd painel
ls -la
find . -type f -name "*.js"
cd
cat /var/www/mgmt-frontend/painel/index.html | grep -i "<script"
cd /var/www/mgmt-frontend
cat /var/www/mgmt-frontend/painel/index.html | grep -i "<script"
npm run build
cd
npm run build
cat /var/www/mgmt-frontend/index.html | head -n 20
sudo nano /var/www/mgmt-frontend/index.html
api/config/db.js
const mysql = require('mysql2/promise');
ps aux | grep node
pm2 list
pm2 show <nome_ou_id_da_aplicação>
pm2 show

cd /var/www
ls -la
cd
cd /var/www/mgmt-frontend
ls -Rla
cd
sudo lsof -i -P -n | grep LISTEN
mysql -u root -p -e "USE nome_do_banco; SHOW TABLES;"
mysql -u root -p -e
mysql -u root -p -e node.js;show tables;
mysql -u root -p -e html.index;show tables;
mysql -u root -p
cd /var/www/comcursando
npm install express mysql2 body-parser dotenv moment
cd
nano .env
nano app.js
nano /var/www/comcursando/.env
cd /var/www/comcursando
ls -la
npm install
node app.js
cd
node app.js
nano /var/www/comcursando/.env
pm2 restart comcursando-api
pm2 start app.js --name comcursando-api
pm2 logs comcursando-api
[200~pm2 stop comcursando-api
pm2 stop comcursando-api
pm2 start app.js --name comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 logs comcursando-api
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
curl http://localhost:3000/api/health
pm2 status
pm2 logs comcursando-api --lines 100
pm2 logs comcursando-api --lines 50
Mysqul
mysql -u root'@'localhost -p
mysql -u comcursando -p
[200~mysql -u comcursando_user -p comcursando
mysql -u root -p
nano /var/www/comcursando/.env
SHOW DATABASES;
mysql -u root -p
nano /var/www/comcursando/.env

nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
Show comcursando_user:
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
ALTER USER 'comcursando_user'@'localhost' IDENTIFIED BY 'Leds@234645@131610!';
mysql -u root -p
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
nano /var/www/comcursando/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api
pm2 logs comcursando-api --lines 20
curl http://localhost:3000/api/health
pm2 list
pm2 logs comcursando-api --lines 50
cd /var/www/comcursando
node app.js
cd
mysql -u comcursando_user -p
ss -tulnp | grep 3000
pm2 logs comcursando-api --lines 50
nano /var/www/comcursando/.env
cd /var/www/comcursando
pm2 restart comcursando-api
pm2 list
curl http://localhost:3000/api/health
pm2 restart comcursando-api --update-env
pm2 list
pm2 logs comcursando-api --lines 30
cd /var/www/comcursando
cd
cat /var/www/comcursando/.env
cd /var/www/comcursando
grep DB_PASS .env
pm2 info comcursando-api | grep "path"
cd
path : /var/www/comcursando
pm2 delete comcursando-api
cd /var/www/comcursando
pm2 start app.js --name comcursando-api
ls -l /var/www/comcursando
cat package.json
cd
cat package.json
cd /root
pm2 start app.js --name comcursando-api
pm2 logs comcursando-api --lines 30
clear
ls -l /root/.env
cat /root/.env | grep DB_
[200~nano /root/.env
nano /root/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api --lines 20
nano /root/.env
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api --lines 20
curl http://localhost:3000/api/health
pm2 startup
pm2 save
cd /root/comcursando-backend
mkdir routes controllers services models middlewares
nano controllers/user.controller.js
nano services/user.service.js
nano routes/user.routes.js
nano app.js
cat -n /root/app.js | head -n 20
cat -n /root/app.js | tail -n 20
4
mkdir -p /root/controllers /root/routes
nano /root/controllers/user.controller.js
nano /root/services/user.service.js
nano /root/routes/user.routes.js
nano /root/app.js
pm2 restart comcursando-api --update-env
curl http://localhost:3000/api/users
mysql -u comcursando_user -p comcursando -e "SHOW TABLES;"
mysql -u comcursando_user -p comcursando -e "SHOW TABLES;

mysql -u comcursando_user -p comcursando -e "SHOW TABLES;
mysql -u comcursando_user -p comcursando -e "SHOW TABLES;"
nano /root/controllers/user.controller.js
nano /root/services/user.service.js
pm2 restart comcursando-api --update-env
curl http://localhost:3000/api/users
nano /root/services/user.service.js
[200~cat -n /root/services/user.service.js | head -n 30
cat -n /root/services/user.service.js | head -n 30
nano /root/services/user.service.js
pm2 restart comcursando-api --update-env
curl http://localhost:3000/api/users
mysql -u comcursando_user -p comcursando -e "DESCRIBE admin_users;"
nano /root/services/user.service.js
pm2 restart comcursando-api --update-env
curl http://localhost:3000/api/users
npm install jsonwebtoken bcryptjs
cd /root/services   # ou a pasta correta do seu projeto
npm install jsonwebtoken bcryptjs
nano services/auth.service.js
nano service/auth.service.js
cd
cd /root/services
npm install jsonwebtoken bcryptjs
nano services/auth.service.js
cd
mkdir -p /root/services
nano /root/services/auth.service.js
ls -l /root/services
nano /root/services/auth.service.js
nano routes/auth.routes.js
nano app.js
nano middlewares/auth.middleware.js
nano routes/user.routes.js  # ou onde está sua rota
pm2 restart comcursando-api --update-env
pm2 list
pm2 logs comcursando-api --lines 50
cat /root/.env
cat /root/comcursando/.env
node /root/index.js
node /root/comcursando-api/index.js
ls -la /root/models
nano /root/models/admin_user.model.js
nano /root/services/auth.service.js
pm2 restart comcursando-api --update-env
pm2 logs comcursando-api --lines 30
nano /root/services/auth.service.js
tree -a -I "node_modules"
sudo apt install tree
tree -a -I "node_modules"
clear
cat package.json
cd /var/www/comcursando
tree -a -I "node_modules"
[200~npm list --depth=0
cd
npm list --depth=0
cat package.json
cd /root
tree -a -I "node_modules"
clear
cd /var/www/comcursando
cd /root
tree -a -I "node_modules"
clear
cat package.json
find / -maxdepth 3 -type f -name "app.js" 2>/dev/null
cd /root
ls -la /root/models
nano /root/services/auth.service.js
pm2 logs comcursando-api --lines 100
[200~app.set('trust proxy', 1);
app.set('trust proxy', 1);
cd /root
ls -lha
cd /root
tree -a -I "node_modules" > tree.txt
cd /root
npm list --depth=0 > npm_list.txt
clear
sudo apt update
sudo apt install tree -y
tree
cd /root
tree -a -I "node_modules" > tree.txt
npm list --depth=0 > npm_list.txt
/root/npm_list.txt
cat package.json > packagejson.txt
/root/packagejson.txt
[200~dpkg -l | grep ^ii
dpkg -l | grep ^ii
systemctl list-units --type=service --state=running
tail -n 30 /var/log/nginx/error.log
[200~cd /var/www/
ls
cd /var/www/
ls
cd
cd /var/www/comcursando
ls
ps aux | grep node
pm2 list
cd
kill 80688
cd /var/www/comcursando
kill 80688
pm2 restart comcursando-api
tail -n 30 /var/log/nginx/error.log
cd
tail -n 30 /var/log/nginx/error.log
cat /var/www/comcursando/.env
cat /etc/nginx/sites-enabled/mgmtcomcursando.com.br
ss -tuln | grep 3000
pm2 logs comcursando-api --lines 30
cd /var/www/comcursando
pm2 start app.js --name comcursando-api
pm
pm2 list
pm2 start app.js - comcursando-api
pm2 start app.js -- comcursando-api
pm2 start app.js - comcursando-api
pm2 list
cd
cat package.json
ls
pm2 start app.js -- name comcursando-api
pm2 start ecosystem.config.js
pm2 list
/var/www/comcursando
cd /var/www/comcursando
pm2 start app.js --name comcursando-api
pm2 start app.js -- name comcursando-api
pm2 start app.js --name comcursando-api
ls -l /var/www/comcursando~
cd
ls -l /var/www/comcursando
cd /var/www/comcursando
ls -l /var/www/comcursando
node app.js
cd
ls -l *.js
ls -l controllers/
ls -l services/
ls -l routes/
cp /root/app.js /var/www/comcursando/
cd /var/www/comcursando
pm2 start app.js --name comcursando-api
pm2 list
pm2 logs comcursando-api --lines 30
npm install cors
pm2 restart comcursando-api
pm2 logs comcursando-api --lines 30
cd
mysql -u comcursando_user -p
pm2 restart comcursando-api
pm2 logs comcursando-api --lines 30
SHOW INDEX FROM admin_users WHERE Column_name = 'username';
mysql -u comcursando_user -p

mysql -u comcursando_user -p
pm2 restart comcursando-api
SHOW INDEX FROM admin_users WHERE Column_name = &apos;username&apos;;
SHOW INDEX FROM admin_users WHERE Column_name = &apos;username&apos;
[200~mysql -u comcursando_user -p
mysql -u comcursando_user -p
cd /var/www/admin-frontend
ls
cd
cd /var/www/mgmt-frontend
ls
cd
nano /var/www/admin-frontend/index.html
nano /var/www/mgmt-frontend/index.html
nano /var/www/mgmt-frontend/painel/index.html
cd /root
npm list --depth=0 > npm_list.txt
cd /root
cat package.json > packagejson.txt
cd root
cd /root
npm list --depth=0 > npm_list.txt
cat /root/npm_list.txt
cat /root/packagejson.txt
/root/services/auth.service.js
cd /root/services/auth.service.js
models/index.js
[200~cd /root
cd /root
ls -lha
find /root -type f -name "auth.service.js"
find /root/models -type f
cat /root/app.js
ls -lha /root/routes
cat /root/routes/auth.routes.js
cat /root/routes/user.routes.js
cat /root/routes/OUTROS.js (se houver)
[200~ls -lha /root/controllers
ls -lha /root/controllers
cat /root/controllers/user.controller.js
ls -lha /root/services
cat /root/services/auth.service.js
cat /root/services/OUTRO.js
ls -lha /root/models
cat /root/models/index.js
cat /root/models/NOME.js
node app.js
SHOW INDEX FROM admin_users;
mysql -u comcursando_user -p
node app.js
mysql -u comcursando_user -p
node app.js
nmp start
SHOW INDEX FROM admin_users;
mysql -u comcursando_user -p
SHOW INDEX FROM admin_users;
mysql -u comcursando_user -p
node app.js
mysql -u comcursando_user -p
node app.js
SHOW CREATE TABLE admin_users;
mysql -u comcursando_user -p
/models/admin_users.js
/models/AdminUser.js
cd /var/www/comcursando
/models/AdminUser.js
cd/var/www/comcursando
cd
ls
cd models
ls
nano/admin_user.model.js
nano model.js
nano admin_users.js
nano AdminUser.js
cd
nano admin_users.js
nano AdminUser.js
nano js
nano User.js
ls -l
cd models
ls -l
nano admin_user.model.js
cd
mysql -u comcursando_user -p
npm start
lsof -i :3000
kill -9 299360
npm start
mysql -u comcursando_user -p
npm start
SHOW CREATE TABLE admin_users; 
mysql -u comcursando_user -p
SELECT * FROM admin_users INTO OUTFILE '/tmp/admin_users_backup.csv' FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n';
SELECT * FROM admin_users;
sudo SELECT * FROM admin_users;
SELECT * FROM admin_users INTO OUTFILE '/tmp/admin_users_backup.csv' FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n';
mysql -u comcursando_user -p
mysql -u seu_usuario -p --init-command="SET FOREIGN_KEY_CHECKS=0;" comcursando
mysql -u root -p --init-command="SET FOREIGN_KEY_CHECKS=0;" comcursando
mysqlcheck -u root -p comcursando admin_users
RENAME TABLE admin_users TO admin_users_old;
mysqlcheck -u root -p comcursando admin_users
mysql -u root -p --init-command="SET FOREIGN_KEY_CHECKS=0;" comcursando
npm start
cd migrations
ls
nano 20220101000000-add-unique-username.js
nano app.js
npm start
lsof -i :3000
kill -9 889804
npm start
lsof -i :3000
kill -9 890591
lsof -i :3000
kill -9 891350
lsof -i :3000
kill -9 46491
lsof -i :3000
npm start
ls
cd painel
ls
nano index.html
nano app.js
ls/var/www/
ls /var/www
cd /var/www/admin-frontend
ls
cat
node models.index.js
cd /root/models
ls -lha
cat admin_user.model.js
node admin_user.model.js
nano admin_user.model.js
nano index.js
ls -lha /root/controllers
cd
ls -lha /root/controllers
cat /root/controllers/auth.controller.js
cat /root/controllers/user.controller.js
nano /root/services/user.service.js
4
