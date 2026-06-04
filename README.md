# inventory-service

Tracks stock levels, reservations, and warehouse locations for all Tonelab Music SKUs. Exposes a gRPC API consumed internally and a REST API for the storefront.

## Stack

- **Language**: Go 1.22
- **API**: gRPC (internal) + REST/Gin (storefront-facing)
- **Database**: PostgreSQL (GORM)
- **Cache**: Redis (stock level hot-path)
- **CI/CD**: GitHub Actions → AWS ECS

## Local development

```bash
go mod download
cp .env.example .env
go run cmd/server/main.go
```

Requires Postgres and Redis — use `docker compose up` to start dependencies.

## API (REST)

| Method | Path | Description |
|---|---|---|
| `GET` | `/v1/stock/:sku` | Current stock level for a SKU |
| `GET` | `/v1/stock` | Bulk stock check (query: `?skus=sku1,sku2`) |
| `POST` | `/v1/reserve` | Reserve units for a pending order |
| `DELETE` | `/v1/reserve/:reservationId` | Release reservation |
| `POST` | `/v1/adjust` | Manual stock adjustment (internal only) |
| `GET` | `/v1/locations` | Warehouse locations |

## Project structure

```
cmd/server/       # main() entrypoint
internal/
  handlers/       # HTTP + gRPC handlers
  models/         # Domain models
  repository/     # DB access layer
  service/        # Business logic (reservation, allocation)
pkg/
  config/         # Config loading (env + YAML)
  database/       # Postgres + Redis init
migrations/       # SQL migrations (golang-migrate)
```
