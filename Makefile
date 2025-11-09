NAMESPACE=microdemo

build:
	docker build -t php-rabbit-app:1.0 ./app-php
	minikube image load php-rabbit-app:1.0

	docker build -t node-worker:1.0 ./node-worker
	minikube image load node-worker:1.0


deploy:
	kubectl apply -f k8s/namespace.yaml
	kubectl apply -f k8s/mysql.yaml
	kubectl apply -f k8s/phpmyadmin.yaml
	kubectl apply -f k8s/rabbitmq.yaml
	kubectl apply -f k8s/php-app.yaml
	kubectl apply -f k8s/node-worker.yaml
	kubectl apply -f k8s/nginx.yaml


check:
	kubectl get pods -n $(NAMESPACE)
	kubectl get svc	-n $(NAMESPACE)


test:
	./test.sh


clean: 
	kubectl delete namespace $(NAMESPACE)