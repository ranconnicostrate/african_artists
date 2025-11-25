-- init.sql
CREATE DATABASE IF NOT EXISTS african_artists CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE african_artists;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  fullname VARCHAR(255),
  role ENUM('admin','editor') DEFAULT 'editor',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE artists (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  stage_name VARCHAR(255),
  country VARCHAR(100),
  genre VARCHAR(100),
  bio TEXT,
  image VARCHAR(255),
  created_by INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NULL,
  FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE news (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  content TEXT NOT NULL,
  image VARCHAR(255),
  is_ad BOOLEAN DEFAULT FALSE,
  link VARCHAR(512),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- NOTE: Create an admin user by running a PHP script or insert with a secure password hash.
-- Example PHP for inserting initial admin:
-- <?php
-- \$hash = password_hash('yourpassword', PASSWORD_DEFAULT);
-- echo "INSERT INTO users (username, password_hash, fullname, role) VALUES ('admin', '\$hash', 'Site Admin', 'admin');";
-- ?>
