# ---------- Config ----------
COMPOSE       := docker compose
PG_CONTAINER  := bms-postgres
DB_USER       ?= postgres
DB_NAME       ?= moviebooking
MIGRATIONS    := ./db/migrations

# ---------- Help ----------
.PHONY: help
help: ## Show available commands
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) \
		| awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-16s\033[0m %s\n", $$1, $$2}'

# ---------- Lifecycle ----------
.PHONY: up
up: ## Start all containers
	$(COMPOSE) up -d

.PHONY: down
down: ## Stop containers (keep data)
	$(COMPOSE) down

.PHONY: nuke
nuke: ## Stop containers AND delete volumes
	$(COMPOSE) down -v

.PHONY: logs
logs: ## Tail logs
	$(COMPOSE) logs -f

