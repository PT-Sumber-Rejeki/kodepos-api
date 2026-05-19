APP_NAME := kodepos-api
PORT := 8080

.PHONY: run build test clean docker

run:
	go run ./cmd/server

build:
	CGO_ENABLED=0 go build -o bin/$(APP_NAME) ./cmd/server

test:
	go test ./...

clean:
	rm -rf bin/

docker:
	docker build -t $(APP_NAME) .
	docker run -p $(PORT):$(PORT) $(APP_NAME)
