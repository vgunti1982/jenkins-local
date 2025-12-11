.PHONY: help setup build start stop restart logs status shell clean password tools

help:
	@echo ""
	@echo "Jenkins Local Development - Available Commands:"
	@echo ""
	@echo "  make setup       - Setup Jenkins environment"
	@echo "  make build       - Build Docker image"
	@echo "  make start       - Start Jenkins"
	@echo "  make stop        - Stop Jenkins"
	@echo "  make restart     - Restart Jenkins"
	@echo "  make logs        - View Jenkins logs"
	@echo "  make status      - Check Jenkins status"
	@echo "  make shell       - Access Jenkins shell"
	@echo "  make clean       - Clean up containers"
	@echo "  make password    - Get admin password"
	@echo "  make tools       - Verify installed tools"
	@echo ""

setup:
	@bash scripts/setup-jenkins.sh

build:
	@echo "[INFO] Building Docker image..."
	@docker-compose build

start:
	@bash start-jenkins.sh

stop:
	@bash stop-jenkins.sh

restart:
	@echo "[INFO] Restarting Jenkins..."
	@docker-compose restart

logs:
	@docker-compose logs -f jenkins

status:
	@docker-compose ps

shell:
	@docker-compose exec jenkins bash

clean:
	@echo "[INFO] Cleaning up containers..."
	@docker-compose down -v

password:
	@echo "[INFO] Getting admin password..."
	@docker-compose logs jenkins 2>/dev/null | grep -A 5 "initialAdminPassword" || echo "Jenkins is still starting..."

tools:
	@bash verify-tools.sh
