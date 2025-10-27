# ============================================================================
# Squidex CMS Docker Setup Script - Version 7.13.0
# ============================================================================
# Purpose: Quickly spin up a new Squidex CMS docker instance along with
#          required MongoDB instance for local development/testing
#
# What this script does:
#   1. Cleans up any existing Squidex containers, networks, and volumes
#   2. Creates a dedicated Docker network for Squidex and MongoDB communication
#   3. Starts MongoDB 6 container with persistent data storage
#   4. Waits for MongoDB to be ready
#   5. Starts Squidex container configured to use MongoDB for storage
#
# After successful execution:
#   - Squidex will be available at: http://localhost:80
#   - MongoDB will be available at: localhost:27017
#   - Default admin credentials:
#       Email: admin@squidex.local
#       Password: admin
#       Client ID: root
#       Client Secret: root-secret
# ============================================================================

# Clean up anything old
docker rm -f squidex squidex-mongo 2>$null
docker network rm squidex-net 2>$null
docker volume rm mongo-data squidex-assets 2>$null

# Create network & volumes
docker network create squidex-net | Out-Null
docker volume create mongo-data | Out-Null
docker volume create squidex-assets | Out-Null

# Start MongoDB (bind all interfaces)
docker run -d --name squidex-mongo --network squidex-net `
  -p 27017:27017 `
  -v mongo-data:/data/db `
  mongo:6 --bind_ip_all

# Wait until Mongo listens on host:27017 (simple health gate)
Write-Host "Waiting for MongoDB on localhost:27017 ..."
while (-not (Test-NetConnection -ComputerName 'localhost' -Port 27017 -InformationLevel Quiet)) { Start-Sleep -Seconds 2 }
Write-Host "MongoDB is up."

# Start Squidex, explicitly pointing at the Mongo CONTAINER (not localhost)
# Squidex requires separate MongoDB configurations for:
#  1) EVENTSTORE__MONGODB__CONFIGURATION (for CQRS event sourcing)
#  2) STORE__MONGODB__CONFIGURATION (for main data store)
docker run -d --name squidex --network squidex-net `
  -p 80:80 `
  -v squidex-assets:/app/Assets `
  -e URLs__BASEURL=http://localhost:80 `
  -e EVENTSTORE__TYPE=MongoDB `
  -e STORE__TYPE=MongoDB `
  -e EVENTSTORE__MONGODB__CONFIGURATION="mongodb://squidex-mongo:27017" `
  -e STORE__MONGODB__CONFIGURATION="mongodb://squidex-mongo:27017" `
  -e IDENTITY__ADMINEMAIL=admin@squidex.local `
  -e IDENTITY__ADMINPASSWORD=admin `
  -e IDENTITY__ADMINCLIENTID=root `
  -e IDENTITY__ADMINCLIENTSECRET=root-secret `
  squidex/squidex:7.13.0

# Show status
docker ps
