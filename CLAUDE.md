# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

This is a proof-of-concept repository for running Squidex (a headless CMS) using Docker containers. It contains a PowerShell script that sets up and runs Squidex with MongoDB as the backing database.

## Architecture

The setup uses a Docker network (`squidex-net`) to connect two containers:
- **squidex-mongo**: MongoDB 6 container for data persistence
- **squidex**: Squidex application container (latest version from Docker Hub)

### Key Components

- **MongoDB Configuration**: Runs on port 27017, persists data to `mongo-data` volume
- **Squidex Configuration**: Runs on port 80, stores assets in `squidex-assets` volume
- **Connection String**: Squidex connects to MongoDB using the container name `squidex-mongo:27017` (not localhost)

### Default Credentials

The script configures the following default admin credentials:
- Email: `admin@squidex.local`
- Password: `admin`
- Client ID: `root`
- Client Secret: `root-secret`

## Running the Application

```powershell
# Start Squidex with MongoDB
.\run-squidex-docker.ps1
```

This script performs the following:
1. Cleans up any existing containers and volumes
2. Creates a Docker network and volumes
3. Starts MongoDB container
4. Waits for MongoDB to be ready
5. Starts Squidex container with proper configuration

After running, Squidex will be available at: `http://localhost:80`

## Configuration Details

The Squidex container is configured with environment variables:
- Event store and data store both use MongoDB
- Connection string is set via both environment variable (`MONGODB__CONFIGURATION`) and CLI argument for reliability
- Base URL is set to `http://localhost:80`

## Common Commands

```powershell
# View running containers
docker ps

# View Squidex logs
docker logs squidex

# View MongoDB logs
docker logs squidex-mongo

# Stop containers
docker stop squidex squidex-mongo

# Clean up everything (containers, network, volumes)
docker rm -f squidex squidex-mongo
docker network rm squidex-net
docker volume rm mongo-data squidex-assets

# Restart just the application
docker restart squidex
```
