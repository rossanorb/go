CONTAINER = projeto_inicial-app-1

.PHONY: lint test check-container ci

check-container:
	@if [ "$$(docker inspect -f '{{.State.Running}}' $(CONTAINER) 2>/dev/null)" = "true" ]; then \
		echo "Container '$(CONTAINER)' esta em execucao"; \
	else \
		echo "Erro: container '$(CONTAINER)' nao esta rodando"; \
		exit 1; \
	fi

lint: check-container
	docker exec $(CONTAINER) ./bin/golangci-lint run . ./controllers ./database ./models ./routes

test: check-container
	docker exec $(CONTAINER) go test main_test.go

ci: lint test
