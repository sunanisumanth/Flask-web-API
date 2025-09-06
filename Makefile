APP=devops-demo
IMAGE?sumanthiton/$(APP)
TAG?=latest

venv:
	python3 -m venv .venv && . .venv/bin/activate && pip install -r app/requirements.txt

test:
	. .venv/bin/activate && pytest -q --junitxml=pytest-report.xml

run:
	. .venv/bin/activate && python app/app.py

docker-build:
	docker build -t $(IMAGE):$(TAG) .

docker-run:
	docker run --rm -p 5000:5000 $(IMAGE):$(TAG)

docker-push:
	docker push $(IMAGE):$(TAG)

k8s-apply:
	kubectl apply -f k8s/namespace.yaml && \
	kubectl -n devops-demo apply -f k8s/

k8s-deploy:
	./scripts/deploy_k8s.sh devops-demo $(IMAGE):$(TAG)
