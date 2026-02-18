# dc-rabbitmq

RabbitMQ 3 with Management UI (web UI on port 15672).

> **Note:** Using RabbitMQ 3 for compatibility with existing deployments. Latest available: 4.2.4-management.

## Quick start

```bash
cp .env.sample .env
vim .env
make up
```

## Commands

### Lifecycle

```
make d          # deploy (git pull + recreate)
make r          # recreate (build + stop + up)
make up         # start
make stop       # stop
make down       # stop and remove
make ps         # status
make l          # follow logs
```

### RabbitMQ

All commands run inside Docker — no host dependencies required.

```
make rabbitmq-shell       # bash shell in rabbitmq container
make rabbitmq-status      # show server status
make rabbitmq-queues      # list queues
make rabbitmq-users       # list users
make test                 # run smoke tests (ping, status, list_users)
```

## Management UI

Open http://localhost:15672 — web UI for queue management.
