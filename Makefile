# The latest IG Publisher release, from the redirect of GitHub's releases/latest page.
# Pin a version with: make builder PUBLISHER_VERSION=3.0.10
PUBLISHER_VERSION ?= $(shell curl -fsSLI -o /dev/null -w '%{url_effective}' https://github.com/HL7/fhir-ig-publisher/releases/latest | sed 's|.*/tag/||')

builder:
	@version="$(PUBLISHER_VERSION)"; \
	test -n "$$version" || { echo "Could not determine the IG Publisher version; set PUBLISHER_VERSION" >&2; exit 1; }; \
	echo "IG Publisher $$version"; \
	docker build --build-arg PUBLISHER_VERSION="$$version" -t ig-builder .

ig:
	mkdir -p ./output
	docker run --rm --name=ig-builder \
		--user "$$(id -u):$$(id -g)" \
		-v ./input:/app/input \
		-v ./output:/app/output \
		-v ./ig.ini:/app/ig.ini \
		-v ./local-template:/app/local-template \
		-v ./sushi-config.yaml:/app/sushi-config.yaml \
		-v ./publication-request.json:/app/publication-request.json \
		ig-builder
