-- MySQL initialization script
-- This script runs when the container starts for the first time

-- The app_user is already created by Docker environment variables
-- Now we need to grant ALL PRIVILEGES on all databases to this user
-- This gives the user access to all current and future databases
GRANT ALL PRIVILEGES ON *.* TO 'app_user'@'%';
FLUSH PRIVILEGES;

-- Create the mjj_db database that your application needs
CREATE DATABASE IF NOT EXISTS mjj_db;

-- Flush privileges to ensure they take effect
FLUSH PRIVILEGES;

-- Use the mjj_db database for initial table creation
USE mjj_db;

-- Create a users table in mjj_db (matching your application's needs)
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Also ensure the app_database has the users table (for backward compatibility)
USE app_database;
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample data (optional) - adding the super-admin user
INSERT INTO users (username, email) VALUES 
('admin', 'admin@example.com'),
('super-admin', 'super-admin@gmail.com'),
('user1', 'user1@example.com')
ON DUPLICATE KEY UPDATE username = VALUES(username);

-- Also add the same data to mjj_db
USE mjj_db;
INSERT INTO users (username, email) VALUES 
('admin', 'admin@example.com'),
('super-admin', 'super-admin@gmail.com'),
('user1', 'user1@example.com')
ON DUPLICATE KEY UPDATE username = VALUES(username);
