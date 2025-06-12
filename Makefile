build:
	docker rm -f $(shell docker ps -a -q) || true && \
	docker build -t back_rails . && \
	docker run \
		-v "$(shell pwd):/app" \
		-p 3000:3000 \
		--env-file ./.env \
		--name rails \
		back_rails


bash:
	docker exec -it rails bash

migrate:
	docker exec rails db:migrate

server:
	docker exec -it rails rails s

start:
	docker start rails

test:
	docker exec rspec
