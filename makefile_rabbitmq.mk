# makefile_rabbitmq.mk
# RabbitMQ commands (all run inside Docker, no host dependencies)

.PHONY: rabbitmq-shell rabbitmq-status rabbitmq-queues rabbitmq-users test

rabbitmq-shell:
	$(DC_BIN) exec rabbitmq bash

rabbitmq-status:
	$(DC_BIN) exec rabbitmq rabbitmqctl status

rabbitmq-queues:
	$(DC_BIN) exec rabbitmq rabbitmqctl list_queues

rabbitmq-users:
	$(DC_BIN) exec rabbitmq rabbitmqctl list_users

test:
	@echo "Starting rabbitmq..."
	$(DC_BIN) up -d
	@echo "Waiting for healthcheck..."
	@for i in 1 2 3 4 5 6; do \
		$(DC_BIN) exec rabbitmq rabbitmq-diagnostics -q ping 2>/dev/null && break || sleep 5; \
	done
	@echo "Test ping..."
	$(DC_BIN) exec rabbitmq rabbitmq-diagnostics -q ping && echo "PASS: ping" || (echo "FAIL: ping" && exit 1)
	@echo "Test status..."
	$(DC_BIN) exec rabbitmq rabbitmqctl status > /dev/null && echo "PASS: status" || (echo "FAIL: status" && exit 1)
	@echo "Test management API..."
	$(DC_BIN) exec rabbitmq rabbitmqctl list_users > /dev/null && echo "PASS: list_users" || (echo "FAIL: list_users" && exit 1)
	@echo ""
	@echo "All tests passed!"
