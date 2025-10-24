# Squidex CMS - Docker Evaluation Setup

## What is Squidex?

Squidex is an open-source headless Content Management System (CMS) built on ASP.NET Core. Unlike traditional CMSs, a headless CMS separates content management from content presentation, providing content through APIs rather than rendering pages directly.

### Key Features

- **API-First Architecture**: Content is delivered via RESTful APIs and GraphQL
- **Content Modeling**: Flexible schema builder to define custom content types
- **Multi-Language Support**: Built-in localization for global content management
- **Asset Management**: Integrated digital asset management for images, videos, and documents
- **Event Sourcing**: Uses CQRS pattern with MongoDB for scalability and audit trails
- **Extensible**: Plugin system and webhooks for custom integrations

### Use Cases

Squidex is ideal for:
- Mobile applications requiring backend content management
- Multi-channel content delivery (web, mobile, IoT)
- JAMstack architectures
- Microservices-based applications
- Projects requiring a flexible, API-driven content backend

## Quick Start with Docker on Windows

This repository contains a PowerShell script to quickly evaluate Squidex using Docker on Windows.

### Prerequisites

- Docker Desktop for Windows installed and running
- PowerShell 5.1 or later

### Running Squidex

1. Open PowerShell in this directory
2. Run the setup script:
   ```powershell
   .\run-squidex-docker.ps1
   ```

3. Wait for the containers to start (MongoDB will initialize first, then Squidex)

4. Access Squidex at: **http://localhost:80**

### Default Credentials

- **Email**: admin@squidex.local
- **Password**: admin
- **Client ID**: root
- **Client Secret**: root-secret

### What Gets Created

The script sets up:
- **MongoDB 6** container for data persistence
- **Squidex** container (latest version)
- Docker network for container communication
- Persistent volumes for MongoDB data and Squidex assets

### Stopping and Cleaning Up

To stop the containers:
```powershell
docker stop squidex squidex-mongo
```

To completely remove everything (containers, network, volumes):
```powershell
docker rm -f squidex squidex-mongo
docker network rm squidex-net
docker volume rm mongo-data squidex-assets
```

To restart, simply run the script again - it will clean up and recreate everything.

## Learn More

- **Official Website**: [https://squidex.io](https://squidex.io)
- **Documentation**: [https://docs.squidex.io](https://docs.squidex.io)
- **GitHub**: [https://github.com/Squidex/squidex](https://github.com/Squidex/squidex)
