builder:
	docker build -t ig-builder .

ig:
	mkdir -p ./output
	docker run --rm --name=ig-builder \
		--user "$$(id -u):$$(id -g)" \
		-v ./input:/app/input \
		-v ./output:/app/output \
		-v ./ig.ini:/app/ig.ini \
		-v ./sushi-config.yaml:/app/sushi-config.yaml \
		-v ./publication-request.json:/app/publication-request.json \
		ig-builder
