# Wordpress-Docker
Containerize and deploy a WordPress application using Docker and Docker Compose

### 📌 Project Overview
---
The application consists of two Docker containers:

WordPress — the web application
MariaDB — the relational database used by WordPress

Docker Compose is used to orchestrate both services and configure their communication through a dedicated Docker network.

### 🛠️ Technologies Used
---
-Docker
-Docker Compose
-WordPress
-MariaDB
-Linux / WSL2
-Docker Volumes
-Docker Bridge Networks

### ⚙️ Configuration
---

The deployment uses environment variables for database and WordPress configuration.

The repository contains .env.example as a template.

Create your local .env file:

cp .env.example .env

Then update the values as required.

### 🐳 Docker Compose Configuration
---

The docker-compose.yml file defines two services:

WordPress

The WordPress container:

-Uses the official WordPress image
-Exposes port 80 internally
-Maps host port 8080 to container port 80
-Connects to the MariaDB service
-Uses a persistent volume for WordPress files
-Uses a restart policy

MariaDB

The MariaDB container:

-Uses the official MariaDB image
-Creates the WordPress database and user
-Stores database files in a persistent volume
-Is accessible only through the Docker network
-Uses a restart policy

### 💾 Persistent Storage
---

Two Docker named volumes are used:

WordPress volume
wordpress_data:/var/www/html

This preserves WordPress application files.

Database volume
db_data:/var/lib/mysql

This preserves MariaDB database files.

The volumes allow data to survive container recreation.
