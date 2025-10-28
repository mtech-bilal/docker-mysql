# MySQL Docker Setup

This directory contains a complete MySQL Docker setup with phpMyAdmin for database management.

## Quick Start

1. Start MySQL and phpMyAdmin:
   ```bash
   docker-compose up -d
   ```

2. Stop the services:
   ```bash
   docker-compose down
   ```

3. Stop and remove all data (careful!):
   ```bash
   docker-compose down -v
   ```

## Connection Details

### Database Connection (for your applications):
- **Host**: `localhost` (or `mysql-server` from other Docker containers)
- **Port**: `3306`
- **Database**: `app_database`
- **Username**: `app_user`
- **Password**: `app_password_456`

### Root Connection (for administration):
- **Host**: `localhost`
- **Port**: `3306`
- **Username**: `root`
- **Password**: `root_password_123`

### phpMyAdmin (Web Interface):
- **URL**: http://localhost:8080
- **Username**: `app_user`
- **Password**: `app_password_456`

## Docker Network

The MySQL container is on the `mysql-network` network. To connect other Docker containers to MySQL:

1. Add your application containers to the same network in your docker-compose.yml:
   ```yaml
   networks:
     - mysql-network

   networks:
     mysql-network:
       external: true
   ```

2. Use `mysql-server` as the hostname in your application's database connection string.

## Files Structure

```
mysql-docker/
├── docker-compose.yml  # Docker services configuration
├── .env               # Environment variables (credentials)
├── init/              # Database initialization scripts
│   └── 01-init.sql   # Initial database setup
└── README.md         # This file
```

## Sample Database

The setup includes a sample `users` table with initial data for testing purposes.

## Security Notes

- Change the passwords in `.env` file before production use
- The current setup allows connections from any host (%) - restrict this in production
- Consider using Docker secrets for sensitive data in production

## Connecting from Other Docker Containers

When connecting from other Docker containers, use:
- **Host**: `mysql-server` (container name)
- **Port**: `3306`
- **Network**: Make sure your container is on the `mysql-network`

Example connection string from another Docker container:
```
mysql://app_user:app_password_456@mysql-server:3306/app_database
```