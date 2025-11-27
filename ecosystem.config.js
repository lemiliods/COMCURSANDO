module.exports = {
  apps: [{
    name: 'comcursando',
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
