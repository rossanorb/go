
## rodar lint:
docker exec projeto_inicial-app-1 ./bin/golangci-lint run controllers/ database/ models/ routes/
ou usando imagem golangci
docker run --rm -itv $(pwd):/app -w /app golangci/golangci-lint golangci-lint run controllers/ database/ models/ routes/

## Rodar teste:
docker exec projeto_inicial-app-1 go test main_test.go

