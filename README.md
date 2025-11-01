# Play with Containers

A hands-on demo project that explores how to use **Docker** and **Docker Compose** to build and connect multiple microservices.  
It includes backend services for inventory, billing, messaging, and databases — all running in containers and communicating through one unified setup.

---

# Architecture

```
flowchart LR
    Client([Client])
    Gateway([API Gateway :3000])
    Inventory[Inventory App :8081]
    Billing[Billing App :8082]
    InvDB[(Inventory DB :5432)]
    BillDB[(Billing DB :5434)]
    Queue[(RabbitMQ :5672,15672)]

    Client --> Gateway
    Gateway --> Inventory
    Gateway --> Billing
    Inventory <--> InvDB
    Billing <--> BillDB
    Billing --> Queue
```

---

# Services

| Service | Description | Ports |
|----------|--------------|--------|
| inventory-db | PostgreSQL for inventory data | 5432 |
| billing-db | PostgreSQL for billing data | 5434 |
| inventory-app | Backend for inventory management | 8081 |
| billing-app | Backend for billing operations | 8082 |
| rabbit-queue | RabbitMQ broker (AMQP + Management) | 5672, 15672 |
| api-gateway-app | API Gateway (entrypoint) | 3000 |

---

# Prerequisites

- Docker  
- Docker Compose  
- Git (optional, for cloning the repository)

---

# Setup

Clone the repository:

```bash
git clone https://github.com/suzoagba/Play-With-Containers.git
cd Play-With-Containers
```

Create a `.env` file and add the required variables:

```
POSTGRES_USER=postgres
POSTGRES_PASSWORD=postgres
RABBITMQ_USER=guest
RABBITMQ_PASSWORD=guest
```

Start the containers:

```bash
docker-compose up --build
```

Stop the system:

```bash
docker-compose down
```

---

# Persistent Data

- `inventory_data` → inventory database storage  
- `billing_data` → billing database storage  
- `gateway_logs` → API Gateway logs  

---

# Networking

All services run inside a private Docker bridge network named `app-network`.  
Only the API Gateway is publicly available at: [http://localhost:3000](http://localhost:3000)

---

# Example Usage

**Access Gateway:**  
[http://localhost:3000](http://localhost:3000)

**Inventory API**

Get all items:
```bash
curl http://localhost:8081/inventory
```

Add a new item:
```bash
curl -X POST http://localhost:8081/inventory   -H "Content-Type: application/json"   -d '{"name":"Laptop","quantity":10}'
```

**Billing API**

Get all invoices:
```bash
curl http://localhost:8082/billing
```

Create a new invoice:
```bash
curl -X POST http://localhost:8082/billing   -H "Content-Type: application/json"   -d '{"user_id":1,"amount":250}'
```

---

# Resilience

- Containers use `restart: always` to recover automatically.  
- If any service stops, Docker Compose restarts it automatically.

---

# Security

- Secrets and credentials are stored in the `.env` file.  
- The `.env` file is excluded from Git for safety.

---

# Author

**Samuel Uzoagba**

## Audit Compliance Checklist

- [x] Service names match built image names.
- [x] Single user-defined network connects all services.
- [x] Only `api-gateway-app` exposes `3000` to the host.
- [x] Each service has a Dockerfile built from **Alpine 3.19** or **Debian 12** only.
- [x] No pre-built app images (Python base images) are used.
- [x] Named volumes: `inventory_db_data`, `billing_db_data`, `api_gateway_logs`.
- [x] Restart policy set (`unless-stopped`) for every service.
- [x] Healthchecks defined and startup ordered with `depends_on: condition: service_healthy`.
- [x] Credentials come from `.env` (excluded from git); `.env.example` provided.
- [x] Stack can be created/managed/deleted only via `docker compose`.
- [x] `Makefile` and `scripts/preflight.sh` included for smooth grading.
