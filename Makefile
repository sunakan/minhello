.PHONY: build
build:
	docker compose build

.PHONY: arm64
arm64:
	docker compose run --rm arm64

.PHONY: amd64
amd64:
	docker compose run --rm amd64
