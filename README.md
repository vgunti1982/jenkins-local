# Jenkins Local Development Environment

Complete local Jenkins setup with all dependencies.

## Quick Start

```bash
make setup          # Setup environment
make build          # Build Docker image
make start          # Start Jenkins
make password       # Get admin password
open http://localhost:8080
```

## Available Commands

```bash
make help           # Show all commands
make setup          # Setup environment
make build          # Build Docker image
make start          # Start Jenkins
make stop           # Stop Jenkins
make restart        # Restart Jenkins
make logs           # View logs
make status         # Check status
make shell          # Access Jenkins shell
make clean          # Cleanup
make password       # Get admin password
make tools          # Verify tools
```

## Prerequisites

- Docker (v20.10+)
- Docker Compose (v1.29+)
- 8GB+ RAM
- 10GB+ disk space

## Next Steps

1. Add GCP service account key (if needed)
2. Run: make setup
3. Run: make build
4. Run: make start
5. Login at http://localhost:8080
6. Configure credentials in Jenkins

For more information, see the main project documentation.
